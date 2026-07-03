import '../models/user_stats.dart';

/// Repository interface for user statistics
/// Implementation will be mocked for frontend-only development
abstract class StatsRepository {
  /// Get current user statistics
  Future<UserStats> getUserStats();
  
  /// Update a daily task completion status
  Future<void> updateTaskCompletion(String taskId, bool isCompleted);
  
  /// Get recent games
  Future<List<RecentGame>> getRecentGames({int limit = 10});
  
  /// Get elo history for chart
  Future<List<EloHistoryPoint>> getEloHistory({DateTime? startDate, DateTime? endDate});
  
  /// Get weakness radar data
  Future<WeaknessArea> getWeaknessAnalysis();
  
  /// Get recommended lesson based on weaknesses
  Future<RecommendedLesson> getRecommendedLesson();
}

class RecommendedLesson {
  final String id;
  final String title;
  final String description;
  final String category;
  final int duration; // minutes
  final String difficulty;
  final String thumbnailUrl;
  
  const RecommendedLesson({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.duration,
    required this.difficulty,
    required this.thumbnailUrl,
  });
}
