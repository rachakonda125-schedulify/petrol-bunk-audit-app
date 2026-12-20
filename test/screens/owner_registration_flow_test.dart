import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:petrol_bunk_audit_app/data/registration_credential_draft.dart';
import 'package:petrol_bunk_audit_app/screens/outlet_registration_screen.dart';
import 'package:petrol_bunk_audit_app/screens/owner_email_registration_screen.dart';
import 'package:petrol_bunk_audit_app/screens/owner_otp_verification_screen.dart';
import 'package:petrol_bunk_audit_app/screens/owner_password_creation_screen.dart';
import 'package:petrol_bunk_audit_app/screens/owner_registration_screen.dart';

void main() {
  tearDown(RegistrationCredentialDraft.instance.clear);

  Future<void> pumpScreen(WidgetTester tester, Widget home) async {
    await tester.pumpWidget(MaterialApp(home: home));
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, String label) async {
    final target = find.text(label);
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('owner registration rejects an invalid mobile number', (
    tester,
  ) async {
    await pumpScreen(tester, const OwnerRegistrationScreen());
    await tester.enterText(find.byType(TextFormField).at(0), 'New Owner');
    await tester.enterText(find.byType(TextFormField).at(1), '12345');
    await tapVisible(tester, 'CONTINUE');

    expect(find.text('Enter a valid 10-digit mobile number'), findsOneWidget);
    expect(find.byType(OwnerOtpVerificationScreen), findsNothing);
  });

  testWidgets('valid owner details continue to the development OTP screen', (
    tester,
  ) async {
    await pumpScreen(tester, const OwnerRegistrationScreen());
    await tester.enterText(find.byType(TextFormField).at(0), 'New Owner');
    await tester.enterText(find.byType(TextFormField).at(1), '9876543210');
    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tapVisible(tester, 'CONTINUE');

    expect(find.byType(OwnerOtpVerificationScreen), findsOneWidget);
    expect(find.text('Mobile Number: 9876543210'), findsOneWidget);
  });

  testWidgets('development OTP rejects an incorrect code', (tester) async {
    await pumpScreen(
      tester,
      const OwnerOtpVerificationScreen(
        mobileNumber: '9876543210',
        ownerName: 'New Owner',
      ),
    );
    await tester.enterText(find.byType(TextFormField), '000000');
    await tester.tap(find.text('VERIFY OTP'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid OTP. Please try again.'), findsOneWidget);
    expect(find.byType(OwnerEmailRegistrationScreen), findsNothing);
  });

  testWidgets('development OTP accepts the stub code and opens email registration', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      const OwnerOtpVerificationScreen(
        mobileNumber: '9876543210',
        ownerName: 'New Owner',
      ),
    );
    await tester.enterText(find.byType(TextFormField), '123456');
    await tester.tap(find.text('VERIFY OTP'));
    await tester.pumpAndSettle();

    expect(find.byType(OwnerEmailRegistrationScreen), findsOneWidget);
    expect(find.text('Owner: New Owner'), findsOneWidget);
  });

  testWidgets('password creation rejects a weak password', (tester) async {
    await pumpScreen(
      tester,
      const OwnerPasswordCreationScreen(
        ownerName: 'New Owner',
        mobileNumber: '9876543210',
        email: 'owner@example.com',
      ),
    );
    await tester.enterText(find.byType(TextFormField).at(0), 'weak');
    await tester.enterText(find.byType(TextFormField).at(1), 'weak');
    await tapVisible(tester, 'CREATE PASSWORD');

    expect(find.text('Minimum 8 characters required'), findsOneWidget);
    expect(find.byType(OutletRegistrationScreen), findsNothing);
  });

  testWidgets('valid password continues to outlet registration', (tester) async {
    await pumpScreen(
      tester,
      const OwnerPasswordCreationScreen(
        ownerName: 'New Owner',
        mobileNumber: '9876543210',
        email: 'owner@example.com',
      ),
    );
    await tester.enterText(find.byType(TextFormField).at(0), 'GoodPassword1!');
    await tester.enterText(find.byType(TextFormField).at(1), 'GoodPassword1!');
    await tapVisible(tester, 'CREATE PASSWORD');

    expect(find.byType(OutletRegistrationScreen), findsOneWidget);
    expect(
      RegistrationCredentialDraft.instance.passwordFor(
        ownerName: 'New Owner',
        mobileNumber: '9876543210',
        email: 'owner@example.com',
      ),
      'GoodPassword1!',
    );
    RegistrationCredentialDraft.instance.clear();
  });
}
