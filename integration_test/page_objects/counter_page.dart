import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'base_page.dart';

class CounterPage extends BasePage {
  CounterPage(super.tester);

  final textField = find.byKey(const Key('textField'));
  final submitButton = find.byKey(const Key('submitButton'));
  final temporaryText = find.byKey(const Key('temporaryText'));
  final removeTextButton = find.byKey(const Key('removeTextButton'));
  final delayedText = find.byKey(const Key('delayedText'));

  final counterText = find.byKey(const Key('counterText'));
  final incrementButton = find.byKey(const Key('increment'));

  Future<void> enterCounterText(String text) async {
    await enterText(textField, text);
  }

  Future<void> submit() async {
    await tap(submitButton);
  }

  Future<void> removeTemporaryText() async {
    await tap(removeTextButton);
  }

  Future<void> tapIncrement(int times) async {
    for (int i = 0; i < times; i++) {
      await tap(incrementButton);
    }
  }

  int getCounterValue() {
    final text = getText(counterText);
    return int.parse(text.replaceAll('Counter: ', '').trim());
  }

  // int extractCounterValue(String text) {
  //   return int.parse(text.replaceAll('Counter: ', '').trim());
  // }
}
