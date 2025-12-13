import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_task10/main.dart' as app;

class BaseTest {
  final WidgetTester tester;
  
  BaseTest(this.tester);

  Future<void> startApp() async {
    app.main();
    await tester.pumpAndSettle();
  }
}
