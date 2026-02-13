import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/routine_overview/routine_overview_screen.dart';
import '../features/task_flow/task_flow_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => const NoTransitionPage(
        child: RoutineOverviewScreen(),
      ),
    ),
    GoRoute(
      path: '/task-flow',
      pageBuilder: (context, state) => CustomTransitionPage(
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
        child: const TaskFlowScreen(),
      ),
    ),
  ],
);
