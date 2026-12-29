import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Indexes of the dashboard's bottom navigation tabs.
abstract final class DashboardTab {
  static const int home = 0;
  static const int discover = 1;
  static const int cart = 2;
  static const int profile = 3;
}

/// The selected dashboard tab, so any screen can switch tabs
/// (e.g. "See all" on Home opens Discover).
class DashboardTabNotifier extends Notifier<int> {
  @override
  int build() => DashboardTab.home;

  void select(int index) => state = index;
}

final dashboardTabProvider = NotifierProvider<DashboardTabNotifier, int>(DashboardTabNotifier.new);
