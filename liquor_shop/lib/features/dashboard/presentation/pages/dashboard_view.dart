import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../theme/theme.dart';
import '../providers/cart_provider.dart';
import '../providers/dashboard_tab_provider.dart';
import 'tabs/cart_tab.dart';
import 'tabs/discover_tab.dart';
import 'tabs/home_tab.dart';
import 'tabs/profile_tab.dart';

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  static const List<Widget> _tabs = [HomeScreen(), DiscoverTab(), CartTab(), ProfileTab()];

  static List<NavigationDestination> _destinations(int cartCount) => [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Discover'),
    NavigationDestination(
      icon: _CartIcon(count: cartCount, icon: Icons.shopping_bag_outlined),
      selectedIcon: _CartIcon(count: cartCount, icon: Icons.shopping_bag),
      label: 'Cart',
    ),
    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(dashboardTabProvider);
    final cartCount = ref.watch(cartProvider.select((items) => items.itemCount));
    return Scaffold(
      // IndexedStack keeps each tab alive, so scroll position and state
      // survive switching between tabs.
      body: IndexedStack(index: selectedIndex, children: _tabs),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: AppTheme.darkSurface,
          indicatorColor: AppTheme.primaryColor.withValues(alpha: 0.18),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected) ? AppTheme.primaryColor : AppTheme.textMuted,
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
              color: states.contains(WidgetState.selected) ? AppTheme.primaryColor : AppTheme.textMuted,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: ref.read(dashboardTabProvider.notifier).select,
          destinations: _destinations(cartCount),
        ),
      ),
    );
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.count, required this.icon});

  final int count;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      backgroundColor: AppTheme.primaryColor,
      textColor: AppTheme.onPrimary,
      child: Icon(icon),
    );
  }
}
