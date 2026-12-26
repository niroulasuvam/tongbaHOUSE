import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquor_shop/features/auth/presentation/view_model/auth_viewmodel.dart';
import '../../../../../theme/theme.dart';

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.darkFieldFill,
      ),
      child: const Center(child: Icon(Icons.notifications_outlined, color: AppTheme.textPrimary)),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // The auth state may not have the user loaded yet (e.g. session
    // restored from a stored token without repopulating the provider),
    // so make sure the greeting always has a name to show.
    if (ref.read(authViewModelProvider).user == null) {
      Future.microtask(() => ref.read(authViewModelProvider.notifier).loadCurrentUser());
    }
  }

  // Helper to load the specific PNG safely
  Widget _buildBottleImage({double? height, double? width}) {
    return Image.asset(
      'assets/images/Liquor-Bottle-PNG-Cutout.png',
      fit: BoxFit.contain, // Use contain so the whole bottle is visible
      height: height,
      width: width,
      errorBuilder: (context, error, stackTrace) {
        // Fallback if image is missing from assets
        return Icon(Icons.local_bar, size: height ?? 50, color: AppTheme.textMuted);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authViewModelProvider).user;
    final firstName = (user?.displayName ?? '').split(' ').first;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      firstName.isEmpty ? 'Hello!' : 'Hello, $firstName',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const _NotificationBell(),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.darkFieldFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    style: const TextStyle(color: AppTheme.textPrimary),
                    decoration: const InputDecoration(
                      hintText: 'Search premium spirits...',
                      hintStyle: TextStyle(color: AppTheme.textMuted),
                      prefixIcon: Icon(Icons.search, color: AppTheme.textMuted),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Categories
          SizedBox(
            height: 75,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _categoryItem(context, Icons.wine_bar_outlined, 'Whiskey'),
                _categoryItem(context, Icons.local_bar_outlined, 'Vodka'),
                _categoryItem(context, Icons.local_drink_outlined, 'Rum'),
                _categoryItem(context, Icons.hotel_outlined, 'Wine'),
                _categoryItem(context, Icons.emoji_food_beverage_outlined, 'Brandy'),
                _categoryItem(context, Icons.shopping_bag_outlined, 'Other'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Featured Selection (Dark Card)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Featured Selection',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppTheme.darkSurface,
                    border: Border.all(color: AppTheme.darkBorder),
                  ),
                  child: _buildFeaturedContent(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Curated Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Curated for your palate',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Explore spirits curated based on your taste preferences',
                  style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.darkSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.darkBorder),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Small square container for the curated image
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppTheme.primaryColor.withValues(alpha: 0.15),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: _buildBottleImage(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Premium Whiskey Selection',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Handpicked for connoisseurs',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
        ),
      ),
    );
  }

  Widget _categoryItem(BuildContext context, IconData icon, String label) {
    return Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.darkFieldFill,
              ),
              child: Icon(icon, color: AppTheme.primaryColor, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
    );
  }

  Widget _buildFeaturedContent() {
    return Stack(
      children: [
        Center(child: _buildBottleImage(height: 140, width: 100)),
        const Positioned(
          bottom: 12,
          left: 12,
          right: 12,
          child: Text(
            'Premium spirits, coming soon',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
