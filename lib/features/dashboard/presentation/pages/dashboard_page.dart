import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/chess_mind_colors.dart';
import '../../application/dashboard_provider.dart';
import '../../domain/models/user_stats.dart';
import '../widgets/elo_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/task_list.dart';
import '../widgets/recent_games.dart';
import '../widgets/weakness_radar.dart';
import '../widgets/ai_coach_card.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final notifier = ref.read(dashboardProvider.notifier);

    final isDesktop = MediaQuery.of(context).size.width >= 1200;
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => notifier.refresh(),
        color: ChessMindColors.accentGold,
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              floating: true,
              backgroundColor: Colors.transparent,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back!',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ChessMindColors.textSecondary,
                    ),
                  ),
                  Text(
                    'Ready to improve your chess?',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                ),
              ],
            ),

            // Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: dashboardState.isLoading
                    ? const _DashboardShimmer()
                    : dashboardState.error != null
                        ? _ErrorState(message: dashboardState.error!)
                        : _DashboardContent(
                            userStats: dashboardState.userStats,
                            recentGames: dashboardState.recentGames,
                            recommendedLesson: dashboardState.recommendedLesson,
                            onCompleteTask: notifier.completeTask,
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  final UserStats? userStats;
  final List<RecentGame> recentGames;
  final RecommendedLesson? recommendedLesson;
  final Function(String taskId) onCompleteTask;

  const _DashboardContent({
    this.userStats,
    this.recentGames = const [],
    this.recommendedLesson,
    required this.onCompleteTask,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1200;

    if (userStats == null) {
      return const Center(child: Text('No data available'));
    }

    if (isDesktop) {
      return _buildDesktopLayout();
    } else {
      return _buildMobileLayout();
    }
  }

  Widget _buildDesktopLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Row - Elo Card and Stats
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: EloCard(
                currentElo: userStats!.currentElo,
                targetElo: userStats!.targetElo,
                history: userStats!.eloHistory,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 3,
              child: _buildStatsGrid(),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Second Row - Tasks and Weakness
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              flex: 2,
              child: TaskList(),
            ),
            const SizedBox(width: 16),
            const Expanded(
              flex: 2,
              child: WeaknessRadarWidget(),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Third Row - Recent Games and AI Coach
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: RecentGamesWidget(games: recentGames),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AiCoachCard(lesson: recommendedLesson),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EloCard(
          currentElo: userStats!.currentElo,
          targetElo: userStats!.targetElo,
          history: userStats!.eloHistory,
        ),
        const SizedBox(height: 16),
        _buildStatsGrid(),
        const SizedBox(height: 16),
        const TaskList(),
        const SizedBox(height: 16),
        const WeaknessRadarWidget(),
        const SizedBox(height: 16),
        RecentGamesWidget(games: recentGames),
        const SizedBox(height: 16),
        AiCoachCard(lesson: recommendedLesson),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        StatsCard(
          title: 'Tactical Rating',
          value: userStats!.tacticalRating.toStringAsFixed(0),
          icon: Icons.psychology,
          color: ChessMindColors.info,
        ),
        StatsCard(
          title: 'Endgame Rating',
          value: userStats!.endgameRating.toStringAsFixed(0),
          icon: Icons.chess_pawn,
          color: ChessMindColors.success,
        ),
        StatsCard(
          title: 'Visualization',
          value: userStats!.visualizationRating.toStringAsFixed(0),
          icon: Icons.visibility,
          color: ChessMindColors.warning,
        ),
        StatsCard(
          title: 'Streak',
          value: '${userStats!.trainingStreak} days',
          icon: Icons.local_fire_department,
          color: ChessMindColors.error,
        ),
      ],
    );
  }
}

class _DashboardShimmer extends StatelessWidget {
  const _DashboardShimmer();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: ChessMindColors.surfaceElevated,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: List.generate(
            4,
            (index) => Container(
              decoration: BoxDecoration(
                color: ChessMindColors.surfaceElevated,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;

  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: ChessMindColors.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Failed to load data',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: ChessMindColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
