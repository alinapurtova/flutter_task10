import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';
import '../page_objects/list_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('List Page Tests', () {
    Future<(BaseTest, LoginPage, HomePage, ListPage)> setupList(
      WidgetTester tester,
    ) async {
      final base = BaseTest(tester);
      final loginPage = LoginPage(tester);
      final homePage = HomePage(tester);
      final listPage = ListPage(tester);

      await base.startApp();
      await loginPage.login();
      await homePage.openLongList();

      return (base, loginPage, homePage, listPage);
    }

    testWidgets(
      'TC-005: Scroll list until the target item becomes visible',
      (tester) async {
        final (_, _, homePage, listPage) = await setupList(tester);

        expect(listPage.item(0), findsOneWidget);
        expect(listPage.item(50), findsNothing);
        await listPage.scrollToItem(50);
        expect(listPage.item(50), findsOneWidget);
        expect(listPage.item(0), findsNothing);
      },
    );

    testWidgets(
      'TC-013: Render list items correctly after navigating back and reopening the list',
      (tester) async {
        final (_, _, homePage, listPage) = await setupList(tester);

        expect(listPage.item(0), findsOneWidget);
        await listPage.scrollToItem(49);
        expect(listPage.isItemVisible(49), true);
        await homePage.goBack();
        await homePage.openLongList();
        expect(listPage.isItemVisible(0), true);
        expect(listPage.isItemVisible(49), false);
      },
    );
  });
}
