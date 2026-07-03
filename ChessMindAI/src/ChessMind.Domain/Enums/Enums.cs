namespace ChessMind.Domain.Enums;

/// <summary>
/// Represents the skill level of a player for adaptive explanations and training.
/// </summary>
public enum SkillLevel
{
    Beginner = 1,      // 0-800 Elo
    Intermediate = 2,  // 800-1400 Elo
    Advanced = 3,      // 1400-1800 Elo
    Expert = 4,        // 1800-2200 Elo
    Master = 5,        // 2200-2500 Elo
    Grandmaster = 6    // 2500+ Elo
}

/// <summary>
/// Represents different types of chess weaknesses that can be detected.
/// </summary>
public enum WeaknessType
{
    // Tactical Weaknesses
    HangingPieces,
    Forks,
    Pins,
    Skewers,
    DiscoveredAttacks,
    DoubleAttacks,
    Deflection,
    Decoy,
    Interference,
    
    // Strategic Weaknesses
    WeakSquares,
    BadBishop,
    PassivePieces,
    PoorPawnStructure,
    LackOfSpace,
    WeakKingSafety,
    
    // Opening Weaknesses
    OpeningPreparation,
    OpeningPrinciples,
    TransitionToMiddlegame,
    
    // Middlegame Weaknesses
    Planning,
    AttackExecution,
    Defense,
    Counterplay,
    
    // Endgame Weaknesses
    KingAndPawn,
    RookEndgames,
    MinorPieceEndgames,
    QueenEndgames,
    TechnicalConversion,
    
    // Psychological Weaknesses
    TimeTrouble,
    TiltAfterMistake,
    RiskAversion,
    Overconfidence,
    OpeningAnxiety,
    TournamentNerves,
    
    // Cognitive Weaknesses
    CalculationDepth,
    Visualization,
    PatternRecognition,
    BoardBlindness,
    MoveConfidence
}

/// <summary>
/// Represents the source of a game import.
/// </summary>
public enum GameSource
{
    ChessCom,
    Lichess,
    FIDEDatabase,
    ChessBase,
    LocalPGN,
    OTBTournament,
    DirectUpload
}

/// <summary>
/// Represents the phase of a chess game.
/// </summary>
public enum GamePhase
{
    Opening,
    EarlyMiddlegame,
    Middlegame,
    LateMiddlegame,
    Endgame
}

/// <summary>
/// Represents the type of chess piece.
/// </summary>
public enum PieceType
{
    Pawn,
    Knight,
    Bishop,
    Rook,
    Queen,
    King
}

/// <summary>
/// Represents the color of a player or piece.
/// </summary>
public enum PlayerColor
{
    White,
    Black
}

/// <summary>
/// Represents the difficulty level for puzzles and training.
/// </summary>
public enum DifficultyLevel
{
    VeryEasy,
    Easy,
    Medium,
    Hard,
    VeryHard,
    Extreme,
    Grandmaster
}

/// <summary>
/// Represents the status of a training item in spaced repetition.
/// </summary>
public enum SpacedRepetitionStatus
{
    New,
    Learning,
    Reviewing,
    Mastered,
    NeedsReview
}

/// <summary>
/// Represents the type of opponent to simulate.
/// </summary>
public enum OpponentType
{
    MagnusCarlsen,
    GarryKasparov,
    MikhailTal,
    BobbyFischer,
    AlphaZero,
    LeelaChessZero,
    Stockfish,
    AggressiveClubPlayer,
    PassivePlayer,
    TimeTroublePlayer,
    BlitzSpecialist,
    TournamentPlayer,
    Custom
}

/// <summary>
/// Represents the psychological state of a player.
/// </summary>
public enum PsychologicalState
{
    Calm,
    Focused,
    Anxious,
    Tilted,
    Confident,
    Overconfident,
    Fearful,
    Fatigued,
    InFlow
}

/// <summary>
/// Represents the type of notification.
/// </summary>
public enum NotificationType
{
    TrainingReminder,
    GoalAchieved,
    WeaknessDetected,
    RatingChange,
    TournamentPreparation,
    DailyQuest,
    WeeklyChallenge,
    SystemUpdate
}
