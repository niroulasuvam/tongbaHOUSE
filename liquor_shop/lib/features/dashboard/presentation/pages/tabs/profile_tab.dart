import 'package:flutter/material.dart';
import 'tab_placeholder.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabPlaceholder(
      title: 'Profile',
      icon: Icons.person_outline,
      message: 'Your account details will appear here.',
    );
  }
}
