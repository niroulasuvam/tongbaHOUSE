import 'package:flutter/material.dart';
import '../../../../theme/theme.dart';
import '../../data/dummy_data.dart';
import '../widgets/product_card.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key, required this.product});

  final DummyProduct product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(product.category)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          Container(
            height: 280,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.darkBorder),
            ),
            padding: const EdgeInsets.all(24),
            child: ProductImage(path: product.image),
          ),
          const SizedBox(height: 20),
          Text(product.name, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, size: 20, color: AppTheme.primaryColor),
              const SizedBox(width: 4),
              Text(product.rating.toStringAsFixed(1), style: textTheme.titleSmall),
              const Spacer(),
              Text(
                product.inStock ? 'In stock' : 'Sold out',
                style: textTheme.labelLarge?.copyWith(color: product.inStock ? AppTheme.success : AppTheme.error),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            DummyData.formatPrice(product.price),
            style: textTheme.headlineMedium?.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _InfoTile(label: 'Volume', value: product.volume),
              const SizedBox(width: 12),
              _InfoTile(label: 'ABV', value: '${product.abv.toStringAsFixed(0)}%'),
              const SizedBox(width: 12),
              _InfoTile(label: 'Category', value: product.category),
            ],
          ),
          const SizedBox(height: 24),
          Text('About', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(product.description, style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted, height: 1.5)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: FilledButton.icon(
          onPressed: product.inStock
              ? () => ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text('${product.name} added to cart')))
              : null,
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: AppTheme.onPrimary,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          icon: const Icon(Icons.add_shopping_cart),
          label: Text(product.inStock ? 'Add to cart' : 'Sold out'),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppTheme.darkSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.darkBorder),
        ),
        child: Column(
          children: [
            Text(label, style: textTheme.labelSmall?.copyWith(color: AppTheme.textMuted)),
            const SizedBox(height: 4),
            Text(value, style: textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
