import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';
import '../page_objects/products_page.dart';
import '../page_objects/cart_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late BaseTest base;
  late LoginPage login;
  late HomePage home;
  late ProductsPage products;
  late CartPage cart;

  setUp(() {
    base = BaseTest();
    login = LoginPage();
    home = HomePage();
    products = ProductsPage();
    cart = CartPage();
  });

  group('Products Page Tests', () {
    Future<void> loginAndOpenProducts(WidgetTester tester) async {
      await base.startApp(tester);
      await login.login(tester);
      await home.openProducts(tester);
      expect(products.cartBadge, findsOneWidget);
    }

    testWidgets('TC10: Should complete checkout flow successfully', (tester) async {
      await loginAndOpenProducts(tester);

      await products.tapAddToCart(tester, 1);

      expect(find.text('1'), findsOneWidget);
      expect(products.cartBadge, findsOneWidget);

      await products.goToCheckout(tester);

      expect(cart.checkoutSuccessText, findsOneWidget);
      expect(cart.successMessage, findsOneWidget);
    });

    testWidgets('TC14: Should navigate back from products to home page', (tester) async {
      await loginAndOpenProducts(tester);

      await home.goBack(tester);
      expect(home.goToProductsButton, findsOneWidget);
    });

    testWidgets('TC15: Cart badge should persist after navigating to checkout and returning to products page', (
      tester,
    ) async {
      await loginAndOpenProducts(tester);

      const int addTimes = 3;
      await products.tapAddToCart(tester, addTimes);

      final initialCartCount = products.getCartBadgeValue(tester);
      expect(initialCartCount, addTimes);

      await products.goToCheckout(tester);

      expect(cart.checkoutSuccessText, findsOneWidget);

      await home.goBack(tester);

      final returnedCartCount = products.getCartBadgeValue(tester);
      expect(returnedCartCount, addTimes);
    });
  });
}
