import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

class CounterPage {
  final textField = find.byKey(const Key('textField'));
  final submitButton = find.byKey(const Key('submitButton'));
  final temporaryText = find.byKey(const Key('temporaryText'));
  final removeTextButton = find.byKey(const Key('removeTextButton'));
  final delayedText = find.byKey(const Key('delayedText'));

  final counterText = find.byKey(const Key('counterText'));
  final incrementButton = find.byKey(const Key('increment'));

  Future<void> enterText(WidgetTester tester, String text) async {
    await tester.enterText(textField, text);
    await tester.pumpAndSettle();
  }

  Future<void> tapSubmit(WidgetTester tester) async {
    await tester.tap(submitButton);
    await tester.pump();
  }

  Future<void> removeTemporaryText(WidgetTester tester) async {
    await tester.tap(removeTextButton);
    await tester.pumpAndSettle();
  }

  Future<void> tapIncrement(WidgetTester tester, int times) async {
    for (int i = 0; i < times; i++) {
      await tester.tap(incrementButton);
      await tester.pump();
    }
  }

  int extractCounterValue(String text) {
    return int.parse(text.replaceAll('Counter: ', '').trim());
  }
}
