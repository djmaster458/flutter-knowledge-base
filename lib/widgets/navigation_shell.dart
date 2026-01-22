import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Shell widget with bottom navigation bar
class NavigationShell extends StatelessWidget {
  final Widget child;

  const NavigationShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
            label: 'Widgets',
          ),
          NavigationDestination(
            icon: Icon(Icons.code_outlined),
            selectedIcon: Icon(Icons.code),
            label: 'Dart Basics',
          ),
          NavigationDestination(
            icon: Icon(Icons.architecture_outlined),
            selectedIcon: Icon(Icons.architecture),
            label: 'MVVM+Riverpod',
          ),
          NavigationDestination(
            icon: Icon(Icons.refresh_outlined),
            selectedIcon: Icon(Icons.refresh),
            label: 'MVVM+State',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/widgets')) return 0;
    if (location.startsWith('/dart-basics')) return 1;
    if (location.startsWith('/mvvm-riverpod')) return 2;
    if (location.startsWith('/mvvm-setstate')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/widgets');
        break;
      case 1:
        context.go('/dart-basics');
        break;
      case 2:
        context.go('/mvvm-riverpod');
        break;
      case 3:
        context.go('/mvvm-setstate');
        break;
    }
  }
}
