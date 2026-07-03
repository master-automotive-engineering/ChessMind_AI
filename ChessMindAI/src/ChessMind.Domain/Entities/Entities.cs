namespace ChessMind.Domain.Entities;

/// <summary>
/// Represents a chess player with comprehensive profiling data.
/// </summary>
public class Player
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string Username { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public int CurrentElo { get; set; }
    public int TargetElo { get; set; }
    public SkillLevel SkillLevel { get; set; }
    
    // Psychological and playing style metrics (0-100 scale)
    public int Aggressiveness { get; set; }
    public int DefensiveSkill { get; set; }
    public int RiskTolerance { get; set; }
    public int CalculationAbility { get; set; }
    public int PatternRecognition { get; set; }
    public int Visualization { get; set; }
    public int StrategicUnderstanding { get; set; }
    public int TacticalVision { get; set; }
    public int EndgameKnowledge { get; set; }
    public int OpeningPreparation { get; set; }
    public int TimeManagement { get; set; }
    
    // Weakness tracking
    public Dictionary<WeaknessType, double> WeaknessScores { get; set; } = new();
    
    // Preferences
    public List<string> FavoriteOpenings { get; set; } = new();
    public List<string> AvoidedOpenings { get; set; } = new();
    public List<PieceType> StrongPieces { get; set; } = new();
    public List<PieceType> WeakPieces { get; set; } = new();
    
    // Statistics
    public int GamesPlayed { get; set; }
    public int GamesWon { get; set; }
    public int GamesLost { get; set; }
    public int GamesDrawn { get; set; }
    public double AverageMoveTime { get; set; }
    public int TimeTroubleFrequency { get; set; }
    public double BlunderRate { get; set; }
    
    // Training data
    public DateTime LastActiveDate { get; set; }
    public int CurrentStreak { get; set; }
    public int LongestStreak { get; set; }
    public int TotalXP { get; set; }
    public int Level { get; set; }
    
    // Psychological state
    public PsychologicalState CurrentPsychologicalState { get; set; }
    public DateTime? LastTiltIncident { get; set; }
    public DateTime? LastTimeoutIncident { get; set; }
    
    // Timestamps
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents a chess game with analysis data.
/// </summary>
public class ChessGame
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public Guid PlayerId { get; set; }
    public PlayerColor PlayerColor { get; set; }
    public GameSource Source { get; set; }
    public string OpponentName { get; set; } = string.Empty;
    public int OpponentElo { get; set; }
    public string OpeningECO { get; set; } = string.Empty;
    public string OpeningName { get; set; } = string.Empty;
    public string PGN { get; set; } = string.Empty;
    public string FEN { get; set; } = string.Empty;
    public GameResult Result { get; set; }
    public string ResultDetails { get; set; } = string.Empty;
    public TimeSpan Duration { get; set; }
    public int TimeControl { get; set; } // in seconds
    public int Increment { get; set; } // in seconds
    public DateTime PlayedDate { get; set; }
    public DateTime AnalyzedDate { get; set; }
    public bool IsAnalyzed { get; set; }
    
    // Analysis results
    public double Accuracy { get; set; }
    public int BestMoves { get; set; }
    public int GoodMoves { get; set; }
    public int Inaccuracies { get; set; }
    public int Mistakes { get; set; }
    public int Blunders { get; set; }
    public int MissedOpportunities { get; set; }
    
    // Move-by-move analysis
    public List<MoveAnalysis> MoveAnalyses { get; set; } = new();
    
    // Detected weaknesses from this game
    public List<DetectedWeakness> DetectedWeaknesses { get; set; } = new();
    
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents the analysis of a single move.
/// </summary>
public class MoveAnalysis
{
    public int MoveNumber { get; set; }
    public PlayerColor Color { get; set; }
    public string MoveSAN { get; set; } = string.Empty;
    public string MoveUCI { get; set; } = string.Empty;
    public string FENBefore { get; set; } = string.Empty;
    public string FENAfter { get; set; } = string.Empty;
    public double EvalBefore { get; set; }
    public double EvalAfter { get; set; }
    public double BestMoveEval { get; set; }
    public string BestMove { get; set; } = string.Empty;
    public MoveQuality Quality { get; set; }
    public string Explanation { get; set; } = string.Empty;
    public string HumanReasoning { get; set; } = string.Empty;
    public List<string> AlternativeMoves { get; set; } = new();
    public Dictionary<string, double> MoveProbabilities { get; set; } = new();
    public WeaknessType? DetectedWeakness { get; set; }
    public TimeSpan TimeTaken { get; set; }
    public bool WasBookMove { get; set; }
    public int Depth { get; set; }
    public long Nodes { get; set; }
}

/// <summary>
/// Represents the quality classification of a move.
/// </summary>
public enum MoveQuality
{
    Brilliant,    // !! - Exceptional sacrifice or counter-intuitive strong move
    Great,        // ! - Very strong move
    Best,         // Best move found by engine
    Good,         // Solid move
    Inaccuracy,   // ?! - Slight mistake
    Mistake,      // ?? - Clear mistake
    Blunder,      // ??? - Severe mistake, loses material or game
    MissedWin     // Missed winning opportunity
}

/// <summary>
/// Represents the result of a chess game.
/// </summary>
public enum GameResult
{
    Win,
    Loss,
    Draw,
    Aborted,
    Timeout,
    Resignation,
    Checkmate,
    Stalemate,
    InsufficientMaterial,
    ThreefoldRepetition,
    FiftyMoveRule
}

/// <summary>
/// Represents a detected weakness in a player's game.
/// </summary>
public class DetectedWeakness
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public WeaknessType Type { get; set; }
    public string Description { get; set; } = string.Empty;
    public int Severity { get; set; } // 1-10 scale
    public int OccurrenceCount { get; set; }
    public List<string> ExampleMoves { get; set; } = new();
    public List<string> RecommendedExercises { get; set; } = new();
    public DateTime FirstDetected { get; set; }
    public DateTime LastDetected { get; set; }
    public bool IsImproving { get; set; }
    public DateTime? ImprovementStarted { get; set; }
}

/// <summary>
/// Represents a personalized training plan for a player.
/// </summary>
public class TrainingPlan
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public Guid PlayerId { get; set; }
    public int StartElo { get; set; }
    public int TargetElo { get; set; }
    public int EstimatedHours { get; set; }
    public DateTime StartDate { get; set; }
    public DateTime? TargetDate { get; set; }
    
    // Daily schedule
    public List<TrainingDay> DailySchedule { get; set; } = new();
    
    // Goals
    public List<TrainingGoal> WeeklyGoals { get; set; } = new();
    public List<TrainingGoal> MonthlyGoals { get; set; } = new();
    
    // Focus areas based on weaknesses
    public Dictionary<WeaknessType, int> FocusAreas { get; set; } = new(); // WeaknessType -> Priority (1-10)
    
    public TrainingPlanStatus Status { get; set; }
    public double ProgressPercentage { get; set; }
    public int PredictedEloGain { get; set; }
    
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents a day in the training schedule.
/// </summary>
public class TrainingDay
{
    public int DayNumber { get; set; }
    public DateTime Date { get; set; }
    public List<TrainingSession> Sessions { get; set; } = new();
    public int EstimatedDurationMinutes { get; set; }
    public bool IsCompleted { get; set; }
    public string? Notes { get; set; }
}

/// <summary>
/// Represents a single training session.
/// </summary>
public class TrainingSession
{
    public TrainingType Type { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public int DurationMinutes { get; set; }
    public DifficultyLevel Difficulty { get; set; }
    public WeaknessType? FocusWeakness { get; set; }
    public bool IsCompleted { get; set; }
    public int XPReward { get; set; }
}

/// <summary>
/// Represents the type of training session.
/// </summary>
public enum TrainingType
{
    Tactics,
    Openings,
    Endgames,
    PositionalPlay,
    Visualization,
    Calculation,
    PatternRecognition,
    GameAnalysis,
    Sparring,
    Review,
    Psychological
}

/// <summary>
/// Represents a training goal.
/// </summary>
public class TrainingGoal
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public GoalType Type { get; set; }
    public int TargetValue { get; set; }
    public int CurrentValue { get; set; }
    public DateTime Deadline { get; set; }
    public bool IsCompleted { get; set; }
    public DateTime? CompletedDate { get; set; }
    public int XPReward { get; set; }
}

/// <summary>
/// Represents the type of goal.
/// </summary>
public enum GoalType
{
    GamesPlayed,
    TacticsSolved,
    AccuracyAchieved,
    TimeSpent,
    WeaknessImproved,
    RatingGain,
    StreakMaintained,
    LessonsCompleted,
    PuzzlesSolved,
    EndgamesMastered
}

/// <summary>
/// Represents a chess puzzle for training.
/// </summary>
public class ChessPuzzle
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string FEN { get; set; } = string.Empty;
    public List<string> SolutionMoves { get; set; } = new();
    public DifficultyLevel Difficulty { get; set; }
    public HashSet<WeaknessType> Themes { get; set; } = new();
    public string OpeningECO { get; set; } = string.Empty;
    public string OpeningName { get; set; } = string.Empty;
    public GamePhase Phase { get; set; }
    public PlayerColor SideToMove { get; set; }
    public int Rating { get; set; }
    public int Popularity { get; set; }
    public double SuccessRate { get; set; }
    public string SourceGameId { get; set; } = string.Empty;
    public bool IsFromPlayerMistake { get; set; }
    public Guid? GeneratedForPlayerId { get; set; }
    
    // Spaced repetition data
    public SpacedRepetitionData SpacedRepetition { get; set; } = new();
    
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents spaced repetition data for learning items.
/// </summary>
public class SpacedRepetitionData
{
    public SpacedRepetitionStatus Status { get; set; } = SpacedRepetitionStatus.New;
    public int Interval { get; set; } // Days until next review
    public double EaseFactor { get; set; } = 2.5;
    public int Repetitions { get; set; }
    public DateTime LastReviewDate { get; set; }
    public DateTime NextReviewDate { get; set; }
    public int CorrectAnswers { get; set; }
    public int IncorrectAnswers { get; set; }
    public double RetentionProbability { get; set; }
}

/// <summary>
/// Represents an AI-generated explanation for a move or position.
/// </summary>
public class AIExplanation
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string PositionFEN { get; set; } = string.Empty;
    public string Move { get; set; } = string.Empty;
    public SkillLevel TargetSkillLevel { get; set; }
    public string PlainLanguageExplanation { get; set; } = string.Empty;
    public string TechnicalExplanation { get; set; } = string.Empty;
    public string WhyMoveFailed { get; set; } = string.Empty;
    public string PlayerThoughtProcess { get; set; } = string.Empty;
    public string BetterPlayerThoughtProcess { get; set; } = string.Empty;
    public string HowToAvoidMistake { get; set; } = string.Empty;
    public List<string> KeyConcepts { get; set; } = new();
    public List<string> RelatedPatterns { get; set; } = new();
    public string StrategicTheme { get; set; } = string.Empty;
    public string TacticalMotif { get; set; } = string.Empty;
    public int ConfidenceScore { get; set; } // 0-100
    
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents a player's opening repertoire.
/// </summary>
public class OpeningRepertoire
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public Guid PlayerId { get; set; }
    public PlayerColor Color { get; set; }
    
    // White openings
    public List<OpeningLine> WhiteRepertoire { get; set; } = new();
    
    // Black openings vs common responses
    public List<OpeningLine> BlackVsE4 { get; set; } = new();
    public List<OpeningLine> BlackVsD4 { get; set; } = new();
    public List<OpeningLine> BlackVsOther { get; set; } = new();
    
    public int MasteryLevel { get; set; } // 0-100
    public DateTime LastUpdated { get; set; }
}

/// <summary>
/// Represents a specific opening line in a repertoire.
/// </summary>
public class OpeningLine
{
    public string ECO { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public List<string> Moves { get; set; } = new();
    public int WinRate { get; set; }
    public int DrawRate { get; set; }
    public int LossRate { get; set; }
    public int TimesPlayed { get; set; }
    public string TypicalMiddlegamePlans { get; set; } = string.Empty;
    public string TypicalPawnStructures { get; set; } = string.Empty;
    public List<string> CommonTactics { get; set; } = new();
    public List<string> TypicalMistakes { get; set; } = new();
    public string EndgameTransition { get; set; } = string.Empty;
    public DifficultyLevel MasteryDifficulty { get; set; }
}

/// <summary>
/// Represents a simulated opponent for training.
/// </summary>
public class SimulatedOpponent
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public OpponentType Type { get; set; }
    public string Name { get; set; } = string.Empty;
    public int Elo { get; set; }
    public PlayingStyle Style { get; set; }
    public List<string> FavoriteOpenings { get; set; } = new();
    public Dictionary<PieceType, int> PieceActivityWeights { get; set; } = new();
    public int AggressionLevel { get; set; } // 0-100
    public int DefensiveLevel { get; set; } // 0-100
    public int TacticalAwareness { get; set; } // 0-100
    public int PositionalUnderstanding { get; set; } // 0-100
    public int EndgameSkill { get; set; } // 0-100
    public int TimePressureBehavior { get; set; } // 0-100
    public double BlunderFrequency { get; set; }
    public string Description { get; set; } = string.Empty;
    public string Strengths { get; set; } = string.Empty;
    public string Weaknesses { get; set; } = string.Empty;
}

/// <summary>
/// Represents a player's playing style.
/// </summary>
public class PlayingStyle
{
    public int Aggression { get; set; } // 0-100
    public int Positional { get; set; } // 0-100
    public int Tactical { get; set; } // 0-100
    public int Solid { get; set; } // 0-100
    public int Dynamic { get; set; } // 0-100
    public int Pragmatic { get; set; } // 0-100
    public int Theoretical { get; set; } // 0-100
    public int Intuitive { get; set; } // 0-100
}

/// <summary>
/// Represents a notification for a player.
/// </summary>
public class Notification
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public Guid PlayerId { get; set; }
    public NotificationType Type { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Message { get; set; } = string.Empty;
    public bool IsRead { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime? ReadAt { get; set; }
}

/// <summary>
/// Represents an achievement or badge.
/// </summary>
public class Achievement
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string Name { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public AchievementCategory Category { get; set; }
    public int XPReward { get; set; }
    public string IconUrl { get; set; } = string.Empty;
    public AchievementRarity Rarity { get; set; }
    public List<string> Requirements { get; set; } = new();
}

/// <summary>
/// Represents the category of an achievement.
/// </summary>
public enum AchievementCategory
{
    Tactics,
    Openings,
    Endgames,
    Games,
    Streak,
    Improvement,
    Special,
    Social
}

/// <summary>
/// Represents the rarity of an achievement.
/// </summary>
public enum AchievementRarity
{
    Common,
    Uncommon,
    Rare,
    Epic,
    Legendary
}

/// <summary>
/// Represents a player's progress and statistics.
/// </summary>
public class PlayerProgress
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public Guid PlayerId { get; set; }
    
    // Rating history
    public List<RatingSnapshot> RatingHistory { get; set; } = new();
    
    // Weakness improvement over time
    public List<WeaknessProgress> WeaknessProgress { get; set; } = new();
    
    // Training completion
    public int TotalSessionsCompleted { get; set; }
    public int TotalPuzzlesSolved { get; set; }
    public int TotalGamesAnalyzed { get; set; }
    public TimeSpan TotalTrainingTime { get; set; }
    
    // Performance metrics
    public double AverageAccuracy { get; set; }
    public double BlunderRateTrend { get; set; } // Negative is improving
    public double TimeManagementTrend { get; set; }
    
    // Milestones
    public List<DateTime> MilestoneDates { get; set; } = new();
    
    public DateTime LastUpdated { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents a snapshot of a player's rating at a point in time.
/// </summary>
public class RatingSnapshot
{
    public DateTime Date { get; set; }
    public int Rating { get; set; }
    public int GamesPlayed { get; set; }
    public string Note { get; set; } = string.Empty;
}

/// <summary>
/// Represents progress on a specific weakness.
/// </summary>
public class WeaknessProgress
{
    public WeaknessType WeaknessType { get; set; }
    public DateTime Date { get; set; }
    public int SeverityBefore { get; set; }
    public int SeverityAfter { get; set; }
    public int TrainingSessionsCompleted { get; set; }
}
