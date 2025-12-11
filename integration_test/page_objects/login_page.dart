import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_data/user_credentials.dart';

class LoginPage {
  final emailField = find.byKey(const Key('emailField'));
  final passwordField = find.byKey(const Key('passwordField'));
  final loginButton = find.byKey(const Key('loginButton'));
  final errorText = find.byKey(const Key('errorText'));

  final logoutButton = find.byKey(const Key('logoutButton'));

  Future<void> login(
    WidgetTester tester, {
    String email = TestUser.email,
    String password = TestUser.password,
  }) async {
    await tester.enterText(emailField, email);
    await tester.enterText(passwordField, password);
    await tester.tap(loginButton);
    await tester.pumpAndSettle();
  }
}
