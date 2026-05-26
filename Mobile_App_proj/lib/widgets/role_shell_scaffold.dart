import 'package:flutter/material.dart';

import '../config/app_decorations.dart';

class RoleShellScaffold extends StatelessWidget {
  final int index;
  final ValueChanged<int> onIndexChanged;
  final List<Widget> pages;
  final List<NavigationDestination> destinations;
  final Widget? floatingActionButton;

  const RoleShellScaffold({
    super.key,
    required this.index,
    required this.onIndexChanged,
    required this.pages,
    required this.destinations,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    // Disable hero animations between tabs (avoids crash when switching bottom nav).
    final wrappedPages = pages
        .map((p) => HeroMode(enabled: false, child: p))
        .toList();

    return Scaffold(
      body: IndexedStack(index: index, children: wrappedPages),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: AppDecorations.softShadow,
        ),
        child: SafeArea(
          top: false,
          child: NavigationBar(
            selectedIndex: index,
            onDestinationSelected: onIndexChanged,
            destinations: destinations,
          ),
        ),
      ),
    );
  }
}
