import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final faker = Faker();
  late BaseTest base;
  late LoginPage login;
  late HomePage home;

  setUp(() {
    base = BaseTest();
    login = LoginPage();
    home = HomePage();
  });

  group('Login Tests', () {
    testWidgets('TC6: Should login successfully with valid credentials', (tester) async {
      await base.startApp(tester);
      
      await login.login(tester);
      expect(home.logoutButton, findsOneWidget);
    });

    testWidgets('TC7: Should show error when logging in with invalid password', (tester) async {
      await base.startApp(tester);

      final randomPassword = faker.internet.password();
      await login.login(tester, password: randomPassword);
      expect(login.errorText, findsOneWidget);
      expect(find.text('Invalid password'), findsOneWidget);
    });

    testWidgets('TC8: Should logout successfully and return to login page', (tester) async {
      await base.startApp(tester);

      await login.login(tester);
      expect(home.logoutButton, findsOneWidget);

      await home.logout(tester);

      expect(login.loginButton, findsOneWidget);
      expect(login.emailField, findsOneWidget);
    });

    testWidgets('TC9: Should show error when trying to login with empty fields', (tester) async {
      await base.startApp(tester);

      await tester.tap(login.loginButton);
      await tester.pumpAndSettle();

      expect(login.errorText, findsOneWidget);
      expect(find.text('Please fill in all fields'), findsOneWidget);
    });
  });
}