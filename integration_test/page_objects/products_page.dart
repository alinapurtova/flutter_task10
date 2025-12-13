import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'base_page.dart';

class ProductsPage extends BasePage {
  ProductsPage(super.tester);

  final addToCartButton = find.byKey(const Key('addToCart_1'));
  final goToCartButton = find.byKey(const Key('goToCartButton'));
  final cartBadge = find.byKey(const Key('cartBadge'));

  Future<void> addToCart(int times) async {
    for (int i = 0; i < times; i++) {
      await tap(addToCartButton);
    }
  }

  int getCartCount() {
    return int.parse(getText(cartBadge));
  }

  Future<void> goToCheckout() async {
    await tap(goToCartButton);
  }
}
