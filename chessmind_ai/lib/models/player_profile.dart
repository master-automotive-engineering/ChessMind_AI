import 'package:equatable/equatable.dart';

enum PlayerLevel { beginner, intermediate, expert, master, grandmaster }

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

class PlayerProfile extends Equatable {
  final String id;
  final String username;
  final int currentElo;
  final int targetElo;
  final PlayerLevel level;
  final Map<WeaknessType, double> weaknessScores;
  final DateTime createdAt;
  final DateTime lastActiveAt;
  
  // Psychological Profile
  final double tiltResistance;
  final double confidenceLevel;
  final double riskTolerance;
  final double timePressurePerformance;
  
  // Playing Style
  final double aggressiveness;
  final double defensiveSkill;
  final double conversionSkill;
  
  // Statistics
  final int gamesPlayed;
  final int puzzlesSolved;
  final int trainingHours;
  final double winRate;
  
  const PlayerProfile({
    required this.id,
    required this.username,
    required this.currentElo,
    required this.targetElo,
    required this.level,
    required this.weaknessScores,
    required this.createdAt,
    required this.lastActiveAt,
    this.tiltResistance = 0.5,
    this.confidenceLevel = 0.5,
    this.riskTolerance = 0.5,
    this.timePressurePerformance = 0.5,
    this.aggressiveness = 0.5,
    this.defensiveSkill = 0.5,
    this.conversionSkill = 0.5,
    this.gamesPlayed = 0,
    this.puzzlesSolved = 0,
    this.trainingHours = 0,
    this.winRate = 0.0,
  });
  
  PlayerProfile copyWith({
    String? id,
    String? username,
    int? currentElo,
    int? targetElo,
    PlayerLevel? level,
    Map<WeaknessType, double>? weaknessScores,
    DateTime? createdAt,
    DateTime? lastActiveAt,
    double? tiltResistance,
    double? confidenceLevel,
    double? riskTolerance,
    double? timePressurePerformance,
    double? aggressiveness,
    double? defensiveSkill,
    double? conversionSkill,
    int? gamesPlayed,
    int? puzzlesSolved,
    int? trainingHours,
    double? winRate,
  }) {
    return PlayerProfile(
      id: id ?? this.id,
      username: username ?? this.username,
      currentElo: currentElo ?? this.currentElo,
      targetElo: targetElo ?? this.targetElo,
      level: level ?? this.level,
      weaknessScores: weaknessScores ?? this.weaknessScores,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      tiltResistance: tiltResistance ?? this.tiltResistance,
      confidenceLevel: confidenceLevel ?? this.confidenceLevel,
      riskTolerance: riskTolerance ?? this.riskTolerance,
      timePressurePerformance: timePressurePerformance ?? this.timePressurePerformance,
      aggressiveness: aggressiveness ?? this.aggressiveness,
      defensiveSkill: defensiveSkill ?? this.defensiveSkill,
      conversionSkill: conversionSkill ?? this.conversionSkill,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      puzzlesSolved: puzzlesSolved ?? this.puzzlesSolved,
      trainingHours: trainingHours ?? this.trainingHours,
      winRate: winRate ?? this.winRate,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    username,
    currentElo,
    targetElo,
    level,
    weaknessScores,
    createdAt,
    lastActiveAt,
    tiltResistance,
    confidenceLevel,
    riskTolerance,
    timePressurePerformance,
    aggressiveness,
    defensiveSkill,
    conversionSkill,
    gamesPlayed,
    puzzlesSolved,
    trainingHours,
    winRate,
  ];
}
