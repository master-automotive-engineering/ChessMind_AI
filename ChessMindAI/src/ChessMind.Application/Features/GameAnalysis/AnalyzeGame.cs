namespace ChessMind.Application.Features.GameAnalysis;

using ChessMind.Domain.Entities;
using ChessMind.Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Logging;

/// <summary>
/// Command to analyze a chess game using AI and engine analysis.
/// </summary>
public record AnalyzeGameCommand(ChessGame Game, int EngineDepth = 20) : IRequest<GameAnalysisResult>;

/// <summary>
/// Handler for analyzing chess games.
/// </summary>
public class AnalyzeGameCommandHandler : IRequestHandler<AnalyzeGameCommand, GameAnalysisResult>
{
    private readonly IChessEngine _chessEngine;
    private readonly IAIAnalysisService _aiAnalysisService;
    private readonly ILogger<AnalyzeGameCommandHandler> _logger;

    public AnalyzeGameCommandHandler(
        IChessEngine chessEngine,
        IAIAnalysisService aiAnalysisService,
        ILogger<AnalyzeGameCommandHandler> logger)
    {
        _chessEngine = chessEngine;
        _aiAnalysisService = aiAnalysisService;
        _logger = logger;
    }

    public async Task<GameAnalysisResult> Handle(AnalyzeGameCommand request, CancellationToken cancellationToken)
    {
        var game = request.Game;
        var result = new GameAnalysisResult
        {
            GameId = game.Id,
            PlayerId = game.PlayerId
        };

        try
        {
            // Parse PGN and extract moves
            var moves = ParsePGNMoves(game.PGN);
            
            // Analyze each move position
            var currentPosition = game.FEN;
            foreach (var move in moves)
            {
                var analysis = await _chessEngine.AnalyzePositionAsync(currentPosition, request.EngineDepth);
                
                var moveAnalysis = new MoveAnalysis
                {
                    MoveNumber = move.MoveNumber,
                    Color = move.Color,
                    MoveSAN = move.MoveSAN,
                    MoveUCI = move.MoveUCI,
                    EvalBefore = analysis.Evaluation,
                    BestMove = analysis.BestMove,
                    BestMoveEval = analysis.Evaluation,
                    Depth = analysis.Depth,
                    Nodes = analysis.Nodes
                };

                // Classify move quality
                moveAnalysis.Quality = ClassifyMoveQuality(move.MoveUCI, analysis.BestMove, analysis.Evaluation);
                
                // Generate AI explanation
                if (moveAnalysis.Quality == MoveQuality.Blunder || 
                    moveAnalysis.Quality == MoveQuality.Mistake ||
                    moveAnalysis.Quality == MoveQuality.Inaccuracy)
                {
                    var explanation = await _aiAnalysisService.ExplainMoveAsync(
                        currentPosition,
                        move.MoveUCI,
                        analysis.BestMove,
                        GetPlayerSkillLevel(game));
                    
                    moveAnalysis.Explanation = explanation.PlainLanguageExplanation;
                    moveAnalysis.HumanReasoning = explanation.PlayerThoughtProcess;
                    
                    // Detect weakness
                    var weakness = await _aiAnalysisService.DetectWeaknessAsync(game, moveAnalysis);
                    if (weakness != null)
                    {
                        moveAnalysis.DetectedWeakness = weakness.Type;
                        game.DetectedWeaknesses.Add(weakness);
                    }
                }

                result.MoveAnalyses.Add(moveAnalysis);
                
                // Update position (in real implementation, apply move to get new FEN)
                currentPosition = ApplyMove(currentPosition, move.MoveUCI);
            }

            // Analyze overall game weaknesses
            var gameWeaknesses = await _aiAnalysisService.AnalyzeGameWeaknessesAsync(game);
            result.DetectedWeaknesses = gameWeaknesses;

            // Calculate game statistics
            result.Accuracy = CalculateAccuracy(result.MoveAnalyses);
            result.BestMoves = result.MoveAnalyses.Count(m => m.Quality == MoveQuality.Best || m.Quality == MoveQuality.Great);
            result.Blunders = result.MoveAnalyses.Count(m => m.Quality == MoveQuality.Blunder);
            result.Mistakes = result.MoveAnalyses.Count(m => m.Quality == MoveQuality.Mistake);
            result.Inaccuracies = result.MoveAnalyses.Count(m => m.Quality == MoveQuality.Inaccuracy);

            result.IsSuccessful = true;
            result.Message = "Game analyzed successfully";
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error analyzing game {GameId}", game.Id);
            result.IsSuccessful = false;
            result.Message = $"Analysis failed: {ex.Message}";
        }

        return result;
    }

    private List<ParsedMove> ParsePGNMoves(string pgn)
    {
        // Simplified PGN parsing - in production use ChessLib or similar
        var moves = new List<ParsedMove>();
        // Implementation would parse PGN format
        return moves;
    }

    private MoveQuality ClassifyMoveQuality(string playedMove, string bestMove, double evaluation)
    {
        if (playedMove == bestMove)
            return MoveQuality.Best;
        
        // Simplified classification - in production use eval difference
        return MoveQuality.Good;
    }

    private SkillLevel GetPlayerSkillLevel(ChessGame game)
    {
        // Map Elo to skill level
        return game.OpponentElo switch
        {
            < 800 => SkillLevel.Beginner,
            < 1400 => SkillLevel.Intermediate,
            < 1800 => SkillLevel.Advanced,
            < 2200 => SkillLevel.Expert,
            < 2500 => SkillLevel.Master,
            _ => SkillLevel.Grandmaster
        };
    }

    private string ApplyMove(string fen, string moveUci)
    {
        // In production, use chess library to apply move
        return fen;
    }

    private double CalculateAccuracy(List<MoveAnalysis> analyses)
    {
        if (analyses.Count == 0) return 0;
        
        var totalScore = 0.0;
        foreach (var analysis in analyses)
        {
            totalScore += analysis.Quality switch
            {
                MoveQuality.Brilliant => 1.0,
                MoveQuality.Great => 0.95,
                MoveQuality.Best => 0.9,
                MoveQuality.Good => 0.8,
                MoveQuality.Inaccuracy => 0.5,
                MoveQuality.Mistake => 0.2,
                MoveQuality.Blunder => 0.0,
                _ => 0.5
            };
        }
        
        return Math.Round(totalScore / analyses.Count * 100, 2);
    }
}

/// <summary>
/// Represents a parsed move from PGN.
/// </summary>
public class ParsedMove
{
    public int MoveNumber { get; set; }
    public PlayerColor Color { get; set; }
    public string MoveSAN { get; set; } = string.Empty;
    public string MoveUCI { get; set; } = string.Empty;
}

/// <summary>
/// Result of game analysis.
/// </summary>
public class GameAnalysisResult
{
    public Guid GameId { get; set; }
    public Guid PlayerId { get; set; }
    public bool IsSuccessful { get; set; }
    public string Message { get; set; } = string.Empty;
    public List<MoveAnalysis> MoveAnalyses { get; set; } = new();
    public List<DetectedWeakness> DetectedWeaknesses { get; set; } = new();
    public double Accuracy { get; set; }
    public int BestMoves { get; set; }
    public int Blunders { get; set; }
    public int Mistakes { get; set; }
    public int Inaccuracies { get; set; }
}
