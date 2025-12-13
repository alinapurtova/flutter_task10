import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../helpers/base_test.dart';
import '../page_objects/login_page.dart';
import '../page_objects/home_page.dart';
import '../page_objects/products_page.dart';
import '../page_objects/cart_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Products Page Tests', () {
    Future<(BaseTest, LoginPage, HomePage, ProductsPage, CartPage)>
    setupProductsFlow(WidgetTester tester) async {
      final base = BaseTest(tester);
      final login = LoginPage(tester);
      final home = HomePage(tester);
      final products = ProductsPage(tester);
      final cart = CartPage();

      await base.startApp();
      await login.login();
      await home.openProducts();

      expect(products.cartBadge, findsOneWidget);

      return (base, login, home, products, cart);
    }

    testWidgets('TC-010: Complete checkout flow successfully', (tester) async {
      final (_, _, _, products, cart) = await setupProductsFlow(tester);

      await products.addToCart(1);

      expect(products.getCartCount(), 1);

      await products.goToCheckout();

      expect(cart.checkoutSuccessText, findsOneWidget);
      expect(cart.successMessage, findsOneWidget);
    });

    testWidgets('TC-014: Navigate back from Products page to Home page', (
      tester,
    ) async {
      final (_, _, home, _, _) = await setupProductsFlow(tester);

      await home.goBack();

      expect(home.goToProductsButton, findsOneWidget);
    });

    testWidgets(
      'TC-015: Cart badge persists after checkout and back navigation',
      (tester) async {
        final (_, _, home, products, cart) = await setupProductsFlow(tester);

        const addTimes = 3;
        await products.addToCart(addTimes);

        final initialCount = products.getCartCount();
        expect(initialCount, addTimes);

        await products.goToCheckout();
        expect(cart.checkoutSuccessText, findsOneWidget);

        await home.goBack();

        final returnedCount = products.getCartCount();
        expect(returnedCount, addTimes);
      },
    );
  });
}
