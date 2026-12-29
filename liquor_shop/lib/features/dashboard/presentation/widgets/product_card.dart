import 'package:material_ui/material_ui.dart';
import '../../../../theme/theme.dart';
import '../../data/dummy_data.dart';
import '../pages/product_detail_view.dart';

/// Bottle image with a fallback icon in case the asset is missing.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.path, this.height});

  final String path;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: BoxFit.contain,
      height: height,
      errorBuilder: (context, error, stackTrace) =>
          Icon(Icons.local_bar, size: height ?? 48, color: AppTheme.textMuted),
    );
  }
}

/// Card showing one product: image, name, volume, rating and price.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.width});

  final DummyProduct product;

  /// Fixed width for horizontal lists; null lets a grid size the card.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: AppTheme.darkSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailView(product: product))),
        child: Container(
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.darkBorder),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: ProductImage(path: product.image),
                    ),
                    if (!product.inStock)
                      const Positioned(
                        top: 6,
                        left: 6,
                        child: _Badge(label: 'Sold out', color: AppTheme.error),
                      )
                    else if (product.isNew)
                      const Positioned(
                        top: 6,
                        left: 6,
                        child: _Badge(label: 'New', color: AppTheme.primaryColor),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(product.name, style: textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('${product.volume} · ${product.abv.toStringAsFixed(0)}% ABV', style: textTheme.bodySmall),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      DummyData.formatPrice(product.price),
                      style: textTheme.titleSmall?.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.w700),
                    ),
                  ),
                  const Icon(Icons.star_rounded, size: 16, color: AppTheme.primaryColor),
                  const SizedBox(width: 2),
                  Text(product.rating.toStringAsFixed(1), style: textTheme.labelMedium),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.onPrimary),
      ),
    );
  }
}

/// Pill-shaped category filter.
class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppTheme.primaryColor : AppTheme.darkFieldFill,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: selected ? AppTheme.onPrimary : AppTheme.primaryColor),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppTheme.onPrimary : AppTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Section title with an optional trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.action, this.onActionTap});

  final String title;
  final String? action;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(child: Text(title, style: textTheme.titleLarge)),
        if (action != null)
          TextButton(
            onPressed: onActionTap,
            child: Text(action!, style: textTheme.labelLarge?.copyWith(color: AppTheme.primaryColor)),
          ),
      ],
    );
  }
}
