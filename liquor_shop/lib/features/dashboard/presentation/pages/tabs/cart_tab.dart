import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../theme/theme.dart';
import '../../../data/dummy_data.dart';
import '../../providers/cart_provider.dart';
import '../../providers/dashboard_tab_provider.dart';
import '../../widgets/product_card.dart';

class CartTab extends ConsumerWidget {
  const CartTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final items = ref.watch(cartProvider);

    if (items.isEmpty) return const _EmptyCart();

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
              '${items.itemCount} ${items.itemCount == 1 ? 'item' : 'items'}',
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
          _CartSummary(items: items),
        ],
      ),
    );
  }
}

class _EmptyCart extends ConsumerWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shopping_bag_outlined, size: 72, color: AppTheme.textMuted),
              const SizedBox(height: 16),
              Text('Your cart is empty', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Add some bottles to get started.',
                style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => ref.read(dashboardTabProvider.notifier).select(DashboardTab.discover),
                child: const Text('Browse products'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartItemTile extends ConsumerWidget {
  const _CartItemTile({required this.item});

  final DummyCartItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.read(cartProvider.notifier);
    final textTheme = Theme.of(context).textTheme;
    return Dismissible(
      key: ValueKey(item.product.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => cart.remove(item.product.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(color: AppTheme.error, borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: Container(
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
                    DummyData.formatPrice(item.lineTotal),
                    style: textTheme.titleSmall?.copyWith(color: AppTheme.primaryColor),
                  ),
                ],
              ),
            ),
            _QuantityControl(
              quantity: item.quantity,
              onDecrement: () => cart.decrement(item.product.id),
              onIncrement: () => cart.increment(item.product.id),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityControl extends StatelessWidget {
  const _QuantityControl({required this.quantity, required this.onDecrement, required this.onIncrement});

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppTheme.darkFieldFill, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onDecrement,
            visualDensity: VisualDensity.compact,
            tooltip: quantity == 1 ? 'Remove' : 'Decrease',
            icon: Icon(quantity == 1 ? Icons.delete_outline : Icons.remove, size: 18, color: AppTheme.textMuted),
          ),
          Text('$quantity', style: Theme.of(context).textTheme.titleSmall),
          IconButton(
            onPressed: onIncrement,
            visualDensity: VisualDensity.compact,
            tooltip: 'Increase',
            icon: const Icon(Icons.add, size: 18, color: AppTheme.primaryColor),
          ),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.items});

  final List<DummyCartItem> items;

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
          _SummaryRow(label: 'Subtotal', value: DummyData.formatPrice(items.subtotal)),
          _SummaryRow(label: 'VAT (13%)', value: DummyData.formatPrice(items.vat)),
          _SummaryRow(label: 'Delivery', value: DummyData.formatPrice(items.delivery)),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(child: Text('Total', style: textTheme.titleLarge)),
              Text(
                DummyData.formatPrice(items.total),
                style: textTheme.titleLarge?.copyWith(color: AppTheme.primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Checkout is coming in Sprint 4'))),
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
          Expanded(
            child: Text(label, style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
          ),
          Text(value, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}
