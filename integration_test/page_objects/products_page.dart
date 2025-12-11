import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class ProductsPage {
  final addToCartButton = find.byKey(const Key('addToCart_1'));
  final goToCartButton = find.byKey(const Key('goToCartButton'));
  final cartBadge = find.byKey(const Key('cartBadge'));

  Future<void> tapAddToCart(WidgetTester tester, int times) async {
    for (int i = 0; i < times; i++) {
      await tester.tap(addToCartButton);
      await tester.pumpAndSettle();
    }
  }

  int getCartBadgeValue(WidgetTester tester) {
    final widget = tester.widget<Text>(cartBadge);
    return int.parse(widget.data!.trim());
  }

  Future<void> goToCheckout(WidgetTester tester) async {
    await tester.tap(goToCartButton);
    await tester.pumpAndSettle();
  }
}