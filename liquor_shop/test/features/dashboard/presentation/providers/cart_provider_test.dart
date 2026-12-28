import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquor_shop/features/dashboard/data/dummy_data.dart';
import 'package:liquor_shop/features/dashboard/presentation/providers/cart_provider.dart';

void main() {
  late ProviderContainer container;
  CartNotifier cart() => container.read(cartProvider.notifier);
  List<DummyCartItem> items() => container.read(cartProvider);

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  group('CartNotifier', () {
    test('starts with the dummy cart items', () {
      expect(items(), hasLength(DummyData.cartItems.length));
      expect(items().subtotal, DummyData.cartSubtotal);
      expect(items().total, DummyData.cartTotal);
    });

    test('adding a new product puts it in the cart with quantity 1', () {
      final vodka = DummyData.products[2];
      cart().add(vodka);
      expect(items().last.product.id, vodka.id);
      expect(items().last.quantity, 1);
    });

    test('adding a product already in the cart increases its quantity', () {
      final whiskey = DummyData.products[0];
      cart().add(whiskey);
      expect(items().firstWhere((i) => i.product.id == whiskey.id).quantity, 2);
      expect(items(), hasLength(DummyData.cartItems.length));
    });

    test('decrementing to zero removes the item', () {
      final whiskey = DummyData.products[0]; // quantity 1
      cart().decrement(whiskey.id);
      expect(items().any((i) => i.product.id == whiskey.id), isFalse);
    });

    test('item count and totals update with quantities', () {
      cart().increment(DummyData.products[6].id); // lager 4 -> 5
      expect(items().itemCount, 1 + 2 + 5);
      expect(items().subtotal, 6500 + 2 * 900 + 5 * 450);
    });

    test('an empty cart has no delivery fee', () {
      cart().clear();
      expect(items().itemCount, 0);
      expect(items().total, 0);
    });
  });
}
