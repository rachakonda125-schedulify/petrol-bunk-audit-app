import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/admin_repository.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/backup_service.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/employee_repository.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/data/subscription_repository.dart';
import 'package:petrol_bunk_audit_app/saas/commercial_catalog.dart';
import 'package:petrol_bunk_audit_app/saas/razorpay_security.dart';

void main() {
  late AppDatabase db;
  late AuthenticationRepository ownerAuth;
  late AuthenticationRepository otherAuth;
  late AuthenticatedSession owner;
  late AuthenticatedSession otherOwner;
  var now = DateTime.utc(2026, 12, 21, 8);
  final security = CredentialSecurity(workFactor: 1000);
  const razorpay = RazorpayConfig(
    keyId: 'rzp_test_sandbox',
    keySecret: 'sandbox_secret',
    webhookSecret: 'sandbox_webhook',
  );

  Future<AuthenticatedSession> register({
    required AuthenticationRepository auth,
    required String outletId,
    required String accountId,
    required String mobile,
  }) async {
    final credential = await auth.hashCredential('OwnerSecret1!');
    await OutletRepository(db).saveOutlet(
      id: outletId,
      ownerName: 'Owner',
      name: outletId,
      dealerCode: outletId,
      oilCompany: 'Oil',
      address: 'A',
      city: 'C',
      state: 'AP',
      pinCode: '533002',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: accountId,
        displayName: 'Owner',
        mobileNumber: mobile,
        email: '$accountId@example.test',
        credential: credential,
      ),
    );
    return auth.signInOwner(mobileNumber: mobile, password: 'OwnerSecret1!');
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    ownerAuth = AuthenticationRepository(db, credentialSecurity: security);
    otherAuth = AuthenticationRepository(db, credentialSecurity: security);
    now = DateTime.utc(2026, 12, 21, 8);
    owner = await register(
      auth: ownerAuth,
      outletId: 'outlet-1',
      accountId: 'owner-1',
      mobile: '9000000001',
    );
    otherOwner = await register(
      auth: otherAuth,
      outletId: 'outlet-2',
      accountId: 'owner-2',
      mobile: '9000000002',
    );
  });

  tearDown(() async => db.close());

  test('schema 9 seeds exact GST-inclusive plan prices', () async {
    expect(db.schemaVersion, 9);
    final plans = await db.select(db.subscriptionPlans).get();
    expect(
      {for (final plan in plans) plan.code: plan.pricePaise},
      {
        'MONTHLY': 50000,
        'QUARTERLY': 142500,
        'HALF_YEARLY': 270000,
        'YEARLY': 500000,
      },
    );
    final gst = await db.select(db.gstConfigurations).getSingle();
    expect(gst.confirmationStatus, 'PENDING_CA');
    expect(gst.rateBasisPoints, isNull);
  });

  test('seven-day trial expires into read-only mode without deleting data', () async {
    final trial = await (db.select(
      db.outletSubscriptions,
    )..where((s) => s.outletId.equals('outlet-1'))).getSingle();
    now = trial.trialStartedAt;
    final repo = SubscriptionRepository(db, clock: () => now, razorpay: razorpay);
    final start = await repo.snapshot('outlet-1');
    expect(start.status, 'TRIAL');
    expect(start.writable, isTrue);
    now = now.add(const Duration(days: 4));
    expect((await repo.snapshot('outlet-1')).reminderDue, 5);
    now = trial.trialStartedAt.add(const Duration(days: 8));
    final expired = await repo.snapshot('outlet-1');
    expect(expired.status, 'READ_ONLY');
    expect(expired.writable, isFalse);
    expect(await db.select(db.outlets).get(), hasLength(2));
    await expectLater(repo.requireWritable('outlet-1'), throwsStateError);
  });

  test('verified sandbox payment activates subscription and issues invoice', () async {
    final repo = SubscriptionRepository(
      db,
      clock: () => now,
      razorpay: razorpay,
      createId: () => 'id-${now.microsecondsSinceEpoch}',
    );
    final order = await repo.createOrder(
      actor: owner,
      planId: 'plan_monthly',
      idempotencyKey: 'idem-1',
    );
    final duplicate = await repo.createOrder(
      actor: owner,
      planId: 'plan_monthly',
      idempotencyKey: 'idem-1',
    );
    expect(duplicate.id, order.id);
    final signature = await RazorpaySecurity.hmacSha256Hex(
      razorpay.keySecret,
      '${order.razorpayOrderId}|pay_1',
    );
    final invoice = await repo.verifyAndActivate(
      actor: owner,
      orderId: order.id,
      paymentId: 'pay_1',
      signature: signature,
    );
    expect(invoice.totalPaise, 50000);
    expect(invoice.gstStatus, 'PENDING_CA');
    expect(invoice.pdfContents, contains('%PDF-1.4'));
    expect((await repo.snapshot('outlet-1')).status, 'ACTIVE');
    await expectLater(
      repo.verifyAndActivate(
        actor: owner,
        orderId: order.id,
        paymentId: 'pay_1',
        signature: signature,
      ),
      throwsStateError,
    );
  });

  test('invalid payment signature and webhook replay are rejected', () async {
    final repo = SubscriptionRepository(db, clock: () => now, razorpay: razorpay);
    final order = await repo.createOrder(
      actor: owner,
      planId: 'plan_yearly',
      idempotencyKey: 'idem-year',
    );
    await expectLater(
      repo.verifyAndActivate(
        actor: owner,
        orderId: order.id,
        paymentId: 'pay_bad',
        signature: '00',
      ),
      throwsStateError,
    );
    expect(
      await RazorpaySecurity.verifyWebhookSignature(
        secret: razorpay.webhookSecret,
        body: '{"event":"payment.captured"}',
        signature: 'deadbeef',
      ),
      isFalse,
    );
  });

  test('cross-outlet payment access is rejected', () async {
    final repo = SubscriptionRepository(db, clock: () => now, razorpay: razorpay);
    final order = await repo.createOrder(
      actor: owner,
      planId: 'plan_monthly',
      idempotencyKey: 'idem-cross',
    );
    await expectLater(
      repo.verifyAndActivate(
        actor: otherOwner,
        orderId: order.id,
        paymentId: 'pay_cross',
        signature: '00',
      ),
      throwsStateError,
    );
  });

  test('super admin can freeze an outlet and owners cannot become admin', () async {
    final admin = AdminRepository(
      db,
      credentialSecurity: security,
      clock: () => now,
    );
    await admin.bootstrapSuperAdmin(
      id: 'admin-1',
      displayName: 'Root',
      email: 'admin@schedulify.test',
      password: 'AdminSecret1!',
    );
    final session = await admin.signIn(
      email: 'admin@schedulify.test',
      password: 'AdminSecret1!',
    );
    await admin.setOutletStatus(
      actor: session,
      outletId: 'outlet-1',
      status: 'FROZEN',
      reason: 'Compromised credentials',
    );
    final audit = await admin.auditLog(session);
    expect(audit.single.adminId, 'admin-1');
    expect(audit.single.targetOutletId, 'outlet-1');
    expect(audit.single.previousState, 'ACTIVE');
    expect(audit.single.newState, 'FROZEN');
    await expectLater(
      EmployeeRepository(db, ownerAuth).createEmployee(
        actor: owner,
        id: 'emp-frozen',
        outletId: 'outlet-1',
        displayName: 'Blocked',
      ),
      throwsStateError,
    );
    await expectLater(
      admin.bootstrapSuperAdmin(
        id: 'admin-2',
        displayName: 'Other',
        email: 'other@schedulify.test',
        password: 'AdminSecret1!',
      ),
      throwsStateError,
    );
    expect(owner.role.name, isNot('SUPER_ADMIN'));
  });

  test('backup verification writes an encrypted checksum log', () async {
    final log = await BackupService(db, clock: () => now).createBackup(
      backupType: 'SIX_HOUR',
      passphrase: 'backup-passphrase',
    );
    expect(log.status, 'VERIFIED');
    expect(log.checksum, isNotEmpty);
  });

  test('server activation stays outlet-bound and rejects payment replay', () async {
    final repo = SubscriptionRepository(db, clock: () => now, razorpay: razorpay);
    final order = await repo.recordServerOrder(
      actor: owner,
      planId: 'plan_monthly',
      serverOrderId: 'order_sandbox_server_1',
      idempotencyKey: 'server-1',
    );
    await expectLater(
      repo.applyServerActivation(
        actor: otherOwner,
        orderId: order.id,
        paymentId: 'pay_server_cross',
      ),
      throwsStateError,
    );
    final invoice = await repo.applyServerActivation(
      actor: owner,
      orderId: order.id,
      paymentId: 'pay_server_1',
    );
    expect(invoice.paymentReference, 'pay_server_1');
    expect((await repo.snapshot('outlet-1')).status, 'ACTIVE');
    final replayOrder = await repo.recordServerOrder(
      actor: owner,
      planId: 'plan_yearly',
      serverOrderId: 'order_sandbox_server_2',
      idempotencyKey: 'server-2',
    );
    await expectLater(
      repo.applyServerActivation(
        actor: owner,
        orderId: replayOrder.id,
        paymentId: 'pay_server_1',
      ),
      throwsStateError,
    );
  });

  test('GST remains pending until CA confirmation', () {
    final pending = calculateGstInclusive(totalPaise: 50000);
    expect(pending.status, 'PENDING_CA');
    expect(pending.gstPaise, 0);
    final confirmed = calculateGstInclusive(
      totalPaise: 50000,
      rateBasisPoints: 1800,
      confirmationStatus: 'CONFIRMED',
    );
    expect(confirmed.taxablePaise + confirmed.gstPaise, 50000);
  });
}
