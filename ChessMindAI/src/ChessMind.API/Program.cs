using ChessMind.Application.Features.GameAnalysis;
using ChessMind.Application.Features.Training;
using ChessMind.Domain.Interfaces;
using ChessMind.Infrastructure.Services;

var builder = WebApplication.CreateBuilder(args);

// Add Serilog logging
builder.Host.UseSerilog((context, services, configuration) => configuration
    .ReadFrom.Configuration(context.Configuration)
    .Enrich.FromLogContext()
    .WriteTo.Console()
    .WriteTo.File("logs/chessmind-.txt", rollingInterval: RollingInterval.Day));

// Add services to the container
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new Microsoft.OpenApi.Models.OpenApiInfo
    {
        Title = "ChessMind AI API",
        Version = "v1",
        Description = "The world's smartest chess coach - AI-powered chess improvement platform"
    });
});

// Register Domain Services
builder.Services.AddScoped<IChessEngine, StockfishEngine>();
builder.Services.AddScoped<IAIAnalysisService, AIAnalysisService>(); // To be implemented
builder.Services.AddScoped<IPlayerRepository, PlayerRepository>(); // To be implemented
builder.Services.AddScoped<IGameRepository, GameRepository>(); // To be implemented
builder.Services.AddScoped<IPuzzleRepository, PuzzleRepository>(); // To be implemented
builder.Services.AddScoped<ITrainingPlanRepository, TrainingPlanRepository>(); // To be implemented
builder.Services.AddScoped<IProgressRepository, ProgressRepository>(); // To be implemented

// Add MediatR
builder.Services.AddMediatR(cfg => cfg.RegisterServicesFromAssembly(typeof(AnalyzeGameCommandHandler).Assembly));

// Add CORS for Flutter frontend
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFlutter", policy =>
    {
        policy.WithOrigins("http://localhost:3000", "http://localhost:3001")
              .AllowAnyHeader()
              .AllowAnyMethod();
    });
});

// Add SignalR for real-time features
builder.Services.AddSignalR();

// Add Redis caching (configure connection string in appsettings.json)
builder.Services.AddStackExchangeRedisCache(options =>
{
    options.Configuration = builder.Configuration.GetConnectionString("Redis");
});

// Add database context (configure connection string in appsettings.json)
// builder.Services.AddDbContext<ChessMindDbContext>(options =>
//     options.UseNpgsql(builder.Configuration.GetConnectionString("DefaultConnection")));

var app = builder.Build();

// Configure the HTTP request pipeline
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(c =>
    {
        c.SwaggerEndpoint("/swagger/v1/swagger.json", "ChessMind AI API v1");
    });
}

app.UseHttpsRedirection();
app.UseCors("AllowFlutter");
app.UseAuthorization();
app.MapControllers();

// Map SignalR hubs
// app.MapHub<GameAnalysisHub>("/hubs/analysis");
// app.MapHub<TrainingHub>("/hubs/training");

// Health check endpoint
app.MapGet("/health", () => Results.Ok(new { Status = "Healthy", Timestamp = DateTime.UtcNow }));

// API info endpoint
app.MapGet("/api/info", () => Results.Ok(new
{
    Name = "ChessMind AI",
    Version = "1.0.0",
    Description = "The world's smartest chess coach",
    Features = new[]
    {
        "AI-powered game analysis",
        "Personalized training plans",
        "Weakness detection",
        "Adaptive explanations",
        "Spaced repetition learning",
        "Opponent simulation",
        "Psychological coaching"
    }
}));

app.Run();

// Placeholder implementations for dependencies
namespace ChessMind.API
{
    public class AIAnalysisService : IAIAnalysisService
    {
        public Task<AIExplanation> ExplainMoveAsync(string fen, string playedMove, string bestMove, SkillLevel skillLevel)
        {
            return Task.FromResult(new AIExplanation
            {
                PositionFEN = fen,
                Move = playedMove,
                TargetSkillLevel = skillLevel,
                PlainLanguageExplanation = GenerateExplanation(skillLevel),
                TechnicalExplanation = "Technical explanation would go here",
                WhyMoveFailed = "This move failed because...",
                PlayerThoughtProcess = "You might have been thinking...",
                BetterPlayerThoughtProcess = "A stronger player would consider...",
                HowToAvoidMistake = "To avoid this mistake in the future...",
                ConfidenceScore = 85
            });
        }

        private string GenerateExplanation(SkillLevel level)
        {
            return level switch
            {
                SkillLevel.Beginner => "This move loses material. Try to keep your pieces safe and don't leave them where they can be captured.",
                SkillLevel.Intermediate => "This move weakens your position. Consider the safety of your king and the coordination of your pieces.",
                SkillLevel.Advanced => "This move misses a tactical opportunity. Look for ways to improve your piece activity.",
                SkillLevel.Expert => "This move is strategically inferior. The positional disadvantages outweigh any temporary gains.",
                SkillLevel.Master => "This move fails to account for long-term strategic considerations. The resulting endgame is unfavorable.",
                SkillLevel.Grandmaster => "This move shows a subtle misunderstanding of the position's dynamic potential.",
                _ => "This move could be improved."
            };
        }

        public Task<DetectedWeakness> DetectWeaknessAsync(ChessGame game, MoveAnalysis moveAnalysis)
        {
            return Task.FromResult(new DetectedWeakness
            {
                Type = moveAnalysis.DetectedWeakness ?? WeaknessType.HangingPieces,
                Description = "Detected weakness from move analysis",
                Severity = 5,
                OccurrenceCount = 1
            });
        }

        public Task<List<DetectedWeakness>> AnalyzeGameWeaknessesAsync(ChessGame game)
        {
            return Task.FromResult(new List<DetectedWeakness>());
        }

        public Task<PlayerProfile> BuildPlayerProfileAsync(Guid playerId)
        {
            return Task.FromResult(new PlayerProfile
            {
                PlayerId = playerId,
                EstimatedElo = 1500,
                SkillLevel = SkillLevel.Intermediate
            });
        }

        public Task<TrainingRecommendation> GenerateTrainingRecommendationAsync(Guid playerId)
        {
            return Task.FromResult(new TrainingRecommendation
            {
                SuggestedDailyMinutes = 60,
                SuggestedWeeklyGames = 10,
                FocusArea = "Tactical Vision"
            });
        }

        public Task<OpeningRecommendation> RecommendOpeningsAsync(Guid playerId, PlayerColor color)
        {
            return Task.FromResult(new OpeningRecommendation());
        }

        public Task<PsychologicalInsight> AnalyzePsychologicalStateAsync(Guid playerId)
        {
            return Task.FromResult(new PsychologicalInsight
            {
                CurrentState = PsychologicalState.Calm,
                MentalFatigueLevel = 20
            });
        }
    }

    public class PlayerRepository : IPlayerRepository
    {
        public Task<Player?> GetByIdAsync(Guid id) => Task.FromResult<Player?>(null);
        public Task<Player?> GetByEmailAsync(string email) => Task.FromResult<Player?>(null);
        public Task<IEnumerable<Player>> GetAllAsync() => Task.FromResult<IEnumerable<Player>>(new List<Player>());
        public Task<Player> CreateAsync(Player player) => Task.FromResult(player);
        public Task<Player> UpdateAsync(Player player) => Task.FromResult(player);
        public Task<bool> DeleteAsync(Guid id) => Task.FromResult(true);
        public Task<Player?> GetByUsernameAsync(string username) => Task.FromResult<Player?>(null);
        public Task<IEnumerable<Player>> SearchAsync(string searchTerm) => Task.FromResult<IEnumerable<Player>>(new List<Player>());
    }

    public class GameRepository : IGameRepository
    {
        public Task<ChessGame?> GetByIdAsync(Guid id) => Task.FromResult<ChessGame?>(null);
        public Task<IEnumerable<ChessGame>> GetByPlayerIdAsync(Guid playerId, int skip = 0, int take = 50) => 
            Task.FromResult<IEnumerable<ChessGame>>(new List<ChessGame>());
        public Task<IEnumerable<ChessGame>> GetRecentGamesAsync(Guid playerId, int count = 10) => 
            Task.FromResult<IEnumerable<ChessGame>>(new List<ChessGame>());
        public Task<ChessGame> CreateAsync(ChessGame game) => Task.FromResult(game);
        public Task<ChessGame> UpdateAsync(ChessGame game) => Task.FromResult(game);
        public Task<bool> DeleteAsync(Guid id) => Task.FromResult(true);
        public Task<int> GetTotalGamesCountAsync(Guid playerId) => Task.FromResult(0);
        public Task<IEnumerable<ChessGame>> GetGamesByOpeningAsync(Guid playerId, string ecoCode) => 
            Task.FromResult<IEnumerable<ChessGame>>(new List<ChessGame>());
        public Task<Dictionary<string, int>> GetOpeningDistributionAsync(Guid playerId) => 
            Task.FromResult(new Dictionary<string, int>());
    }

    public class PuzzleRepository : IPuzzleRepository
    {
        public Task<ChessPuzzle?> GetByIdAsync(Guid id) => Task.FromResult<ChessPuzzle?>(null);
        public Task<IEnumerable<ChessPuzzle>> GetByDifficultyAsync(DifficultyLevel difficulty, int count = 20) => 
            Task.FromResult<IEnumerable<ChessPuzzle>>(new List<ChessPuzzle>());
        public Task<IEnumerable<ChessPuzzle>> GetByWeaknessTypeAsync(WeaknessType weaknessType, int count = 20) => 
            Task.FromResult<IEnumerable<ChessPuzzle>>(new List<ChessPuzzle>());
        public Task<IEnumerable<ChessPuzzle>> GetPersonalizedPuzzlesAsync(Guid playerId, int count = 10) => 
            Task.FromResult<IEnumerable<ChessPuzzle>>(new List<ChessPuzzle>());
        public Task<ChessPuzzle> CreateAsync(ChessPuzzle puzzle) => Task.FromResult(puzzle);
        public Task<ChessPuzzle> UpdateAsync(ChessPuzzle puzzle) => Task.FromResult(puzzle);
        public Task<bool> DeleteAsync(Guid id) => Task.FromResult(true);
        public Task<IEnumerable<ChessPuzzle>> GetDueForReviewAsync(Guid playerId) => 
            Task.FromResult<IEnumerable<ChessPuzzle>>(new List<ChessPuzzle>());
    }

    public class TrainingPlanRepository : ITrainingPlanRepository
    {
        public Task<TrainingPlan?> GetActivePlanAsync(Guid playerId) => Task.FromResult<TrainingPlan?>(null);
        public Task<IEnumerable<TrainingPlan>> GetHistoryAsync(Guid playerId) => 
            Task.FromResult<IEnumerable<TrainingPlan>>(new List<TrainingPlan>());
        public Task<TrainingPlan> CreateAsync(TrainingPlan plan) => Task.FromResult(plan);
        public Task<TrainingPlan> UpdateAsync(TrainingPlan plan) => Task.FromResult(plan);
        public Task<bool> DeleteAsync(Guid id) => Task.FromResult(true);
    }

    public class ProgressRepository : IProgressRepository
    {
        public Task<PlayerProgress?> GetByPlayerIdAsync(Guid playerId) => Task.FromResult<PlayerProgress?>(null);
        public Task<PlayerProgress> CreateAsync(PlayerProgress progress) => Task.FromResult(progress);
        public Task<PlayerProgress> UpdateAsync(PlayerProgress progress) => Task.FromResult(progress);
        public Task AddRatingSnapshotAsync(Guid playerId, RatingSnapshot snapshot) => Task.CompletedTask;
        public Task AddWeaknessProgressAsync(Guid playerId, WeaknessProgress progress) => Task.CompletedTask;
    }
}
