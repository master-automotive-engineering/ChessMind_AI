import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_stats.freezed.dart';
part 'user_stats.g.dart';

@freezed
class UserStats with _$UserStats {
  const factory UserStats({
    required int currentElo,
    required int targetElo,
    required int trainingStreak,
    required double tacticalRating,
    required double endgameRating,
    required double visualizationRating,
    required double psychologyScore,
    required DateTime lastActive,
    required List<EloHistoryPoint> eloHistory,
    required List<DailyTask> dailyTasks,
    required OpeningProgress openingProgress,
    required WeaknessArea weaknessRadar,
  }) = _UserStats;

  factory UserStats.fromJson(Map<String, dynamic> json) => _$UserStatsFromJson(json);
}

@freezed
class EloHistoryPoint with _$EloHistoryPoint {
  const factory EloHistoryPoint({
    required DateTime date,
    required int elo,
  }) = _EloHistoryPoint;

  factory EloHistoryPoint.fromJson(Map<String, dynamic> json) => 
      _$EloHistoryPointFromJson(json);
}

@freezed
class DailyTask with _$DailyTask {
  const factory DailyTask({
    required String id,
    required String title,
    required String description,
    required TaskType type,
    required bool isCompleted,
    required int xpReward,
    required DateTime? dueDate,
  }) = _DailyTask;

  factory DailyTask.fromJson(Map<String, dynamic> json) => _$DailyTaskFromJson(json);
}

enum TaskType {
  tactics,
  opening,
  endgame,
  gameAnalysis,
  blindfold,
  lesson,
}

@freezed
class OpeningProgress with _$OpeningProgress {
  const factory OpeningProgress({
    required String primaryOpening,
    required double mastery,
    required int movesLearned,
    required int totalMoves,
    required List<String> recentOpenings,
  }) = _OpeningProgress;

  factory OpeningProgress.fromJson(Map<String, dynamic> json) => 
      _$OpeningProgressFromJson(json);
}

@freezed
class WeaknessArea with _$WeaknessArea {
  const factory WeaknessArea({
    required double tactics,
    required double strategy,
    required double endgame,
    required double opening,
    required double calculation,
    required double timeManagement,
  }) = _WeaknessArea;

  factory WeaknessArea.fromJson(Map<String, dynamic> json) => 
      _$WeaknessAreaFromJson(json);
}

@freezed
class RecentGame with _$RecentGame {
  const factory RecentGame({
    required String id,
    required String opponent,
    required int opponentElo,
    required bool isWhite,
    required GameResult result,
    required String opening,
    required DateTime playedAt,
    required int accuracy,
    required List<String> mistakes,
  }) = _RecentGame;

  factory RecentGame.fromJson(Map<String, dynamic> json) => _$RecentGameFromJson(json);
}

enum GameResult {
  win,
  loss,
  draw,
}
