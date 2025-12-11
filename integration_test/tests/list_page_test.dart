import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';
import '../page_objects/list_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late BaseTest base;
  late LoginPage login;
  late HomePage home;
  late ListPage listPage;

  setUp(() {
    base = BaseTest();
    login = LoginPage();
    home = HomePage();
    listPage = ListPage();
  });

  group('List Page Tests', () {
    Future<void> loginAndOpenList(WidgetTester tester) async {
      await base.startApp(tester);
      await login.login(tester);
      await home.openLongList(tester);
    }

    testWidgets('TC5: Should scroll list until the target item becomes visible', (tester) async {
      await loginAndOpenList(tester);

      expect(listPage.item(0), findsOneWidget);
      expect(listPage.item(50), findsNothing);
      await listPage.scrollToItem(tester, 50);
      expect(listPage.item(50), findsOneWidget);
      expect(listPage.item(0), findsNothing);
    });

    testWidgets('TC13: List items should render correctly after navigating back and reopening the list', (tester) async {
      await loginAndOpenList(tester);

      expect(listPage.item(0), findsOneWidget);
      await listPage.scrollToItem(tester, 49);
      expect(await listPage.isItemVisible(tester, 49), true);
      await home.goBack(tester);
      await home.openLongList(tester);
      expect(await listPage.isItemVisible(tester, 0), true);
      expect(await listPage.isItemVisible(tester, 49), false);
    });
  });
}
