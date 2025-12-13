import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

abstract class BasePage {
  final WidgetTester tester;

  BasePage(this.tester);

  Future<void> tap(Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> enterText(Finder finder, String text) async {
    await tester.enterText(finder, text);
    await tester.pumpAndSettle();
  }

  Future<void> wait([Duration duration = const Duration(milliseconds: 300)]) async {
    await tester.pump(duration);
  }

  String getText(Finder finder) {
    final widget = tester.widget<Text>(finder);
    return widget.data ?? '';
  }

  Future<void> scrollUntilVisible({
    required Finder item,
    required Finder scrollable,
    double delta = 300,
  }) async {
    await tester.scrollUntilVisible(
      item,
      delta,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
  }

  bool isVisible(Finder finder) {
    return tester.any(finder);
  }
}