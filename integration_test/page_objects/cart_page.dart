import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class CartPage {
  final checkoutSuccessText = find.byKey(const Key('checkoutSuccessText'));

  Finder get successMessage => find.text('Checkout successful!');
}
