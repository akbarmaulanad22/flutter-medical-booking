import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../views/screens/dashboard_screen.dart';
import '../../views/screens/home_screen.dart';
import '../../views/screens/doctor_detail_screen.dart';
import '../../views/screens/doctor_list_screen.dart';
import '../../views/screens/history_screen.dart';
import '../../views/screens/profile_screen.dart';
import '../../data/models/doctor.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return DashboardScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/doctors',
              builder: (context, state) => const DoctorListScreen(),
              routes: [
                GoRoute(
                  path: 'detail',
                  builder: (context, state) {
                    final doctor = state.extra as Doctor;
                    return DoctorDetailScreen(doctor: doctor);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              builder: (context, state) => const HistoryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
