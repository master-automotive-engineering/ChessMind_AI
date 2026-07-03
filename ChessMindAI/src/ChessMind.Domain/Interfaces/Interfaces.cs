namespace ChessMind.Domain.Interfaces;

/// <summary>
/// Repository interface for player data access.
/// </summary>
public interface IPlayerRepository
{
    Task<Player?> GetByIdAsync(Guid id);
    Task<Player?> GetByEmailAsync(string email);
    Task<IEnumerable<Player>> GetAllAsync();
    Task<Player> CreateAsync(Player player);
    Task<Player> UpdateAsync(Player player);
    Task<bool> DeleteAsync(Guid id);
    Task<Player?> GetByUsernameAsync(string username);
    Task<IEnumerable<Player>> SearchAsync(string searchTerm);
}

/// <summary>
/// Repository interface for game data access.
/// </summary>
public interface IGameRepository
{
    Task<ChessGame?> GetByIdAsync(Guid id);
    Task<IEnumerable<ChessGame>> GetByPlayerIdAsync(Guid playerId, int skip = 0, int take = 50);
    Task<IEnumerable<ChessGame>> GetRecentGamesAsync(Guid playerId, int count = 10);
    Task<ChessGame> CreateAsync(ChessGame game);
    Task<ChessGame> UpdateAsync(ChessGame game);
    Task<bool> DeleteAsync(Guid id);
    Task<int> GetTotalGamesCountAsync(Guid playerId);
    Task<IEnumerable<ChessGame>> GetGamesByOpeningAsync(Guid playerId, string ecoCode);
    Task<Dictionary<string, int>> GetOpeningDistributionAsync(Guid playerId);
}

/// <summary>
/// Repository interface for puzzle data access.
/// </summary>
public interface IPuzzleRepository
{
    Task<ChessPuzzle?> GetByIdAsync(Guid id);
    Task<IEnumerable<ChessPuzzle>> GetByDifficultyAsync(DifficultyLevel difficulty, int count = 20);
    Task<IEnumerable<ChessPuzzle>> GetByWeaknessTypeAsync(WeaknessType weaknessType, int count = 20);
    Task<IEnumerable<ChessPuzzle>> GetPersonalizedPuzzlesAsync(Guid playerId, int count = 10);
    Task<ChessPuzzle> CreateAsync(ChessPuzzle puzzle);
    Task<ChessPuzzle> UpdateAsync(ChessPuzzle puzzle);
    Task<bool> DeleteAsync(Guid id);
    Task<IEnumerable<ChessPuzzle>> GetDueForReviewAsync(Guid playerId);
}

/// <summary>
/// Repository interface for training plan data access.
/// </summary>
public interface ITrainingPlanRepository
{
    Task<TrainingPlan?> GetActivePlanAsync(Guid playerId);
    Task<IEnumerable<TrainingPlan>> GetHistoryAsync(Guid playerId);
    Task<TrainingPlan> CreateAsync(TrainingPlan plan);
    Task<TrainingPlan> UpdateAsync(TrainingPlan plan);
    Task<bool> DeleteAsync(Guid id);
}

/// <summary>
/// Repository interface for player progress data access.
/// </summary>
public interface IProgressRepository
{
    Task<PlayerProgress?> GetByPlayerIdAsync(Guid playerId);
    Task<PlayerProgress> CreateAsync(PlayerProgress progress);
    Task<PlayerProgress> UpdateAsync(PlayerProgress progress);
    Task AddRatingSnapshotAsync(Guid playerId, RatingSnapshot snapshot);
    Task AddWeaknessProgressAsync(Guid playerId, WeaknessProgress progress);
}

/// <summary>
/// Interface for chess engine operations.
/// </summary>
public interface IChessEngine
{
    Task<EngineAnalysis> AnalyzePositionAsync(string fen, int depth = 20, int? moveTime = null);
    Task<EngineAnalysis> AnalyzeMoveAsync(string fen, string moveUci, int depth = 20);
    Task<IEnumerable<EngineMove>> GetBestMovesAsync(string fen, int depth = 20, int candidateCount = 5);
    Task<string> GetBestMoveAsync(string fen, int depth = 20);
    Task<double> EvaluatePositionAsync(string fen, int depth = 15);
    Task<bool> IsMoveLegalAsync(string fen, string moveUci);
    Task<bool> IsCheckmateAsync(string fen);
    Task<bool> IsStalemateAsync(string fen);
    Task<string> GetOpeningECOAsync(string pgn);
    void Dispose();
}

/// <summary>
/// Represents the result of a chess engine analysis.
/// </summary>
public class EngineAnalysis
{
    public string BestMove { get; set; } = string.Empty;
    public double Evaluation { get; set; }
    public int Depth { get; set; }
    public long Nodes { get; set; }
    public int NodesPerSecond { get; set; }
    public TimeSpan TimeTaken { get; set; }
    public string PrincipalVariation { get; set; } = string.Empty;
    public List<EngineMove> AlternativeMoves { get; set; } = new();
    public bool IsMate { get; set; }
    public int? MateIn { get; set; }
    public string FEN { get; set; } = string.Empty;
}

/// <summary>
/// Represents a move suggested by the engine.
/// </summary>
public class EngineMove
{
    public string MoveUCI { get; set; } = string.Empty;
    public string MoveSAN { get; set; } = string.Empty;
    public double Evaluation { get; set; }
    public int Depth { get; set; }
    public long Nodes { get; set; }
    public double Probability { get; set; }
    public string PrincipalVariation { get; set; } = string.Empty;
}

/// <summary>
/// Interface for AI-powered analysis and recommendations.
/// </summary>
public interface IAIAnalysisService
{
    Task<AIExplanation> ExplainMoveAsync(string fen, string playedMove, string bestMove, SkillLevel skillLevel);
    Task<DetectedWeakness> DetectWeaknessAsync(ChessGame game, MoveAnalysis moveAnalysis);
    Task<List<DetectedWeakness>> AnalyzeGameWeaknessesAsync(ChessGame game);
    Task<PlayerProfile> BuildPlayerProfileAsync(Guid playerId);
    Task<TrainingRecommendation> GenerateTrainingRecommendationAsync(Guid playerId);
    Task<OpeningRecommendation> RecommendOpeningsAsync(Guid playerId, PlayerColor color);
    Task<PsychologicalInsight> AnalyzePsychologicalStateAsync(Guid playerId);
}

/// <summary>
/// Represents a comprehensive player profile built by the AI.
/// </summary>
public class PlayerProfile
{
    public Guid PlayerId { get; set; }
    public SkillLevel SkillLevel { get; set; }
    public int EstimatedElo { get; set; }
    public PlayingStyle PlayingStyle { get; set; } = new();
    public Dictionary<WeaknessType, WeaknessDetail> Weaknesses { get; set; } = new();
    public Dictionary<WeaknessType, StrengthDetail> Strengths { get; set; } = new();
    public OpeningPreferences OpeningPreferences { get; set; } = new();
    public EndgameKnowledge EndgameKnowledge { get; set; } = new();
    public PsychologicalProfile PsychologicalProfile { get; set; } = new();
    public CognitiveProfile CognitiveProfile { get; set; } = new();
    public DateTime GeneratedAt { get; set; } = DateTime.UtcNow;
}

/// <summary>
/// Represents detailed information about a weakness.
/// </summary>
public class WeaknessDetail
{
    public WeaknessType Type { get; set; }
    public int Severity { get; set; } // 1-10
    public int OccurrenceCount { get; set; }
    public double ImpactOnRating { get; set; } // Estimated Elo points lost
    public List<string> ExamplePositions { get; set; } = new();
    public DateTime FirstObserved { get; set; }
    public DateTime LastObserved { get; set; }
    public TrendDirection Trend { get; set; }
}

/// <summary>
/// Represents detailed information about a strength.
/// </summary>
public class StrengthDetail
{
    public WeaknessType Type { get; set; }
    public int Level { get; set; } // 1-10
    public int SuccessfulCount { get; set; }
    public double ContributionToRating { get; set; } // Estimated Elo points gained
    public List<string> ExamplePositions { get; set; } = new();
}

/// <summary>
/// Represents a player's opening preferences.
/// </summary>
public class OpeningPreferences
{
    public List<string> WhiteOpenings { get; set; } = new();
    public List<string> BlackVsE4 { get; set; } = new();
    public List<string> BlackVsD4 { get; set; } = new();
    public double WhiteWinRate { get; set; }
    public double BlackWinRate { get; set; }
    public string PreferredPawnStructures { get; set; } = string.Empty;
    public bool PrefersOpenPositions { get; set; }
    public bool PrefersClosedPositions { get; set; }
    public bool PrefersTacticalPositions { get; set; }
    public bool PrefersPositionalPositions { get; set; }
}

/// <summary>
/// Represents a player's endgame knowledge.
/// </summary>
public class EndgameKnowledge
{
    public int KingAndPawnSkill { get; set; } // 0-100
    public int RookEndgameSkill { get; set; } // 0-100
    public int MinorPieceEndgameSkill { get; set; } // 0-100
    public int QueenEndgameSkill { get; set; } // 0-100
    public int ConversionSkill { get; set; } // 0-100
    public int DefenseSkill { get; set; } // 0-100
}

/// <summary>
/// Represents a player's psychological profile.
/// </summary>
public class PsychologicalProfile
{
    public PsychologicalState TypicalState { get; set; }
    public int TiltFrequency { get; set; } // 0-100
    public int ConfidenceLevel { get; set; } // 0-100
    public int RiskTolerance { get; set; } // 0-100
    public int TimePressurePerformance { get; set; } // 0-100
    public int RecoveryFromMistakes { get; set; } // 0-100
    public int TournamentNerves { get; set; } // 0-100
    public List<string> Triggers { get; set; } = new();
    public List<string> Recommendations { get; set; } = new();
}

/// <summary>
/// Represents a player's cognitive profile.
/// </summary>
public class CognitiveProfile
{
    public int CalculationDepth { get; set; } // Average moves ahead (0-10)
    public int VisualizationScore { get; set; } // 0-100
    public int PatternRecognitionScore { get; set; } // 0-100
    public int BoardBlindnessFrequency { get; set; } // 0-100 (lower is better)
    public int DecisionSpeed { get; set; } // Average seconds per move
    public int AccuracyUnderPressure { get; set; } // 0-100
}

/// <summary>
/// Represents a training recommendation.
/// </summary>
public class TrainingRecommendation
{
    public List<PrioritizedWeakness> PrioritizedWeaknesses { get; set; } = new();
    public List<RecommendedExercise> RecommendedExercises { get; set; } = new();
    public int SuggestedDailyMinutes { get; set; }
    public int SuggestedWeeklyGames { get; set; }
    public string FocusArea { get; set; } = string.Empty;
    public string Reasoning { get; set; } = string.Empty;
}

/// <summary>
/// Represents a weakness with priority ranking.
/// </summary>
public class PrioritizedWeakness
{
    public WeaknessType Type { get; set; }
    public int Priority { get; set; } // 1-10
    public int Severity { get; set; } // 1-10
    public int EstimatedImpactOnRating { get; set; }
    public int SuggestedTrainingHours { get; set; }
}

/// <summary>
/// Represents a recommended exercise.
/// </summary>
public class RecommendedExercise
{
    public TrainingType Type { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public int DurationMinutes { get; set; }
    public DifficultyLevel Difficulty { get; set; }
    public WeaknessType TargetWeakness { get; set; }
    public int ExpectedImprovement { get; set; } // Estimated Elo gain
}

/// <summary>
/// Represents an opening recommendation.
/// </summary>
public class OpeningRecommendation
{
    public List<RecommendedOpening> RecommendedOpenings { get; set; } = new();
    public List<string> OpeningsToAvoid { get; set; } = new();
    public string Reasoning { get; set; } = string.Empty;
    public Dictionary<string, double> WinRates { get; set; } = new();
}

/// <summary>
/// Represents a recommended opening.
/// </summary>
public class RecommendedOpening
{
    public string ECO { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public int SuitabilityScore { get; set; } // 0-100
    public string WhySuitable { get; set; } = string.Empty;
    public int LearningCurve { get; set; } // 1-10 (1=easy, 10=hard)
    public double ExpectedWinRate { get; set; }
    public List<string> KeyIdeas { get; set; } = new();
}

/// <summary>
/// Represents psychological insights about a player.
/// </summary>
public class PsychologicalInsight
{
    public PsychologicalState CurrentState { get; set; }
    public List<string> Observations { get; set; } = new();
    public List<string> Recommendations { get; set; } = new();
    public int MentalFatigueLevel { get; set; } // 0-100
    public bool ShouldTakeBreak { get; set; }
    public List<string> MotivationalMessages { get; set; } = new();
}

/// <summary>
/// Represents the trend direction of a metric.
/// </summary>
public enum TrendDirection
{
    Improving,
    Stable,
    Declining
}

/// <summary>
/// Interface for game import functionality.
/// </summary>
public interface IGameImporter
{
    Task<ChessGame> ImportFromChessComAsync(string gameId);
    Task<ChessGame> ImportFromLichessAsync(string gameId);
    Task<IEnumerable<ChessGame>> ImportFromPGNAsync(string pgnContent, GameSource source);
    Task<IEnumerable<ChessGame>> ImportFromChessBaseAsync(string filePath);
    Task<IEnumerable<ChessGame>> BulkImportAsync(IEnumerable<string> pgns, GameSource source);
}

/// <summary>
/// Interface for the spaced repetition system.
/// </summary>
public interface ISpacedRepetitionSystem
{
    Task<ScheduleResult> CalculateNextReviewAsync(SpacedRepetitionData data, bool wasCorrect);
    Task<IEnumerable<Guid>> GetItemsDueForReviewAsync(Guid playerId);
    Task UpdateRetentionProbabilityAsync(Guid itemId, double newProbability);
}

/// <summary>
/// Represents the result of a spaced repetition calculation.
/// </summary>
public class ScheduleResult
{
    public DateTime NextReviewDate { get; set; }
    public int IntervalDays { get; set; }
    public double NewEaseFactor { get; set; }
    public SpacedRepetitionStatus NewStatus { get; set; }
}

/// <summary>
/// Interface for opponent simulation.
/// </summary>
public interface IOpponentSimulator
{
    Task<SimulatedOpponent> CreateOpponentAsync(OpponentType type, int elo);
    Task<SimulatedOpponent> CreateCustomOpponentAsync(PlayingStyle style, int elo);
    Task<GameResult> PlayGameAsync(Guid playerId, SimulatedOpponent opponent, int timeControl);
    Task<PlayingStyle> AnalyzeOpponentStyleAsync(string opponentGamesPGN);
}

/// <summary>
/// Interface for the knowledge graph.
/// </summary>
public interface IChessKnowledgeGraph
{
    Task<IEnumerable<KnowledgeNode>> SearchAsync(string query);
    Task<KnowledgeNode> GetNodeAsync(string nodeId);
    Task<IEnumerable<KnowledgeNode>> GetRelatedNodesAsync(string nodeId, int maxDepth = 2);
    Task<IEnumerable<KnowledgeNode>> GetNodesByCategoryAsync(KnowledgeCategory category);
    Task AddNodeAsync(KnowledgeNode node);
    Task AddRelationshipAsync(string fromNodeId, string toNodeId, RelationshipType type);
}

/// <summary>
/// Represents a node in the chess knowledge graph.
/// </summary>
public class KnowledgeNode
{
    public string Id { get; set; } = string.Empty;
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public KnowledgeCategory Category { get; set; }
    public List<string> Tags { get; set; } = new();
    public List<string> RelatedConcepts { get; set; } = new();
    public string Content { get; set; } = string.Empty;
    public List<string> ExamplePositions { get; set; } = new();
    public int DifficultyLevel { get; set; }
}

/// <summary>
/// Represents a category of knowledge.
/// </summary>
public enum KnowledgeCategory
{
    Opening,
    Middlegame,
    Endgame,
    Tactics,
    Strategy,
    PawnStructure,
    PiecePlay,
    Historical,
    Biographical
}

/// <summary>
/// Represents a relationship between knowledge nodes.
/// </summary>
public enum RelationshipType
{
    Prerequisite,
    LeadsTo,
    SimilarTo,
    ContrastWith,
    UsedIn,
    DefendedBy,
    Attacks,
    VariantOf
}
