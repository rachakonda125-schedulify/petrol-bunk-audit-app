import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/data/app_database.dart';
import 'package:petrol_bunk_audit_app/data/authentication_repository.dart';
import 'package:petrol_bunk_audit_app/data/credential_security.dart';
import 'package:petrol_bunk_audit_app/data/outlet_repository.dart';
import 'package:petrol_bunk_audit_app/widgets/authenticated_session_guard.dart';

void main() {
  testWidgets('deactivated Manager is redirected immediately on app resume', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    final security = CredentialSecurity(workFactor: 1000);
    final ownerAuthentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    final managerAuthentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );

    final ownerCredential = await security.hash('OwnerPassword1!');
    await OutletRepository(database).saveOutlet(
      id: 'resume-outlet',
      ownerName: 'Owner',
      name: 'Resume Outlet',
      dealerCode: 'D-1',
      oilCompany: 'Company',
      address: 'Road',
      city: 'Town',
      state: 'State',
      pinCode: '100000',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'resume-owner',
        displayName: 'Owner',
        mobileNumber: '9876543210',
        email: 'owner@example.test',
        credential: ownerCredential,
      ),
    );
    final owner = await ownerAuthentication.signInOwner(
      mobileNumber: '9876543210',
      password: 'OwnerPassword1!',
    );
    await ownerAuthentication.createManager(
      actor: owner,
      id: 'resume-manager',
      displayName: 'Resume Manager',
      mobileNumber: '9876543211',
      initialPin: '12345678',
    );
    final manager = await managerAuthentication.signInManager(
      mobileNumber: '9876543211',
      pin: '12345678',
    );

    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (_) => const Scaffold(body: Text('Authentication screen')),
          '/protected': (_) => AuthenticatedSessionGuard(
            session: manager,
            authenticationRepository: managerAuthentication,
            child: const Scaffold(body: Text('Protected Manager screen')),
          ),
        },
      ),
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed('/protected');
    await tester.pump();
    await tester.pump();
    expect(find.text('Protected Manager screen'), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final ownerAgain = await ownerAuthentication.signInOwner(
      mobileNumber: '9876543210',
      password: 'OwnerPassword1!',
    );
    await ownerAuthentication.deactivateManager(
      actor: ownerAgain,
      managerId: 'resume-manager',
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Protected Manager screen'), findsNothing);
    expect(find.text('Authentication screen'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await database.close();
  });

  testWidgets('an open authenticated route closes after manager deactivation', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    final security = CredentialSecurity(workFactor: 1000);
    final ownerAuthentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );
    final managerAuthentication = AuthenticationRepository(
      database,
      credentialSecurity: security,
    );

    final ownerCredential = await security.hash('OwnerPassword1!');
    await OutletRepository(database).saveOutlet(
      id: 'guard-outlet',
      ownerName: 'Owner',
      name: 'Test Outlet',
      dealerCode: 'D-1',
      oilCompany: 'Company',
      address: 'Road',
      city: 'Town',
      state: 'State',
      pinCode: '100000',
      numberOfPumps: 1,
      ownerAccount: OwnerAccountSetup(
        accountId: 'guard-owner',
        displayName: 'Owner',
        mobileNumber: '9876543200',
        email: 'owner@example.test',
        credential: ownerCredential,
      ),
    );
    final owner = await ownerAuthentication.signInOwner(
      mobileNumber: '9876543200',
      password: 'OwnerPassword1!',
    );
    await ownerAuthentication.createManager(
      actor: owner,
      id: 'guard-manager',
      displayName: 'Manager',
      mobileNumber: '9876543201',
      initialPin: '12345678',
    );
    final manager = await managerAuthentication.signInManager(
      mobileNumber: '9876543201',
      pin: '12345678',
    );

    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (_) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.pushNamed(context, '/protected'),
                child: const Text('Sign in'),
              ),
            ),
          ),
          '/protected': (_) => AuthenticatedSessionGuard(
            session: manager,
            authenticationRepository: managerAuthentication,
            child: const Scaffold(body: Text('Manager protected screen')),
          ),
        },
      ),
    );

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Manager protected screen'), findsOneWidget);

    final ownerAgain = await ownerAuthentication.signInOwner(
      mobileNumber: '9876543200',
      password: 'OwnerPassword1!',
    );
    await ownerAuthentication.deactivateManager(
      actor: ownerAgain,
      managerId: 'guard-manager',
    );

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Manager protected screen'), findsNothing);
    expect(find.text('Sign in'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await database.close();
  });
}
