import 'package:flutter/material.dart';
import 'tab_placeholder.dart';

class DiscoverTab extends StatelessWidget {
  const DiscoverTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabPlaceholder(
      title: 'Discover',
      icon: Icons.explore_outlined,
      message: 'Browse spirits by category and brand.',
    );
  }
}
