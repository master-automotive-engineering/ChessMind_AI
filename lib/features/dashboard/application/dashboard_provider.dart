import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/user_stats.dart';
import '../domain/repositories/stats_repository.dart';
import '../infrastructure/stats_repository_impl.dart';

/// Repository provider
final statsRepositoryProvider = Provider<StatsRepository>((ref) {
  return StatsRepositoryImpl();
});

/// State holder for dashboard data
class DashboardState {
  final UserStats? userStats;
  final List<RecentGame> recentGames;
  final RecommendedLesson? recommendedLesson;
  final bool isLoading;
  final String? error;

  const DashboardState({
    this.userStats,
    this.recentGames = const [],
    this.recommendedLesson,
    this.isLoading = false,
    this.error,
  });

  DashboardState copyWith({
    UserStats? userStats,
    List<RecentGame>? recentGames,
    RecommendedLesson? recommendedLesson,
    bool? isLoading,
    String? error,
  }) {
    return DashboardState(
      userStats: userStats ?? this.userStats,
      recentGames: recentGames ?? this.recentGames,
      recommendedLesson: recommendedLesson ?? this.recommendedLesson,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Notifier for dashboard state management
class DashboardNotifier extends StateNotifier<DashboardState> {
  final StatsRepository _repository;

  DashboardNotifier(this._repository) : super(const DashboardState()) {
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final results = await Future.wait([
        _repository.getUserStats(),
        _repository.getRecentGames(limit: 5),
        _repository.getRecommendedLesson(),
      ]);

      state = state.copyWith(
        userStats: results[0] as UserStats,
        recentGames: results[1] as List<RecentGame>,
        recommendedLesson: results[2] as RecommendedLesson,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load dashboard data: $e',
      );
    }
  }

  Future<void> completeTask(String taskId) async {
    try {
      await _repository.updateTaskCompletion(taskId, true);
      
      final updatedTasks = state.userStats?.dailyTasks.map((task) {
        if (task.id == taskId) {
          return task.copyWith(isCompleted: true);
        }
        return task;
      }).toList();

      if (state.userStats != null && updatedTasks != null) {
        state = state.copyWith(
          userStats: state.userStats!.copyWith(dailyTasks: updatedTasks),
        );
      }
    } catch (e) {
      // Handle error silently or show snackbar
    }
  }

  Future<void> refresh() async {
    await loadDashboardData();
  }
}

/// Provider for dashboard state
final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  final repository = ref.watch(statsRepositoryProvider);
  return DashboardNotifier(repository);
});

/// Selectors for specific data
final userStatsSelector = Provider<UserStats?>((ref) {
  return ref.watch(dashboardProvider).userStats;
});

final recentGamesSelector = Provider<List<RecentGame>>((ref) {
  return ref.watch(dashboardProvider).recentGames;
});

final recommendedLessonSelector = Provider<RecommendedLesson?>((ref) {
  return ref.watch(dashboardProvider).recommendedLesson;
});

final isLoadingSelector = Provider<bool>((ref) {
  return ref.watch(dashboardProvider).isLoading;
});

final eloHistorySelector = Provider<List<EloHistoryPoint>>((ref) {
  return ref.watch(dashboardProvider).userStats?.eloHistory ?? [];
});

final weaknessRadarSelector = Provider<WeaknessArea?>((ref) {
  return ref.watch(dashboardProvider).userStats?.weaknessRadar;
});

final dailyTasksSelector = Provider<List<DailyTask>>((ref) {
  return ref.watch(dashboardProvider).userStats?.dailyTasks ?? [];
});
