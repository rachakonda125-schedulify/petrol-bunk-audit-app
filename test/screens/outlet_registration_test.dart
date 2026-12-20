import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/data/registration_credential_draft.dart';
import 'package:petrol_bunk_audit_app/screens/dispenser_configuration_screen.dart';
import 'package:petrol_bunk_audit_app/screens/outlet_registration_screen.dart';

class FailingSignInAuthentication extends AuthenticationRepository {
  FailingSignInAuthentication(super.database)
    : super(credentialSecurity: CredentialSecurity(workFactor: 1000));

  @override
  Future<AuthenticatedSession> signInOwner({
    required String mobileNumber,
    required String password,
  }) => Future.error(StateError('forced sign-in failure'));
}

void main() {
  late AppDatabase database;
  late AuthenticationRepository authentication;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    authentication = AuthenticationRepository(
      database,
      credentialSecurity: CredentialSecurity(workFactor: 1000),
    );
    RegistrationCredentialDraft.instance.set(
      ownerName: 'Test Owner',
      mobileNumber: '9000000000',
      email: 'owner@example.com',
      password: 'GoodPassword1!',
    );
  });

  tearDown(() async {
    RegistrationCredentialDraft.instance.clear();
    await database.close();
  });

  Finder textField(String label) => find.widgetWithText(TextFormField, label);

  Future<void> enterLabeledText(
    WidgetTester tester,
    String label,
    String value,
  ) async {
    final field = textField(label);
    await tester.ensureVisible(field);
    await tester.pumpAndSettle();
    await tester.enterText(field, value);
  }

  Future<void> selectDropdown(
    WidgetTester tester,
    String label,
    String value,
  ) async {
    final dropdownLabel = find.text(label).first;
    await tester.ensureVisible(dropdownLabel);
    await tester.pumpAndSettle();
    await tester.tap(dropdownLabel);
    await tester.pumpAndSettle();
    await tester.tap(find.text(value).last);
    await tester.pumpAndSettle();
  }

  Future<void> tapRegister(WidgetTester tester) async {
    final button = find.text('REGISTER OUTLET');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pump();

    // Failed post-commit sign-in keeps the submit spinner running while the
    // recovery dialog is open, so pumpAndSettle cannot be used on that path.
    for (var i = 0; i < 80; i++) {
      final dialogOpen = find.text('Outlet registered').evaluate().isNotEmpty;
      final navigated = find
          .byType(DispenserConfigurationScreen)
          .evaluate()
          .isNotEmpty;
      final validationShown = find
          .text('Enter outlet name')
          .evaluate()
          .isNotEmpty;
      final duplicateShown = find
          .text('This mobile number is already registered.')
          .evaluate()
          .isNotEmpty;
      if (dialogOpen || navigated || validationShown || duplicateShown) {
        break;
      }
      await tester.pump(const Duration(milliseconds: 50));
    }

    if (find.byType(DispenserConfigurationScreen).evaluate().isNotEmpty ||
        find.text('Enter outlet name').evaluate().isNotEmpty) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
  }

  Future<void> enterValidForm(WidgetTester tester) async {
    await enterLabeledText(tester, 'Outlet Name', 'Station');
    await selectDropdown(tester, 'Oil Company', 'BPCL');
    await enterLabeledText(tester, 'Dealer Code', 'D-1');
    await enterLabeledText(tester, 'Outlet Address', 'Main road');
    await enterLabeledText(tester, 'City / Town', 'City');
    await selectDropdown(tester, 'State', 'Karnataka');
    await enterLabeledText(tester, 'PIN Code', '560001');
    await selectDropdown(tester, 'Number of Dispenser Machines', '2');
    await selectDropdown(tester, 'MS (Petrol) Nozzles', '4');
    await selectDropdown(tester, 'HSD (Diesel) Nozzles', '4');
  }

  Future<void> showScreen(
    WidgetTester tester, {
    AuthenticationRepository? auth,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: OutletRegistrationScreen(
          ownerName: 'Test Owner',
          mobileNumber: '9000000000',
          email: 'owner@example.com',
          repository: OutletRepository(database),
          authentication: auth ?? authentication,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('invalid submission displays field validation', (tester) async {
    await showScreen(tester);
    await tapRegister(tester);
    expect(find.text('Enter outlet name'), findsOneWidget);
    expect(await database.select(database.outlets).get(), isEmpty);
  });

  testWidgets('successful registration navigates with selected nozzle counts', (
    tester,
  ) async {
    await showScreen(tester);
    await enterValidForm(tester);
    await tapRegister(tester);
    expect(find.byType(DispenserConfigurationScreen), findsOneWidget);
    final screen = tester.widget<DispenserConfigurationScreen>(
      find.byType(DispenserConfigurationScreen),
    );
    expect(screen.expectedMsNozzles, 4);
    expect(screen.expectedHsdNozzles, 4);
    expect(await database.select(database.outlets).get(), hasLength(1));
    expect(await database.select(database.accounts).get(), hasLength(1));
    expect(await database.select(database.pumps).get(), hasLength(2));
  });

  testWidgets(
    'failed post-commit sign-in keeps one outlet and offers owner login',
    (tester) async {
      await showScreen(tester, auth: FailingSignInAuthentication(database));
      await enterValidForm(tester);
      await tapRegister(tester);
      expect(find.text('Outlet registered'), findsOneWidget);
      expect(find.text('GO TO OWNER LOGIN'), findsOneWidget);
      expect(await database.select(database.outlets).get(), hasLength(1));
      await tester.tap(find.text('TRY AGAIN'));
      await tester.pumpAndSettle();
      await tapRegister(tester);
      expect(await database.select(database.outlets).get(), hasLength(1));
    },
  );

  testWidgets('duplicate mobile is rejected without creating a second outlet', (
    tester,
  ) async {
    final credential = await authentication.hashCredential('GoodPassword1!');
    await OutletRepository(database).saveOutlet(
      id: 'existing-outlet',
      ownerName: 'Existing Owner',
      name: 'Existing Station',
      dealerCode: 'D-0',
      oilCompany: 'BPCL',
      address: 'Road',
      city: 'City',
      state: 'Karnataka',
      pinCode: '560001',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'owner-existing',
        displayName: 'Existing Owner',
        mobileNumber: '9000000000',
        email: 'existing@example.com',
        credential: credential,
      ),
    );

    await showScreen(tester);
    await enterValidForm(tester);
    await tapRegister(tester);

    expect(find.text('This mobile number is already registered.'), findsOneWidget);
    expect(find.textContaining('UNIQUE constraint'), findsNothing);
    expect(await database.select(database.outlets).get(), hasLength(1));
    expect(await database.select(database.accounts).get(), hasLength(1));
  });

  test('registration transaction rolls back outlet when account insert fails', () async {
    final auth = AuthenticationRepository(
      database,
      credentialSecurity: CredentialSecurity(workFactor: 1000),
    );
    final credential = await auth.hashCredential('GoodPassword1!');
    await database.customStatement('''CREATE TRIGGER fail_registration_account
      BEFORE INSERT ON accounts BEGIN SELECT RAISE(ABORT, 'forced failure'); END''');
    await expectLater(
      OutletRepository(database).saveOutlet(
        id: 'transaction-failure',
        ownerName: 'Owner',
        name: 'Station',
        dealerCode: 'D',
        oilCompany: 'BPCL',
        address: 'Road',
        city: 'City',
        state: 'Karnataka',
        pinCode: '560001',
        numberOfPumps: 2,
        ownerAccount: OwnerAccountSetup(
          accountId: 'owner-fail',
          displayName: 'Owner',
          mobileNumber: '9000000000',
          email: 'owner@example.com',
          credential: credential,
        ),
      ),
      throwsA(anything),
    );
    expect(await database.select(database.outlets).get(), isEmpty);
    expect(await database.select(database.accounts).get(), isEmpty);
    expect(await database.select(database.pumps).get(), isEmpty);
  });

  test('duplicate owner mobile rolls back the second outlet', () async {
    final credential = await authentication.hashCredential('GoodPassword1!');
    await OutletRepository(database).saveOutlet(
      id: 'outlet-one',
      ownerName: 'Owner',
      name: 'Station One',
      dealerCode: 'D-1',
      oilCompany: 'BPCL',
      address: 'Road',
      city: 'City',
      state: 'Karnataka',
      pinCode: '560001',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'owner-one',
        displayName: 'Owner',
        mobileNumber: '9000000000',
        email: 'owner@example.com',
        credential: credential,
      ),
    );

    await expectLater(
      OutletRepository(database).saveOutlet(
        id: 'outlet-two',
        ownerName: 'Owner',
        name: 'Station Two',
        dealerCode: 'D-2',
        oilCompany: 'BPCL',
        address: 'Road',
        city: 'City',
        state: 'Karnataka',
        pinCode: '560001',
        numberOfPumps: 1,
        ownerAccount: OwnerAccountSetup(
          accountId: 'owner-two',
          displayName: 'Owner',
          mobileNumber: '9000000000',
          email: 'owner@example.com',
          credential: credential,
        ),
      ),
      throwsStateError,
    );
    expect(await database.select(database.outlets).get(), hasLength(1));
    expect(await database.select(database.accounts).get(), hasLength(1));
    expect(
      await authentication.signInOwner(
        mobileNumber: '9000000000',
        password: 'GoodPassword1!',
      ),
      isA<AuthenticatedSession>(),
    );
  });
}
