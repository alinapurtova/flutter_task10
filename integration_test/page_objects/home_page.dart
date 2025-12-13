import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'base_page.dart';

class HomePage extends BasePage {
  HomePage(super.tester);

  final goToCounterButton = find.byKey(const Key('goToCounterButton'));
  final goToProductsButton = find.byKey(const Key('goToProductsButton'));
  final goToListButton = find.byKey(const Key('goToLongListButton'));
  final logoutButton = find.byKey(const Key('logoutButton'));
  final backButton = find.byTooltip('Back');

  Future<void> openCounter() async => tap(goToCounterButton);
  Future<void> openProducts() async => tap(goToProductsButton);
  Future<void> openLongList() async => tap(goToListButton);
  Future<void> logout() async => tap(logoutButton);
  Future<void> goBack() async => tap(backButton);
}
