import 'package:go_router/go_router.dart';
import 'package:flutter_knowledge_base/views/widgets_demo_page.dart';
import 'package:flutter_knowledge_base/views/dart_basics_page.dart';
import 'package:flutter_knowledge_base/views/mvvm_riverpod_page.dart';
import 'package:flutter_knowledge_base/views/mvvm_setstate_page.dart';
import 'package:flutter_knowledge_base/widgets/navigation_shell.dart';

/// GoRouter configuration with bottom navigation
final appRouter = GoRouter(
  initialLocation: '/widgets',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return NavigationShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/widgets',
          name: 'widgets',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: WidgetsDemoPage(),
          ),
        ),
        GoRoute(
          path: '/dart-basics',
          name: 'dart-basics',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: DartBasicsPage(),
          ),
        ),
        GoRoute(
          path: '/mvvm-riverpod',
          name: 'mvvm-riverpod',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: MvvmRiverpodPage(),
          ),
        ),
        GoRoute(
          path: '/mvvm-setstate',
          name: 'mvvm-setstate',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: MvvmSetStatePage(),
          ),
        ),
      ],
    ),
  ],
);
