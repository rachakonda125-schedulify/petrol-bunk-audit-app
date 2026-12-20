import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/screens/dispenser_configuration_screen.dart';
import 'package:petrol_bunk_audit_app/screens/owner_dashboard_screen.dart';

void main() {
  late AppDatabase database;
  late OutletRepository repository;
  late AuthenticationRepository authentication;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    repository = OutletRepository(database);
    authentication = AuthenticationRepository(
      database,
      credentialSecurity: CredentialSecurity(workFactor: 1000),
    );
    final credential = await authentication.hashCredential('GoodPassword1!');
    await repository.saveOutlet(
      id: 'outlet-01',
      ownerName: 'New Owner',
      name: 'Fresh Station',
      dealerCode: 'D-1',
      oilCompany: 'BPCL',
      address: 'Road',
      city: 'Town',
      state: 'Andhra Pradesh',
      pinCode: '533002',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'owner-01',
        displayName: 'New Owner',
        mobileNumber: '9876543210',
        email: 'owner@example.com',
        credential: credential,
      ),
    );
  });

  tearDown(() async => database.close());

  test('new owner can sign in after outlet registration', () async {
    final session = await authentication.signInOwner(
      mobileNumber: '9876543210',
      password: 'GoodPassword1!',
    );
    expect(session.accountId, 'owner-01');
    expect(session.outletId, 'outlet-01');
  });

  testWidgets(
    'configured pumps and nozzles continue to the Owner dashboard',
    (tester) async {
      await repository.setPumpInstallationLabel(
        pumpId: 'outlet-01_pump_1',
        label: 'Front Machine',
      );
      await repository.addPumpFace(
        id: 'face-01',
        pumpId: 'outlet-01_pump_1',
        faceName: 'Front',
        faceOrder: 1,
      );
      await repository.addNozzle(
        id: 'nozzle-ms',
        outletId: 'outlet-01',
        pumpId: 'outlet-01_pump_1',
        faceId: 'face-01',
        nozzleNumber: 'N-1',
        positionNumber: 1,
        fuelType: 'MS',
      );
      await repository.addNozzle(
        id: 'nozzle-hsd',
        outletId: 'outlet-01',
        pumpId: 'outlet-01_pump_1',
        faceId: 'face-01',
        nozzleNumber: 'N-2',
        positionNumber: 2,
        fuelType: 'HSD',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: DispenserConfigurationScreen(
            outletId: 'outlet-01',
            repository: repository,
            expectedMsNozzles: 1,
            expectedHsdNozzles: 1,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Dispenser Configuration'), findsOneWidget);
      expect(
        find.text(
          'Outlet registered. Planned nozzle configuration: 1 MS and 1 HSD (2 total).',
        ),
        findsOneWidget,
      );
      expect(find.text('Dispenser Machine 1'), findsOneWidget);

      final continueButton = find.text('SAVE CONFIGURATION & CONTINUE');
      await tester.scrollUntilVisible(
        continueButton,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(continueButton);
      await tester.pumpAndSettle();

      expect(find.byType(OwnerDashboardScreen), findsOneWidget);
      expect(find.text('Owner Dashboard'), findsOneWidget);
      expect(find.text('Welcome, New Owner'), findsOneWidget);
      expect(find.text('Fresh Station'), findsOneWidget);
    },
  );
}
