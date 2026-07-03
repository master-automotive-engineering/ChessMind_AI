import '../domain/models/user_stats.dart';
import '../domain/repositories/stats_repository.dart';

/// Mock implementation of StatsRepository
/// This provides realistic mock data for frontend development
class StatsRepositoryImpl implements StatsRepository {
  @override
  Future<UserStats> getUserStats() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    return UserStats(
      currentElo: 1450,
      targetElo: 1800,
      trainingStreak: 12,
      tacticalRating: 1520,
      endgameRating: 1380,
      visualizationRating: 1420,
      psychologyScore: 78.5,
      lastActive: DateTime.now(),
      eloHistory: _generateEloHistory(),
      dailyTasks: _generateDailyTasks(),
      openingProgress: const OpeningProgress(
        primaryOpening: "Sicilian Defense",
        mastery: 65.0,
        movesLearned: 145,
        totalMoves: 220,
        recentOpenings: ["Sicilian Defense", "Queen's Gambit", "King's Indian"],
      ),
      weaknessRadar: const WeaknessArea(
        tactics: 75.0,
        strategy: 62.0,
        endgame: 58.0,
        opening: 70.0,
        calculation: 65.0,
        timeManagement: 80.0,
      ),
    );
  }

  @override
  Future<void> updateTaskCompletion(String taskId, bool isCompleted) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Mock implementation - no actual persistence
  }

  @override
  Future<List<RecentGame>> getRecentGames({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return [
      RecentGame(
        id: '1',
        opponent: 'Magnus_C',
        opponentElo: 1520,
        isWhite: false,
        result: GameResult.loss,
        opening: 'Sicilian Defense',
        playedAt: DateTime.now().subtract(const Duration(hours: 2)),
        accuracy: 82,
        mistakes: ['Bc4?', 'Nxe5??', 'Qh5?'],
      ),
      RecentGame(
        id: '2',
        opponent: 'Hikaru_Fan',
        opponentElo: 1480,
        isWhite: true,
        result: GameResult.win,
        opening: "Queen's Gambit",
        playedAt: DateTime.now().subtract(const Duration(days: 1)),
        accuracy: 91,
        mistakes: ['Nf3?'],
      ),
      RecentGame(
        id: '3',
        opponent: 'ChessMaster99',
        opponentElo: 1455,
        isWhite: false,
        result: GameResult.draw,
        opening: 'French Defense',
        playedAt: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
        accuracy: 87,
        mistakes: ['c5?', 'Bg4?'],
      ),
    ];
  }

  @override
  Future<List<EloHistoryPoint>> getEloHistory({DateTime? startDate, DateTime? endDate}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _generateEloHistory();
  }

  @override
  Future<WeaknessArea> getWeaknessAnalysis() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const WeaknessArea(
      tactics: 75.0,
      strategy: 62.0,
      endgame: 58.0,
      opening: 70.0,
      calculation: 65.0,
      timeManagement: 80.0,
    );
  }

  @override
  Future<RecommendedLesson> getRecommendedLesson() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return const RecommendedLesson(
      id: 'lesson_001',
      title: 'Endgame Fundamentals: King and Pawn',
      description: 'Master the essential techniques for converting pawn endgames. Learn key concepts like opposition, triangulation, and the rule of square.',
      category: 'endgame',
      duration: 15,
      difficulty: 'intermediate',
      thumbnailUrl: 'assets/images/lessons/endgame_fundamentals.png',
    );
  }

  List<EloHistoryPoint> _generateEloHistory() {
    final now = DateTime.now();
    final history = <EloHistoryPoint>[];
    int baseElo = 1350;
    
    for (int i = 30; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      // Simulate gradual improvement with some variance
      baseElo += (i.isEven ? 5 : -3) + (i % 7 == 0 ? 15 : 0);
      
      history.add(EloHistoryPoint(
        date: date,
        elo: baseElo,
      ));
    }
    
    return history;
  }

  List<DailyTask> _generateDailyTasks() {
    return [
      DailyTask(
        id: 'task_1',
        title: 'Complete 10 Tactics Puzzles',
        description: 'Solve tactical puzzles to improve your pattern recognition',
        type: TaskType.tactics,
        isCompleted: true,
        xpReward: 50,
        dueDate: DateTime.now(),
      ),
      DailyTask(
        id: 'task_2',
        title: 'Study Opening Repertoire',
        description: 'Review your Sicilian Defense variations',
        type: TaskType.opening,
        isCompleted: false,
        xpReward: 75,
        dueDate: DateTime.now(),
      ),
      DailyTask(
        id: 'task_3',
        title: 'Endgame Practice',
        description: 'Practice king and pawn endgames',
        type: TaskType.endgame,
        isCompleted: false,
        xpReward: 60,
        dueDate: DateTime.now(),
      ),
      DailyTask(
        id: 'task_4',
        title: 'Analyze Your Last Game',
        description: 'Review mistakes and learn from them',
        type: TaskType.gameAnalysis,
        isCompleted: false,
        xpReward: 100,
        dueDate: DateTime.now(),
      ),
    ];
  }
}
