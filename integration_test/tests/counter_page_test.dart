import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:faker/faker.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';
import '../page_objects/counter_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final faker = Faker();
  late BaseTest base;
  late LoginPage login;
  late HomePage home;
  late CounterPage counter;

  setUp(() async {
    base = BaseTest();
    login = LoginPage();
    home = HomePage();
    counter = CounterPage();
  });

  group('Counter Page Tests', () {
    Future<void> loginAndOpenCounter(WidgetTester tester) async {
      await base.startApp(tester);
      await login.login(tester);
      await home.openCounter(tester);
    }

    testWidgets('TC1: Should enter text into Counter text field', (tester) async {
      await loginAndOpenCounter(tester);

      final input = faker.lorem.sentence();
      await counter.enterText(tester, input);
      expect(find.text(input), findsOneWidget);
    });

    testWidgets('TC2: Should show snackbar when Submit button is tapped', (tester) async {
      await loginAndOpenCounter(tester);

      await counter.tapSubmit(tester);
      expect(find.text('Button tapped!'), findsOneWidget);
    });

    testWidgets('TC3: Should display delayed text after 2 seconds', (tester) async {
      await loginAndOpenCounter(tester);

      expect(counter.delayedText, findsNothing);
      await tester.pump(const Duration(seconds: 2));
      expect(counter.delayedText, findsOneWidget);
    });

    testWidgets('TC4: Should remove temporary text when Remove Text button is tapped', (tester) async {
      await loginAndOpenCounter(tester);

      expect(counter.temporaryText, findsOneWidget);
      await counter.removeTemporaryText(tester);
      expect(counter.temporaryText, findsNothing);
    });

    testWidgets('TC11: Should increment counter correctly when add-button is tapped', (tester) async {
      await loginAndOpenCounter(tester);

      expect(counter.counterText, findsOneWidget);
      final initialText = tester.widget<Text>(counter.counterText).data!;
      final initialValue = counter.extractCounterValue(initialText);
      expect(initialValue, 0);

      const taps = 3;
      await counter.tapIncrement(tester, taps);

      final updatedText = tester.widget<Text>(counter.counterText).data!;
      final updatedValue = counter.extractCounterValue(updatedText);

      expect(updatedValue, initialValue + taps);
    });

    testWidgets('TC12: Text entered in Counter should reset after navigating back and reopening Counter page', (tester) async {
      await loginAndOpenCounter(tester);

      final typedText = faker.lorem.words(3).join(' ');
      await counter.enterText(tester, typedText);
      expect(find.text(typedText), findsOneWidget);
      await home.goBack(tester); 
      expect(home.goToCounterButton, findsOneWidget);

      await home.openCounter(tester);
      final textFieldWidget = tester.widget<TextField>(counter.textField);
      expect(textFieldWidget.controller?.text ?? '', equals(''));
    });
  });
}
