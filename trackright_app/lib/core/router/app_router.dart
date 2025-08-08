import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/entry/landing_screen.dart';
import '../../features/entry/about_screen.dart';
import '../../features/entry/join_screen.dart';
import '../../features/entry/choose_role_screen.dart';

import '../../features/dashboard/dashboard_screen.dart';
import '../../features/reports/report_list_screen.dart';
import '../../features/reports/new_report_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/admin/admin_resolve_screen.dart';
import '../../features/driver/driver_update_screen.dart';
import '../../features/customer/watch_status_screen.dart';

class AppRouter {
  static final _rootKey = GlobalKey<NavigatorState>();

  static final config = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/landing',
    routes: [
      GoRoute(path: '/landing', builder: (_, __) => const LandingScreen()),
      GoRoute(path: '/about', builder: (_, __) => const AboutScreen()),
      GoRoute(path: '/join', builder: (_, __) => const JoinScreen()),
      GoRoute(path: '/role', builder: (_, __) => const ChooseRoleScreen()),

      // Map route that accepts an optional deliveryId via extra
      GoRoute(
        path: '/map',
        builder: (context, state) {
          final extra = state.extra;
          String? initialId;
          if (extra is Map && extra['deliveryId'] is String) {
            initialId = extra['deliveryId'] as String;
          }
          return MapScreen(initialId: initialId);
        },
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navShell) => _NavShell(shell: navShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/dashboard', builder: (_, __) => const DashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/reports', builder: (_, __) => const ReportListScreen()),
            GoRoute(path: '/reports/new', builder: (_, __) => const NewReportScreen()),
          ]),
          StatefulShellBranch(routes: [
            // Map also available from bottom bar if desired
            GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/driver/update', builder: (_, __) => const DriverUpdateScreen()),
            GoRoute(path: '/customer/watch', builder: (_, __) => const CustomerWatchStatusScreen()),
          ]),
        ],
      ),
      GoRoute(path: '/admin/resolve', builder: (_, __) => const AdminResolveScreen()),
    ],
  );
}

class _NavShell extends StatelessWidget {
  const _NavShell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final items = const [
      NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
      NavigationDestination(icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'Reports'),
      NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      NavigationDestination(icon: Icon(Icons.local_shipping_outlined), selectedIcon: Icon(Icons.local_shipping), label: 'Driver'),
    ];

    return Scaffold(
      body: SafeArea(child: shell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: shell.goBranch,
        destinations: items,
        height: 68,
      ),
      drawer: const _TrackRightDrawer(),
    );
  }
}

class _TrackRightDrawer extends StatelessWidget {
  const _TrackRightDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(child: Text('TrackRight')),
          ListTile(
            leading: const Icon(Icons.public),
            title: const Text('About'),
            onTap: () => GoRouter.of(context).go('/about'),
          ),
          ListTile(
            leading: const Icon(Icons.how_to_reg),
            title: const Text('Join the Pilot'),
            onTap: () => GoRouter.of(context).go('/join'),
          ),
          ListTile(
            leading: const Icon(Icons.admin_panel_settings),
            title: const Text('Admin – Resolve'),
            onTap: () => GoRouter.of(context).go('/admin/resolve'),
          ),
          ListTile(
            leading: const Icon(Icons.map),
            title: const Text('Map'),
            onTap: () => GoRouter.of(context).go('/map'),
          ),
        ],
      ),
    );
  }
}
