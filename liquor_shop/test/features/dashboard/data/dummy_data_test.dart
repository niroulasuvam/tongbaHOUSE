import 'package:flutter_test/flutter_test.dart';
import 'package:liquor_shop/features/dashboard/data/dummy_data.dart';

void main() {
  group('DummyData', () {
    test('formats prices with thousands separators', () {
      expect(DummyData.formatPrice(450), 'Rs 450');
      expect(DummyData.formatPrice(6500), 'Rs 6,500');
      expect(DummyData.formatPrice(1234567), 'Rs 1,234,567');
    });

    test('every product belongs to a listed category', () {
      final names = DummyData.categories.map((c) => c.name).toSet();
      for (final product in DummyData.products) {
        expect(names, contains(product.category));
      }
    });

    test('filters products by category', () {
      expect(DummyData.byCategory(null), DummyData.products);
      expect(DummyData.byCategory('Wine').every((p) => p.category == 'Wine'), isTrue);
      expect(DummyData.byCategory('Wine'), hasLength(2));
    });

    test('search matches name or category, ignoring case', () {
      expect(DummyData.search('  ').length, DummyData.products.length);
      expect(DummyData.search('RAKSI').single.name, 'Village Raksi');
      expect(DummyData.search('wine'), hasLength(2));
      expect(DummyData.search('tequila'), isEmpty);
    });

    test('cart total adds VAT and delivery to the subtotal', () {
      // 6500 + 2 x 900 + 4 x 450 = 10100
      expect(DummyData.cartSubtotal, 10100);
      expect(DummyData.cartVat, 1313);
      expect(DummyData.cartTotal, 10100 + 1313 + 150);
    });

    test('user initials come from the first two names', () {
      expect(DummyData.user.initials, 'TC');
    });
  });
}
