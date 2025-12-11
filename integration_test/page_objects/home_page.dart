import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class HomePage {
  final goToCounterButton = find.byKey(const Key('goToCounterButton'));
  final goToProductsButton = find.byKey(const Key('goToProductsButton'));
  final goToListButton = find.byKey(const Key('goToLongListButton'));
  final logoutButton = find.byKey(const Key('logoutButton'));
  final backButton = find.byTooltip('Back');

  Future<void> openCounter(WidgetTester tester) async {
    await tester.tap(goToCounterButton);
    await tester.pumpAndSettle();
  }

  Future<void> openProducts(WidgetTester tester) async {
    await tester.tap(goToProductsButton);
    await tester.pumpAndSettle();
  }

  Future<void> openLongList(WidgetTester tester) async {
    await tester.tap(goToListButton);
    await tester.pumpAndSettle();
  }

  Future<void> logout(WidgetTester tester) async {
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.tap(backButton);
    await tester.pumpAndSettle();
  }
}
