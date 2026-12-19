import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/screens/manager_accounts_screen.dart';
import 'package:petrol_bunk_audit_app/screens/manager_login_screen.dart';

void main() {
  late AppDatabase database;
  late AuthenticationRepository authentication;
  late AuthenticationRepository secondAuthentication;
  late AuthenticatedSession owner;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    final security = CredentialSecurity(workFactor: 1000);
    authentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    secondAuthentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    final credential = await security.hash('OwnerPassword1!');
    await OutletRepository(database).saveOutlet(
      id: 'pin-ui-outlet',
      ownerName: 'Owner',
      name: 'PIN UI Outlet',
      dealerCode: 'D-1',
      oilCompany: 'Company',
      address: 'Road',
      city: 'Town',
      state: 'State',
      pinCode: '100000',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'pin-ui-owner',
        displayName: 'Owner',
        mobileNumber: '9876543100',
        email: 'owner@example.test',
        credential: credential,
      ),
    );
    owner = await authentication.signInOwner(
      mobileNumber: '9876543100',
      password: 'OwnerPassword1!',
    );
  });

  tearDown(() async => database.close());

  Future<void> pumpManagerAccounts(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ManagerAccountsScreen(session: owner, repository: authentication),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Manager creation UI accepts eight digits and rejects other PINs',
    (tester) async {
      await pumpManagerAccounts(tester);
      final invalidPins = ['1234567', '123456789', '1234abcd'];
      for (var index = 0; index < invalidPins.length; index++) {
        await tester.enterText(find.byType(TextField).at(0), 'Manager $index');
        await tester.enterText(
          find.byType(TextField).at(1),
          '98765432${11 + index}',
        );
        await tester.enterText(
          find.byType(TextField).at(2),
          invalidPins[index],
        );
        await tester.tap(find.text('CREATE MANAGER'));
        await tester.pump();
        expect(find.text('PIN must be exactly 8 digits.'), findsOneWidget);
        await tester.pump(const Duration(seconds: 4));
      }
      expect(await database.select(database.accounts).get(), hasLength(1));

      await tester.enterText(find.byType(TextField).at(0), 'Valid Manager');
      await tester.enterText(find.byType(TextField).at(1), '9876543219');
      await tester.enterText(find.byType(TextField).at(2), '12345678');
      await tester.tap(find.text('CREATE MANAGER'));
      await tester.pumpAndSettle();

      final managers = await authentication.getManagers(actor: owner);
      expect(managers, hasLength(1));
      expect(managers.single.mobileNumber, '9876543219');
      final validManagerSession = await secondAuthentication.signInManager(
        mobileNumber: '9876543219',
        pin: '12345678',
      );
      expect(validManagerSession.displayName, 'Valid Manager');
    },
  );

  testWidgets('Manager reset UI accepts eight digits and rejects other PINs', (
    tester,
  ) async {
    await authentication.createManager(
      actor: owner,
      id: 'pin-reset-manager',
      displayName: 'Reset Manager',
      mobileNumber: '9876543220',
      initialPin: '11112222',
    );
    await pumpManagerAccounts(tester);

    final resetMenu = find.byType(PopupMenuButton<String>);
    await tester.ensureVisible(resetMenu);
    await tester.tap(resetMenu);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset PIN'));
    await tester.pumpAndSettle();
    for (final invalidPin in ['7654321', '765432109', '7654abcd']) {
      await tester.enterText(find.byType(TextField).last, invalidPin);
      await tester.tap(find.text('Reset'));
      await tester.pump();
      expect(find.text('PIN must be exactly 8 digits.'), findsOneWidget);
    }
    await expectLater(
      secondAuthentication.signInManager(
        mobileNumber: '9876543220',
        pin: '11112222',
      ),
      completes,
    );
    await tester.enterText(find.byType(TextField).last, '87654321');
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    await expectLater(
      secondAuthentication.signInManager(
        mobileNumber: '9876543220',
        pin: '87654321',
      ),
      completes,
    );
  });

  testWidgets(
    'Manager login UI rejects invalid PINs and accepts eight digits',
    (tester) async {
      await authentication.createManager(
        actor: owner,
        id: 'pin-login-manager',
        displayName: 'Login Manager',
        mobileNumber: '9876543230',
        initialPin: '12345678',
      );
      await tester.pumpWidget(
        MaterialApp(
          home: ManagerLoginScreen(
            repository: secondAuthentication,
            authenticatedScreenBuilder: (_) =>
                const Scaffold(body: Text('Manager authenticated')),
          ),
        ),
      );

      for (final invalidPin in ['1234567', '123456789', '1234abcd']) {
        await tester.enterText(find.byType(TextField).at(0), '9876543230');
        await tester.enterText(find.byType(TextField).at(1), invalidPin);
        await tester.tap(find.text('SIGN IN'));
        await tester.pump();
        expect(find.text('PIN must be exactly 8 digits.'), findsOneWidget);
        expect(secondAuthentication.currentSession, isNull);
        await tester.pump(const Duration(seconds: 4));
      }

      await tester.enterText(find.byType(TextField).at(0), '9876543230');
      await tester.enterText(find.byType(TextField).at(1), '12345678');
      await tester.tap(find.text('SIGN IN'));
      await tester.pumpAndSettle();
      expect(find.text('Manager authenticated'), findsOneWidget);
      expect(secondAuthentication.currentSession?.role.name, 'manager');
    },
  );
}
