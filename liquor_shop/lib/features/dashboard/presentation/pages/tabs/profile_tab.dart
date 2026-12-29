import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquor_shop/features/auth/presentation/view_model/auth_viewmodel.dart';
import '../../../../../theme/theme.dart';
import '../../../data/dummy_data.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  static const List<(IconData, String)> _menu = [
    (Icons.receipt_long_outlined, 'My Orders'),
    (Icons.favorite_border, 'Wishlist'),
    (Icons.location_on_outlined, 'Addresses'),
    (Icons.settings_outlined, 'Settings'),
    (Icons.help_outline, 'Help & Support'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    // Show the signed-in user's details where available, else the dummy user.
    final authUser = ref.watch(authViewModelProvider).user;
    final name = (authUser?.displayName.isNotEmpty ?? false) ? authUser!.displayName : DummyData.user.fullName;
    final email = authUser?.email ?? DummyData.user.email;
    final initials = name.trim().split(RegExp(r'\s+')).take(2).map((p) => p[0].toUpperCase()).join();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
        children: [
          Text('Profile', style: textTheme.headlineMedium),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.darkSurface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.darkBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppTheme.primaryColor,
                  child: Text(initials, style: textTheme.titleLarge?.copyWith(color: AppTheme.onPrimary)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(email, style: textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Text(
                        'Member since ${DummyData.user.memberSince}',
                        style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.darkSurface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.darkBorder),
            ),
            child: Column(
              children: [
                for (final (icon, label) in _menu)
                  ListTile(
                    leading: Icon(icon, color: AppTheme.primaryColor),
                    title: Text(label, style: textTheme.bodyLarge),
                    trailing: const Icon(Icons.chevron_right, color: AppTheme.textMuted),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$label is coming in a later sprint')),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Logout is coming in Sprint 3')),
            ),
            icon: const Icon(Icons.logout, color: AppTheme.error),
            label: const Text('Logout', style: TextStyle(color: AppTheme.error)),
          ),
        ],
      ),
    );
  }
}
