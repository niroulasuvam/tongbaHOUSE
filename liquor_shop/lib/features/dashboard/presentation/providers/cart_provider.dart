import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/dummy_data.dart';

/// Cart totals, worked out from the items in the cart.
extension CartTotals on List<DummyCartItem> {
  /// Number of bottles in the cart (sum of quantities).
  int get itemCount => fold(0, (sum, item) => sum + item.quantity);

  int get subtotal => fold(0, (sum, item) => sum + item.lineTotal);

  int get vat => (subtotal * DummyData.vatRate).round();

  /// No delivery fee for an empty cart.
  int get delivery => isEmpty ? 0 : DummyData.deliveryFee;

  int get total => subtotal + vat + delivery;
}

/// In-memory cart, starting from the dummy cart items.
class CartNotifier extends Notifier<List<DummyCartItem>> {
  @override
  List<DummyCartItem> build() => List.of(DummyData.cartItems);

  /// Adds one of [product], or bumps its quantity if it is already in the cart.
  void add(DummyProduct product) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      state = [...state, DummyCartItem(product: product, quantity: 1)];
    } else {
      _setQuantity(index, state[index].quantity + 1);
    }
  }

  void increment(String productId) {
    final index = state.indexWhere((item) => item.product.id == productId);
    if (index != -1) _setQuantity(index, state[index].quantity + 1);
  }

  /// Lowers the quantity by one; removes the item when it reaches zero.
  void decrement(String productId) {
    final index = state.indexWhere((item) => item.product.id == productId);
    if (index != -1) _setQuantity(index, state[index].quantity - 1);
  }

  void remove(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void clear() => state = [];

  void _setQuantity(int index, int quantity) {
    final updated = List.of(state);
    if (quantity <= 0) {
      updated.removeAt(index);
    } else {
      updated[index] = DummyCartItem(product: updated[index].product, quantity: quantity);
    }
    state = updated;
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<DummyCartItem>>(CartNotifier.new);
