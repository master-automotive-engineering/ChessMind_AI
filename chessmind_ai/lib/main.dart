import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../screens/dashboard_screen.dart';
import '../screens/puzzle_trainer_screen.dart';

void main() {
  runApp(const ChessMindApp());
}

class ChessMindApp extends StatelessWidget {
  const ChessMindApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ChessMind AI',
      debugShowCheckedModeBanner: false,
      theme: ChessMindTheme.darkTheme,
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/train',
      builder: (context, state) => const PuzzleTrainerScreen(),
    ),
    GoRoute(
      path: '/analyze',
      builder: (context, state) => const AnalysisScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/game/:id',
      builder: (context, state) {
        final gameId = state.pathParameters['id'];
        return GameReviewScreen(gameId: gameId);
      },
    ),
  ],
);

// Placeholder screens for routes not yet implemented
class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game Analysis')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.analytics, size: 64),
            const SizedBox(height: 16),
            Text(
              'Game Analysis',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Import and analyze your games with AI',
              style: TextStyle(color: ChessMindTheme.darkTextSecondary),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file),
              label: const Text('Import PGN'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: ChessMindTheme.primaryColor,
              radius: 50,
              child: const Text(
                'AC',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Alex Chen',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              'Rating: 1450',
              style: TextStyle(color: ChessMindTheme.darkTextSecondary),
            ),
            const SizedBox(height: 32),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Account Settings'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.training),
                title: const Text('Training Preferences'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.palette),
                title: const Text('Appearance'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
            Card(
              color: ChessMindTheme.errorColor.withOpacity(0.2),
              child: ListTile(
                leading: const Icon(Icons.logout, color: ChessMindTheme.errorColor),
                title: const Text('Log Out', style: TextStyle(color: ChessMindTheme.errorColor)),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GameReviewScreen extends StatelessWidget {
  final String? gameId;
  
  const GameReviewScreen({super.key, this.gameId});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Game Review #$gameId'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.download), onPressed: () {}),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: ChessMindTheme.darkSurface,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    margin: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Center(
                      child: Text(
                        'Chess Board\n(Game $gameId)',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: ChessMindTheme.darkCard,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'Game Analysis',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _buildAnalysisCard('Opening', 'Sicilian Defense', 0.15),
                  _buildAnalysisCard('Middlegame', 'Tactical Opportunities', -0.32),
                  _buildAnalysisCard('Endgame', 'King Activity', 0.08),
                  const SizedBox(height: 16),
                  Text(
                    'Key Moments',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildMomentCard(
                    'Move 12',
                    'Missed tactical opportunity',
                    ChessMindTheme.errorColor,
                  ),
                  _buildMomentCard(
                    'Move 23',
                    'Excellent positional sacrifice',
                    ChessMindTheme.successColor,
                  ),
                  _buildMomentCard(
                    'Move 31',
                    'Critical blunder - lost winning advantage',
                    ChessMindTheme.criticalWeakness,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAnalysisCard(String phase, String insight, double eval) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    phase,
                    style: TextStyle(
                      fontSize: 12,
                      color: ChessMindTheme.darkTextSecondary,
                    ),
                  ),
                  Text(
                    insight,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: eval > 0 
                    ? ChessMindTheme.successColor.withOpacity(0.2)
                    : ChessMindTheme.errorColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                eval > 0 ? '+${eval.toStringAsFixed(2)}' : eval.toStringAsFixed(2),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: eval > 0 
                      ? ChessMindTheme.successColor 
                      : ChessMindTheme.errorColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildMomentCard(String move, String description, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: color.withOpacity(0.1),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              '12',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        title: Text(move, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(description),
      ),
    );
  }
}
