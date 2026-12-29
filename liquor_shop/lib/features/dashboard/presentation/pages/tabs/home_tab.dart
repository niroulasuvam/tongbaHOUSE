import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquor_shop/features/auth/presentation/view_model/auth_viewmodel.dart';
import '../../../../../theme/theme.dart';
import '../../../data/dummy_data.dart';
import '../../providers/dashboard_tab_provider.dart';
import '../../widgets/product_card.dart';
import '../notifications_view.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String? _selectedCategory;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    FocusScope.of(context).unfocus();
    setState(() => _query = '');
  }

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

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authViewModelProvider).user;
    final firstName = (user?.displayName ?? '').split(' ').first;
    final textTheme = Theme.of(context).textTheme;
    final searching = _query.trim().isNotEmpty;
    final gridProducts = searching
        ? DummyData.search(_query)
        : _selectedCategory == null
        ? DummyData.newArrivals
        : DummyData.byCategory(_selectedCategory);
    final gridTitle = searching ? 'Results for "${_query.trim()}"' : _selectedCategory ?? 'New Arrivals';

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Greeting and search
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome back', style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
                            const SizedBox(height: 2),
                            Text(firstName.isEmpty ? 'Hello!' : 'Hello, $firstName', style: textTheme.headlineSmall),
                          ],
                        ),
                      ),
                      const _NotificationBell(),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search premium spirits...',
                      prefixIcon: const Icon(Icons.search, color: AppTheme.textMuted),
                      suffixIcon: searching
                          ? IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close, color: AppTheme.textMuted),
                              onPressed: _clearSearch,
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (!searching) ...[
            // Featured promo banner
            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverToBoxAdapter(child: _PromoBanner(promo: DummyData.featuredPromo)),
            ),

            // Categories
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                child: Text('Categories', style: textTheme.titleLarge),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    for (final category in DummyData.categories)
                      CategoryChip(
                        label: category.name,
                        icon: category.icon,
                        selected: _selectedCategory == category.name,
                        onTap: () => setState(() {
                          _selectedCategory = _selectedCategory == category.name ? null : category.name;
                        }),
                      ),
                  ],
                ),
              ),
            ),

            // Popular (horizontal list)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Popular',
                  action: 'See all',
                  onActionTap: () => ref.read(dashboardTabProvider.notifier).select(DashboardTab.discover),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 250,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: DummyData.popular.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => ProductCard(product: DummyData.popular[index], width: 170),
                ),
              ),
            ),
          ],

          // New arrivals (grid), or the selected category
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
            sliver: SliverToBoxAdapter(child: SectionHeader(title: gridTitle)),
          ),
          if (gridProducts.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    const Icon(Icons.search_off, size: 56, color: AppTheme.textMuted),
                    const SizedBox(height: 12),
                    Text('No products found', style: textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      'Try a different name or category.',
                      style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemCount: gridProducts.length,
              itemBuilder: (context, index) => ProductCard(product: gridProducts[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.darkFieldFill,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsView())),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Badge(
              isLabelVisible: DummyData.unreadNotifications > 0,
              label: Text('${DummyData.unreadNotifications}'),
              backgroundColor: AppTheme.primaryColor,
              textColor: AppTheme.onPrimary,
              child: const Icon(Icons.notifications_outlined, color: AppTheme.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner({required this.promo});

  final DummyPromo promo;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppTheme.darkSurface, Color(0xFF2A3F66)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.4)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 8, 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  promo.title.toUpperCase(),
                  style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor, letterSpacing: 1.2),
                ),
                const SizedBox(height: 6),
                Text(promo.subtitle, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.primaryColor),
                  ),
                  child: Text(
                    'Code: ${promo.code}',
                    style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor),
                  ),
                ),
              ],
            ),
          ),
          const ProductImage(path: kDummyBottleImage, height: 120),
        ],
      ),
    );
  }
}
