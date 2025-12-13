import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final faker = Faker();

  group('Login Tests', () {
    Future<(BaseTest, LoginPage, HomePage)> setupApp(
      WidgetTester tester,
    ) async {
      final base = BaseTest(tester);
      final login = LoginPage(tester);
      final home = HomePage(tester);

      await base.startApp();

      return (base, login, home);
    }

    testWidgets('TC-006: Login with valid credentials', (tester) async {
      final (_, login, home) = await setupApp(tester);

      await login.login();
      expect(home.logoutButton, findsOneWidget);
    });

    testWidgets('TC-007: Log in with invalid password and showing an error', (
      tester,
    ) async {
      final (_, login, _) = await setupApp(tester);

      final randomPassword = faker.internet.password();
      await login.login(password: randomPassword);

      expect(login.errorText, findsOneWidget);
      expect(find.text('Invalid password'), findsOneWidget);
    });

    testWidgets('TC-008: Log out successfully and return to Login page', (tester) async {
      final (_, login, home) = await setupApp(tester);

      await login.login();
      expect(home.logoutButton, findsOneWidget);

      await home.logout();

      expect(login.loginButton, findsOneWidget);
      expect(login.emailField, findsOneWidget);
    });

    testWidgets(
      'TC-009: Log in with empty fields and showing an error',
      (tester) async {
        final (_, login, _) = await setupApp(tester);

        await tester.tap(login.loginButton);
        await tester.pumpAndSettle();

        expect(login.errorText, findsOneWidget);
        expect(find.text('Please fill in all fields'), findsOneWidget);
      },
    );
  });
}
