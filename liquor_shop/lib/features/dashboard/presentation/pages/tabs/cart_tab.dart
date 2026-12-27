import 'package:flutter/material.dart';
import '../../../../../theme/theme.dart';
import '../../../data/dummy_data.dart';
import '../../widgets/product_card.dart';

class CartTab extends StatelessWidget {
  const CartTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final items = DummyData.cartItems;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
            child: Text('My Cart', style: textTheme.headlineMedium),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              '${items.length} items',
              style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _CartItemTile(item: items[index]),
            ),
          ),
          const _CartSummary(),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final DummyCartItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ProductImage(path: item.product.image),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name, style: textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(item.product.volume, style: textTheme.bodySmall),
                const SizedBox(height: 6),
                Text(
                  DummyData.formatPrice(item.product.price),
                  style: textTheme.titleSmall?.copyWith(color: AppTheme.primaryColor),
                ),
              ],
            ),
          ),
          _QuantityControl(quantity: item.quantity),
        ],
      ),
    );
  }
}

class _QuantityControl extends StatelessWidget {
  const _QuantityControl({required this.quantity});

  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkFieldFill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(6),
            child: Icon(Icons.remove, size: 16, color: AppTheme.textMuted),
          ),
          Text('$quantity', style: Theme.of(context).textTheme.titleSmall),
          const Padding(
            padding: EdgeInsets.all(6),
            child: Icon(Icons.add, size: 16, color: AppTheme.primaryColor),
          ),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      decoration: const BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Subtotal', value: DummyData.formatPrice(DummyData.cartSubtotal)),
          _SummaryRow(label: 'VAT (13%)', value: DummyData.formatPrice(DummyData.cartVat)),
          _SummaryRow(label: 'Delivery', value: DummyData.formatPrice(DummyData.deliveryFee)),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(child: Text('Total', style: textTheme.titleLarge)),
              Text(
                DummyData.formatPrice(DummyData.cartTotal),
                style: textTheme.titleLarge?.copyWith(color: AppTheme.primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Checkout is coming in Sprint 4')),
              ),
              child: const Text('Checkout'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted))),
          Text(value, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}
