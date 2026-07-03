import 'package:equatable/equatable.dart';

class TrainingPlan extends Equatable {
  final String id;
  final String playerId;
  final String name;
  final String description;
  final TrainingGoal goal;
  final int targetElo;
  final DateTime startDate;
  final DateTime endDate;
  final List<TrainingModule> modules;
  final TrainingStatus status;
  final double progress;
  final int estimatedHours;
  final int completedHours;
  
  const TrainingPlan({
    required this.id,
    required this.playerId,
    required this.name,
    required this.description,
    required this.goal,
    required this.targetElo,
    required this.startDate,
    required this.endDate,
    required this.modules,
    this.status = TrainingStatus.active,
    this.progress = 0.0,
    this.estimatedHours = 0,
    this.completedHours = 0,
  });
  
  @override
  List<Object?> get props => [
    id,
    playerId,
    name,
    description,
    goal,
    targetElo,
    startDate,
    endDate,
    modules,
    status,
    progress,
    estimatedHours,
    completedHours,
  ];
}

enum TrainingGoal {
  ratingIncrease,
  openingMastery,
  tacticalVision,
  endgameImprovement,
  positionalUnderstanding,
  calculationDepth,
  tournamentPreparation,
  blunderReduction,
}

enum TrainingStatus { notStarted, active, paused, completed }

class TrainingModule extends Equatable {
  final String id;
  final String title;
  final String description;
  final ModuleType type;
  final int difficulty;
  final int estimatedMinutes;
  final List<TrainingLesson> lessons;
  final ModuleStatus status;
  final WeaknessType targetedWeakness;
  
  const TrainingModule({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.lessons,
    this.status = ModuleStatus.locked,
    required this.targetedWeakness,
  });
  
  @override
  List<Object?> get props => [
    id,
    title,
    description,
    type,
    difficulty,
    estimatedMinutes,
    lessons,
    status,
    targetedWeakness,
  ];
}

enum ModuleType {
  tactics,
  openings,
  endgames,
  positional,
  visualization,
  calculation,
  psychological,
  review,
}

enum ModuleStatus { locked, available, inProgress, completed }

class TrainingLesson extends Equatable {
  final String id;
  final String title;
  final LessonType type;
  final String content;
  final List<String> objectives;
  final int estimatedMinutes;
  final LessonStatus status;
  final dynamic metadata; // Puzzle IDs, game IDs, etc.
  
  const TrainingLesson({
    required this.id,
    required this.title,
    required this.type,
    required this.content,
    required this.objectives,
    required this.estimatedMinutes,
    this.status = LessonStatus.notStarted,
    this.metadata,
  });
  
  @override
  List<Object?> get props => [
    id,
    title,
    type,
    content,
    objectives,
    estimatedMinutes,
    status,
    metadata,
  ];
}

enum LessonType {
  video,
  interactive,
  puzzle,
  gameReview,
  reading,
  practice,
  assessment,
}

enum LessonStatus { notStarted, inProgress, completed, failed }

// Import from other models - in real app would be separate imports
enum WeaknessType {
  tacticalVision,
  positionalUnderstanding,
  endgameKnowledge,
  openingRepertoire,
  calculationDepth,
  visualization,
  timeManagement,
  blunderTendencies,
  psychologicalFactors,
}
