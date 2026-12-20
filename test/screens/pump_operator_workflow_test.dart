import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/nozzle_product_mapping_repository.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/data/product_price_repository.dart';
import 'package:petrol_bunk_audit_app/data/shift_repository.dart';
import 'package:petrol_bunk_audit_app/screens/pump_operator_dashboard_screen.dart';
import 'package:petrol_bunk_audit_app/screens/pump_operator_login_screen.dart';

void main() {
  late AppDatabase database;
  late AuthenticationRepository ownerAuth;
  late AuthenticationRepository operatorAuth;
  late AuthenticatedSession owner;
  final security = CredentialSecurity(workFactor: 1000);
  final start = DateTime(2026, 12, 20, 7);

  Future<void> addNozzle(String id, String number) async {
    await database
        .into(database.nozzles)
        .insert(
          NozzlesCompanion.insert(
            id: id,
            outletId: 'operator-outlet',
            pumpId: 'operator-outlet_pump_1',
            nozzleNumber: number,
            fuelType: 'MS',
            physicallyVerifiedFuelType: const Value('MS'),
            isVerified: const Value(true),
            createdAt: start,
          ),
        );
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    ownerAuth = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    operatorAuth = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    final ownerCredential = await security.hash('OwnerSecret1!');
    await OutletRepository(database).saveOutlet(
      id: 'operator-outlet',
      ownerName: 'Owner',
      name: 'Operator Test Outlet',
      dealerCode: 'OP-1',
      oilCompany: 'Oil',
      address: 'Road',
      city: 'City',
      state: 'State',
      pinCode: '100001',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'operator-owner',
        displayName: 'Owner',
        mobileNumber: '9000000010',
        email: 'owner@example.test',
        credential: ownerCredential,
      ),
    );
    owner = await ownerAuth.signInOwner(
      mobileNumber: '9000000010',
      password: 'OwnerSecret1!',
    );
    await ownerAuth.createPumpOperator(
      actor: owner,
      id: 'operator-one',
      displayName: 'Operator One',
      mobileNumber: '9000000011',
      initialCredential: 'OperatorSecret1!',
    );
    await ownerAuth.createPumpOperator(
      actor: owner,
      id: 'operator-two',
      displayName: 'Operator Two',
      mobileNumber: '9000000012',
      initialCredential: 'OperatorSecret2!',
    );
  });

  tearDown(() async => database.close());

  testWidgets(
    'login opens dashboard with only this operator assigned nozzles',
    (tester) async {
      await addNozzle('operator-nozzle-1', '1');
      await addNozzle('operator-nozzle-2', '2');
      await NozzleProductMappingRepository(
        database,
        ownerAuth,
      ).classifyLegacyMsNozzle(
        actor: owner,
        nozzleId: 'operator-nozzle-1',
        productId: 'product_regular_petrol',
      );
      await ProductPriceRepository(database, ownerAuth).createPrice(
        actor: owner,
        productId: 'product_regular_petrol',
        pricePaisePerLitre: 10000,
        effectiveAt: start,
      );
      final shifts = ShiftRepository(database, authentication: ownerAuth);
      await shifts.createShiftWithNozzles(
        actor: owner,
        id: 'operator-shift-1',
        outletId: 'operator-outlet',
        operatorAccountId: 'operator-one',
        startedAt: start,
        nozzleIds: ['operator-nozzle-1'],
      );
      await shifts.createShiftWithNozzles(
        actor: owner,
        id: 'operator-shift-2',
        outletId: 'operator-outlet',
        operatorAccountId: 'operator-two',
        startedAt: start,
        nozzleIds: ['operator-nozzle-2'],
      );

      await tester.pumpWidget(
        MaterialApp(home: PumpOperatorLoginScreen(repository: operatorAuth)),
      );
      await tester.enterText(find.byType(TextField).at(0), '9000000011');
      await tester.enterText(find.byType(TextField).at(1), 'OperatorSecret1!');
      await tester.tap(find.text('SIGN IN'));
      await tester.pumpAndSettle();

      expect(find.text('Pump Operator'), findsOneWidget);
      expect(find.text('Nozzle 1'), findsOneWidget);
      expect(find.text('Nozzle 2'), findsNothing);
      expect(operatorAuth.currentSession?.accountId, 'operator-one');
      expect(find.text('Manager Accounts'), findsNothing);
      expect(find.text('Shift Management'), findsNothing);

      final enterReadings = find.text('ENTER NOZZLE READINGS');
      await tester.ensureVisible(enterReadings);
      await tester.tap(enterReadings);
      await tester.pumpAndSettle();
      expect(find.text('Nozzle Readings'), findsOneWidget);
      expect(find.text('Could not load open shifts:'), findsNothing);
      await tester.pumpAndSettle();
      expect(find.text('Nozzle 1'), findsOneWidget);
      expect(find.text('Nozzle 2'), findsNothing);
      expect(find.byType(TextFormField), findsNWidgets(6));
      await tester.enterText(find.byType(TextFormField).at(0), '0');
      await tester.enterText(find.byType(TextFormField).at(1), '1');
      await tester.drag(find.byType(ListView).last, const Offset(0, -500));
      await tester.pumpAndSettle();
      await tester.tap(find.text('SAVE NOZZLE READINGS'));
      await tester.pumpAndSettle();
      final saved = await database.select(database.nozzleReadings).get();
      expect(saved, hasLength(1));
      expect(saved.single.productId, 'product_regular_petrol');
      expect(saved.single.fuelPricePaisePerLitre, 10000);
      expect(saved.single.salesAmountPaise, 10000);
      expect(saved.single.recordedByAccountId, 'operator-one');
    },
  );

  testWidgets('wrong credentials and inactive account do not open dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: PumpOperatorLoginScreen(repository: operatorAuth)),
    );
    await tester.enterText(find.byType(TextField).at(0), '9000000011');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();
    expect(find.text('Pump Operator'), findsNothing);
    expect(find.textContaining('Unable to sign in'), findsOneWidget);
    expect(operatorAuth.currentSession, isNull);

    await ownerAuth.deactivatePumpOperator(
      actor: owner,
      pumpOperatorId: 'operator-one',
    );
    await tester.enterText(find.byType(TextField).at(1), 'OperatorSecret1!');
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();
    expect(find.text('Pump Operator'), findsNothing);
    expect(operatorAuth.currentSession, isNull);
  });

  testWidgets('missing or closed assignments show a safe empty state', (
    tester,
  ) async {
    final session = await operatorAuth.signInPumpOperator(
      mobileNumber: '9000000011',
      credential: 'OperatorSecret1!',
    );
    await tester.pumpWidget(
      MaterialApp(
        home: PumpOperatorDashboardScreen(
          session: session,
          authentication: operatorAuth,
          database: database,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('No active open shift'), findsOneWidget);

    await addNozzle('closed-nozzle', 'closed');
    await ShiftRepository(
      database,
      authentication: ownerAuth,
    ).createShiftWithNozzles(
      actor: owner,
      id: 'closed-operator-shift',
      outletId: 'operator-outlet',
      operatorAccountId: 'operator-one',
      startedAt: start,
      nozzleIds: ['closed-nozzle'],
    );
    await (database.update(database.shifts)
          ..where((shift) => shift.id.equals('closed-operator-shift')))
        .write(const ShiftsCompanion(status: Value('CLOSED')));
    await tester.pumpWidget(
      MaterialApp(
        home: PumpOperatorDashboardScreen(
          session: session,
          authentication: operatorAuth,
          database: database,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('No active open shift'), findsOneWidget);
  });
}
