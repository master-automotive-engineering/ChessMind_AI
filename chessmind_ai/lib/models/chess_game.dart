import 'package:equatable/equatable.dart';

class ChessGame extends Equatable {
  final String id;
  final String playerId;
  final String opponentName;
  final int opponentElo;
  final DateTime playedAt;
  final String opening;
  final String result; // '1-0', '0-1', '1/2-1/2'
  final int durationSeconds;
  final List<GameMove> moves;
  final Map<int, MoveAnalysis> moveAnalysis;
  final List<Blunder> blunders;
  final GameSource source;
  
  const ChessGame({
    required this.id,
    required this.playerId,
    required this.opponentName,
    required this.opponentElo,
    required this.playedAt,
    required this.opening,
    required this.result,
    required this.durationSeconds,
    required this.moves,
    required this.moveAnalysis,
    required this.blunders,
    required this.source,
  });
  
  @override
  List<Object?> get props => [
    id,
    playerId,
    opponentName,
    opponentElo,
    playedAt,
    opening,
    result,
    durationSeconds,
    moves,
    moveAnalysis,
    blunders,
    source,
  ];
}

enum GameSource { chessCom, lichess, pgn, fide, chessBase, otb }

class GameMove extends Equatable {
  final int moveNumber;
  final bool isWhite;
  final String san;
  final String fen;
  final Duration timeSpent;
  final double confidence;
  
  const GameMove({
    required this.moveNumber,
    required this.isWhite,
    required this.san,
    required this.fen,
    required this.timeSpent,
    this.confidence = 0.5,
  });
  
  @override
  List<Object?> get props => [
    moveNumber,
    isWhite,
    san,
    fen,
    timeSpent,
    confidence,
  ];
}

class MoveAnalysis extends Equatable {
  final String move;
  final String bestMove;
  final double evaluation;
  final String explanation;
  final String humanExplanation;
  final MoveQuality quality;
  final List<String> alternativeMoves;
  final String strategicTheme;
  final String mistakeReason;
  final String improvementTip;
  
  const MoveAnalysis({
    required this.move,
    required this.bestMove,
    required this.evaluation,
    required this.explanation,
    required this.humanExplanation,
    required this.quality,
    required this.alternativeMoves,
    this.strategicTheme = '',
    this.mistakeReason = '',
    this.improvementTip = '',
  });
  
  @override
  List<Object?> get props => [
    move,
    bestMove,
    evaluation,
    explanation,
    humanExplanation,
    quality,
    alternativeMoves,
    strategicTheme,
    mistakeReason,
    improvementTip,
  ];
}

enum MoveQuality { brilliant, excellent, good, inaccuracy, mistake, blunder }

class Blunder extends Equatable {
  final int moveNumber;
  final String move;
  final String bestMove;
  final double evaluationLoss;
  final String type;
  final String explanation;
  final WeaknessType weaknessType;
  
  const Blunder({
    required this.moveNumber,
    required this.move,
    required this.bestMove,
    required this.evaluationLoss,
    required this.type,
    required this.explanation,
    required this.weaknessType,
  });
  
  @override
  List<Object?> get props => [
    moveNumber,
    move,
    bestMove,
    evaluationLoss,
    type,
    explanation,
    weaknessType,
  ];
}

// Import from player_profile.dart - in real app would be separate import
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
