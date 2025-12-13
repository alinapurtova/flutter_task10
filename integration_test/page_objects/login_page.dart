import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_data/user_credentials.dart';
import 'base_page.dart';

class LoginPage extends BasePage {
  LoginPage(super.tester);

  final emailField = find.byKey(const Key('emailField'));
  final passwordField = find.byKey(const Key('passwordField'));
  final loginButton = find.byKey(const Key('loginButton'));
  final errorText = find.byKey(const Key('errorText'));

  Future<void> login({
    String email = TestUser.email,
    String password = TestUser.password,
  }) async {
    await enterText(emailField, email);
    await enterText(passwordField, password);
    await tap(loginButton);
  }
}
