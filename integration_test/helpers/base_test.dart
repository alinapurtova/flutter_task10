import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_task10/main.dart' as app;

class BaseTest {
  Future<void> startApp(WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
  }
}
