import 'package:flutter/material.dart';
import 'tab_placeholder.dart';

class CartTab extends StatelessWidget {
  const CartTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabPlaceholder(
      title: 'Cart',
      icon: Icons.shopping_bag_outlined,
      message: 'Your cart is empty.',
    );
  }
}
