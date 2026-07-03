import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Feature routes
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/analysis/presentation/pages/analysis_page.dart';
import '../../features/coach/presentation/pages/coach_page.dart';
import '../../features/opening/presentation/pages/opening_page.dart';
import '../../features/tactics/presentation/pages/tactics_page.dart';
import '../../features/endgame/presentation/pages/endgame_page.dart';
import '../../features/blindfold/presentation/pages/blindfold_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/games/presentation/pages/games_page.dart';
import '../../features/training/presentation/pages/training_page.dart';

/// Root navigator key
final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Shell navigator keys for each branch
final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _trainNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _analyzeNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/dashboard',
    debugLogDiagnostics: (String name, dynamic value) => false,
    routes: [
      // Shell route for main navigation
      ShellRoute(
        navigatorKey: _homeNavigatorKey,
        builder: (context, state, child) {
          return MainShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DashboardPage(),
            ),
          ),
          GoRoute(
            path: '/coach',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CoachPage(),
            ),
          ),
          GoRoute(
            path: '/games',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: GamesPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfilePage(),
            ),
          ),
        ],
      ),
      
      // Training section
      GoRoute(
        path: '/train',
        redirect: (context, state) => '${state.uri}/tactics',
        routes: [
          GoRoute(
            path: 'tactics',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TacticsPage(),
            ),
          ),
          GoRoute(
            path: 'opening',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: OpeningPage(),
            ),
          ),
          GoRoute(
            path: 'endgame',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: EndgamePage(),
            ),
          ),
          GoRoute(
            path: 'blindfold',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: BlindfoldPage(),
            ),
          ),
          GoRoute(
            path: 'training',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TrainingPage(),
            ),
          ),
        ],
      ),
      
      // Analysis section
      GoRoute(
        path: '/analyze',
        redirect: (context, state) => '${state.uri}/game',
        routes: [
          GoRoute(
            path: 'game',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AnalysisPage(),
            ),
          ),
        ],
      ),
      
      // Settings
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => const NoTransitionPage(
          child: SettingsPage(),
        ),
      ),
    ],
  );

  static void navigateToDashboard(BuildContext context) {
    context.go('/dashboard');
  }

  static void navigateToCoach(BuildContext context) {
    context.go('/coach');
  }

  static void navigateToAnalysis(BuildContext context, {String? gameId}) {
    if (gameId != null) {
      context.push('/analyze/game?id=$gameId');
    } else {
      context.push('/analyze/game');
    }
  }

  static void navigateToTactics(BuildContext context) {
    context.push('/train/tactics');
  }

  static void navigateToOpenings(BuildContext context) {
    context.push('/train/opening');
  }

  static void navigateToEndgame(BuildContext context) {
    context.push('/train/endgame');
  }

  static void navigateToBlindfold(BuildContext context) {
    context.push('/train/blindfold');
  }

  static void navigateToProfile(BuildContext context) {
    context.go('/profile');
  }

  static void navigateToSettings(BuildContext context) {
    context.push('/settings');
  }

  static void navigateToGames(BuildContext context) {
    context.go('/games');
  }
}

/// Main shell wrapper with adaptive navigation
class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    
    // Update selected index based on current location
    if (location.startsWith('/dashboard')) {
      _selectedIndex = 0;
    } else if (location.startsWith('/coach')) {
      _selectedIndex = 1;
    } else if (location.startsWith('/games') || location.startsWith('/train')) {
      _selectedIndex = 2;
    } else if (location.startsWith('/profile')) {
      _selectedIndex = 3;
    }

    final isDesktop = MediaQuery.of(context).size.width >= 1200;
    final isTablet = MediaQuery.of(context).size.width >= 600;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              extended: true,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) => _onItemTapped(index, context),
              leading: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'ChessMind AI',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.psychology_outlined),
                  selectedIcon: Icon(Icons.psychology),
                  label: Text('AI Coach'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: Text('Training'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: Text('Profile'),
                ),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
            Expanded(child: widget.child),
          ],
        ),
      );
    } else if (isTablet) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) => _onItemTapped(index, context),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.psychology_outlined),
                  selectedIcon: Icon(Icons.psychology),
                  label: Text('Coach'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: Text('Train'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: Text('Profile'),
                ),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
            Expanded(child: widget.child),
          ],
        ),
      );
    } else {
      return Scaffold(
        body: widget.child,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => _onItemTapped(index, context),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.psychology_outlined),
              selectedIcon: Icon(Icons.psychology),
              label: 'Coach',
            ),
            NavigationDestination(
              icon: Icon(Icons.school_outlined),
              selectedIcon: Icon(Icons.school),
              label: 'Train',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      );
    }
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/coach');
        break;
      case 2:
        context.go('/train/tactics');
        break;
      case 3:
        context.go('/profile');
        break;
    }
  }
}
