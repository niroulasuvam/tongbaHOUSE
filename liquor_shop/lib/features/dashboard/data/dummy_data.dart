import 'package:material_ui/material_ui.dart';

/// Placeholder data for the Sprint 2 dashboard. Every tab reads from here
/// until the real product, cart and profile APIs are connected in later
/// sprints. All brand names are fictional.

const String kDummyBottleImage = 'assets/images/Liquor-Bottle-PNG-Cutout.png';

class DummyCategory {
  const DummyCategory({required this.name, required this.icon});

  final String name;
  final IconData icon;
}

class DummyProduct {
  const DummyProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.volume,
    required this.abv,
    required this.rating,
    this.inStock = true,
    this.isPopular = false,
    this.isNew = false,
    this.image = kDummyBottleImage,
  });

  final String id;
  final String name;
  final String category;

  /// Price in Nepali rupees (NPR).
  final int price;
  final String volume;

  /// Alcohol by volume, in percent.
  final double abv;
  final double rating;
  final bool inStock;
  final bool isPopular;
  final bool isNew;
  final String image;

  /// Short dummy description, based on the category.
  String get description => switch (category) {
    'Whiskey' => 'A smooth, oak-aged whiskey with notes of honey, vanilla and a warm, lingering finish.',
    'Vodka' => 'Crystal clear vodka, filtered through glacier water for a clean and crisp taste.',
    'Rum' => 'Rich dark rum with hints of caramel, molasses and gentle spice.',
    'Wine' => 'Grown in the high valleys of Nepal, balanced with fresh fruit and a soft finish.',
    'Beer' => 'A crisp, refreshing lager brewed locally in small batches.',
    _ => 'A traditional Nepali drink, made the way it has been for generations.',
  };
}

class DummyNotification {
  const DummyNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    this.unread = false,
  });

  final String title;
  final String message;
  final String time;
  final IconData icon;
  final bool unread;
}

class DummyCartItem {
  const DummyCartItem({required this.product, required this.quantity});

  final DummyProduct product;
  final int quantity;

  int get lineTotal => product.price * quantity;
}

class DummyUser {
  const DummyUser({required this.fullName, required this.email, required this.memberSince});

  final String fullName;
  final String email;
  final String memberSince;

  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}

class DummyPromo {
  const DummyPromo({required this.title, required this.subtitle, required this.code});

  final String title;
  final String subtitle;
  final String code;
}

class DummyData {
  DummyData._();

  static const List<DummyCategory> categories = [
    DummyCategory(name: 'Whiskey', icon: Icons.wine_bar_outlined),
    DummyCategory(name: 'Vodka', icon: Icons.local_bar_outlined),
    DummyCategory(name: 'Rum', icon: Icons.liquor_outlined),
    DummyCategory(name: 'Wine', icon: Icons.wine_bar),
    DummyCategory(name: 'Beer', icon: Icons.sports_bar_outlined),
    DummyCategory(name: 'Local', icon: Icons.local_drink_outlined),
  ];

  static const List<DummyProduct> products = [
    DummyProduct(
      id: 'p1',
      name: 'Himalayan Reserve 12 Yr',
      category: 'Whiskey',
      price: 6500,
      volume: '750 ml',
      abv: 40,
      rating: 4.8,
      isPopular: true,
    ),
    DummyProduct(
      id: 'p2',
      name: 'Everest Gold Blend',
      category: 'Whiskey',
      price: 3200,
      volume: '750 ml',
      abv: 42,
      rating: 4.5,
      isPopular: true,
    ),
    DummyProduct(
      id: 'p3',
      name: 'Glacier Pure Vodka',
      category: 'Vodka',
      price: 2400,
      volume: '750 ml',
      abv: 40,
      rating: 4.3,
      isNew: true,
    ),
    DummyProduct(
      id: 'p4',
      name: 'Annapurna Dark Rum',
      category: 'Rum',
      price: 2800,
      volume: '750 ml',
      abv: 40,
      rating: 4.4,
      isPopular: true,
    ),
    DummyProduct(
      id: 'p5',
      name: 'Mustang Valley Red',
      category: 'Wine',
      price: 3900,
      volume: '750 ml',
      abv: 13,
      rating: 4.6,
      isNew: true,
    ),
    DummyProduct(
      id: 'p6',
      name: 'Ilam Hills White',
      category: 'Wine',
      price: 3500,
      volume: '750 ml',
      abv: 12,
      rating: 4.2,
      inStock: false,
    ),
    DummyProduct(
      id: 'p7',
      name: 'Kathmandu Craft Lager',
      category: 'Beer',
      price: 450,
      volume: '650 ml',
      abv: 5,
      rating: 4.1,
      isNew: true,
    ),
    DummyProduct(
      id: 'p8',
      name: 'Traditional Tongba Kit',
      category: 'Local',
      price: 900,
      volume: '1 pot',
      abv: 6,
      rating: 4.9,
      isPopular: true,
      isNew: true,
    ),
    DummyProduct(
      id: 'p9',
      name: 'Village Raksi',
      category: 'Local',
      price: 1200,
      volume: '500 ml',
      abv: 35,
      rating: 4.7,
    ),
  ];

  static List<DummyProduct> get popular => products.where((p) => p.isPopular).toList();

  static List<DummyProduct> get newArrivals => products.where((p) => p.isNew).toList();

  static List<DummyProduct> byCategory(String? category) =>
      category == null ? products : products.where((p) => p.category == category).toList();

  /// Products whose name or category contains [query], ignoring case.
  static List<DummyProduct> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return products;
    return products.where((p) => p.name.toLowerCase().contains(q) || p.category.toLowerCase().contains(q)).toList();
  }

  static const DummyPromo featuredPromo = DummyPromo(
    title: 'New Year Offer',
    subtitle: '15% off all whiskey',
    code: 'NEWYEAR15',
  );

  static final List<DummyCartItem> cartItems = [
    DummyCartItem(product: products[0], quantity: 1),
    DummyCartItem(product: products[7], quantity: 2),
    DummyCartItem(product: products[6], quantity: 4),
  ];

  /// Nepal VAT rate.
  static const double vatRate = 0.13;
  static const int deliveryFee = 150;

  static int get cartSubtotal => cartItems.fold(0, (sum, item) => sum + item.lineTotal);

  static int get cartVat => (cartSubtotal * vatRate).round();

  static int get cartTotal => cartSubtotal + cartVat + deliveryFee;

  static const List<DummyNotification> notifications = [
    DummyNotification(
      title: 'New Year Offer',
      message: 'Use code NEWYEAR15 for 15% off all whiskey.',
      time: '2h ago',
      icon: Icons.local_offer_outlined,
      unread: true,
    ),
    DummyNotification(
      title: 'New arrival',
      message: 'Mustang Valley Red is now available.',
      time: '5h ago',
      icon: Icons.new_releases_outlined,
      unread: true,
    ),
    DummyNotification(
      title: 'Order delivered',
      message: 'Your order #TH1024 has been delivered.',
      time: 'Yesterday',
      icon: Icons.local_shipping_outlined,
    ),
    DummyNotification(
      title: 'Welcome to Tongba House',
      message: 'Thanks for joining! Explore our premium collection.',
      time: '3 days ago',
      icon: Icons.celebration_outlined,
    ),
  ];

  static int get unreadNotifications => notifications.where((n) => n.unread).length;

  static const DummyUser user = DummyUser(
    fullName: 'Tongba Customer',
    email: 'customer@tongbahouse.com',
    memberSince: '2026',
  );

  /// Formats a rupee amount, e.g. 6500 -> "Rs 6,500".
  static String formatPrice(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return 'Rs $buffer';
  }
}
