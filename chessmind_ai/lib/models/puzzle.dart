import 'package:equatable/equatable.dart';

class ChessPuzzle extends Equatable {
  final String id;
  final String fen;
  final List<String> solution;
  final int difficulty;
  final PuzzleType type;
  final String description;
  final WeaknessType targetedWeakness;
  final Set<String> tags;
  final String sourceGameId;
  final RatingRange ratingRange;
  final bool isGenerated;
  final GeneratedPuzzleMetadata? generatedMetadata;
  
  const ChessPuzzle({
    required this.id,
    required this.fen,
    required this.solution,
    required this.difficulty,
    required this.type,
    required this.description,
    required this.targetedWeakness,
    required this.tags,
    this.sourceGameId = '',
    required this.ratingRange,
    this.isGenerated = false,
    this.generatedMetadata,
  });
  
  @override
  List<Object?> get props => [
    id,
    fen,
    solution,
    difficulty,
    type,
    description,
    targetedWeakness,
    tags,
    sourceGameId,
    ratingRange,
    isGenerated,
    generatedMetadata,
  ];
}

enum PuzzleType {
  mateIn1,
  mateIn2,
  mateIn3,
  fork,
  pin,
  skewer,
  discoveredAttack,
  deflection,
  decoy,
  clearance,
  interference,
  zugzwang,
  promotion,
  endgame,
  positional,
  combination,
}

class RatingRange {
  final int min;
  final int max;
  
  const RatingRange({required this.min, required this.max});
}

class GeneratedPuzzleMetadata {
  final String playerId;
  final DateTime generatedAt;
  final String basedOnMistake;
  final WeaknessType weaknessAddressed;
  final int attemptNumber;
  
  const GeneratedPuzzleMetadata({
    required this.playerId,
    required this.generatedAt,
    required this.basedOnMistake,
    required this.weaknessAddressed,
    required this.attemptNumber,
  });
}

class PuzzleAttempt extends Equatable {
  final String puzzleId;
  final String playerId;
  final DateTime attemptedAt;
  final List<String> movesAttempted;
  final bool isCorrect;
  final Duration timeSpent;
  final int hintsUsed;
  final double confidence;
  
  const PuzzleAttempt({
    required this.puzzleId,
    required this.playerId,
    required this.attemptedAt,
    required this.movesAttempted,
    required this.isCorrect,
    required this.timeSpent,
    this.hintsUsed = 0,
    this.confidence = 0.5,
  });
  
  @override
  List<Object?> get props => [
    puzzleId,
    playerId,
    attemptedAt,
    movesAttempted,
    isCorrect,
    timeSpent,
    hintsUsed,
    confidence,
  ];
}

class VisualizationExercise extends Equatable {
  final String id;
  final ExerciseType type;
  final String initialFen;
  final String question;
  final List<String> possibleAnswers;
  final String correctAnswer;
  final int difficulty;
  final int timeLimitSeconds;
  final VisualizationSkill targetedSkill;
  
  const VisualizationExercise({
    required this.id,
    required this.type,
    required this.initialFen,
    required this.question,
    required this.possibleAnswers,
    required this.correctAnswer,
    required this.difficulty,
    required this.timeLimitSeconds,
    required this.targetedSkill,
  });
  
  @override
  List<Object?> get props => [
    id,
    type,
    initialFen,
    question,
    possibleAnswers,
    correctAnswer,
    difficulty,
    timeLimitSeconds,
    targetedSkill,
  ];
}

enum ExerciseType {
  blindfoldMove,
  squareColor,
  knightPath,
  piecePlacement,
  positionRecall,
  mentalRotation,
  calculationDepth,
}

enum VisualizationSkill {
  boardVisualization,
  squareColorMemory,
  pieceTracking,
  movePrediction,
  calculationDepth,
  mentalRotation,
}

// Import from other models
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
