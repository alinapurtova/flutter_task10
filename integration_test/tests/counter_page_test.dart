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

  group('Counter Page Tests', () {
    Future<(BaseTest, LoginPage, HomePage, CounterPage)> setupCounterFlow(
      WidgetTester tester,
    ) async {
      final base = BaseTest(tester);
      final login = LoginPage(tester);
      final home = HomePage(tester);
      final counter = CounterPage(tester);

      await base.startApp();
      await login.login();
      await home.openCounter();

      return (base, login, home, counter);
    }

    testWidgets('TC-001: Enter text into Counter text field', (tester) async {
      final (_, _, _, counter) = await setupCounterFlow(tester);

      final input = faker.lorem.sentence();
      await counter.enterCounterText(input);

      expect(find.text(input), findsOneWidget);
    });

    testWidgets('TC-002: Display snackbar when Submit button is tapped', (
      tester,
    ) async {
      final (_, _, _, counter) = await setupCounterFlow(tester);

      await counter.submit();
      expect(find.text('Button tapped!'), findsOneWidget);
    });

    testWidgets('TC-003: Display delayed text after 2 seconds', (tester) async {
      final (_, _, _, counter) = await setupCounterFlow(tester);

      expect(counter.delayedText, findsNothing);
      await tester.pump(const Duration(seconds: 2));
      expect(counter.delayedText, findsOneWidget);
    });

    testWidgets(
      'TC-004: Remove temporary text when Remove Text button is tapped',
      (tester) async {
        final (_, _, _, counter) = await setupCounterFlow(tester);

        expect(counter.temporaryText, findsOneWidget);
        await counter.removeTemporaryText();
        expect(counter.temporaryText, findsNothing);
      },
    );

    testWidgets(
      'TC-011: Increment counter correctly when add button is tapped',
      (tester) async {
        final (_, _, _, counter) = await setupCounterFlow(tester);

        final initialValue = counter.getCounterValue();
        expect(initialValue, 0);

        const taps = 3;
        await counter.tapIncrement(taps);

        final updatedValue = counter.getCounterValue();
        expect(updatedValue, initialValue + taps);
      },
    );

    testWidgets(
      'TC-012: Counter text reset after page reopening',
      (tester) async {
        final (_, _, home, counter) = await setupCounterFlow(tester);

        final typedText = faker.lorem.words(3).join(' ');
        await counter.enterCounterText(typedText);
        expect(find.text(typedText), findsOneWidget);

        await home.goBack();
        expect(home.goToCounterButton, findsOneWidget);

        await home.openCounter();
        final textFieldWidget = tester.widget<TextField>(counter.textField);

        expect(textFieldWidget.controller?.text ?? '', equals(''));
      },
    );
  });
}
