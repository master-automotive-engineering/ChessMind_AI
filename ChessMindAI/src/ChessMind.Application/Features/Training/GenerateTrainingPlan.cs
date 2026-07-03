namespace ChessMind.Application.Features.Training;

using ChessMind.Domain.Entities;
using ChessMind.Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Logging;

/// <summary>
/// Command to generate a personalized training plan for a player.
/// </summary>
public record GenerateTrainingPlanCommand(Guid PlayerId, int TargetElo) : IRequest<TrainingPlanResult>;

/// <summary>
/// Handler for generating personalized training plans.
/// </summary>
public class GenerateTrainingPlanCommandHandler : IRequestHandler<GenerateTrainingPlanCommand, TrainingPlanResult>
{
    private readonly IAIAnalysisService _aiAnalysisService;
    private readonly ITrainingPlanRepository _trainingPlanRepository;
    private readonly IPlayerRepository _playerRepository;
    private readonly ILogger<GenerateTrainingPlanCommandHandler> _logger;

    public GenerateTrainingPlanCommandHandler(
        IAIAnalysisService aiAnalysisService,
        ITrainingPlanRepository trainingPlanRepository,
        IPlayerRepository playerRepository,
        ILogger<GenerateTrainingPlanCommandHandler> logger)
    {
        _aiAnalysisService = aiAnalysisService;
        _trainingPlanRepository = trainingPlanRepository;
        _playerRepository = playerRepository;
        _logger = logger;
    }

    public async Task<TrainingPlanResult> Handle(GenerateTrainingPlanCommand request, CancellationToken cancellationToken)
    {
        var result = new TrainingPlanResult();
        
        try
        {
            // Get player data
            var player = await _playerRepository.GetByIdAsync(request.PlayerId);
            if (player == null)
            {
                result.IsSuccessful = false;
                result.Message = "Player not found";
                return result;
            }

            // Build comprehensive player profile
            var profile = await _aiAnalysisService.BuildPlayerProfileAsync(request.PlayerId);
            
            // Generate training recommendations
            var recommendations = await _aiAnalysisService.GenerateTrainingRecommendationAsync(request.PlayerId);
            
            // Calculate estimated hours needed
            int eloGap = request.TargetElo - player.CurrentElo;
            int estimatedHours = CalculateEstimatedHours(eloGap, profile);
            
            // Create training plan
            var trainingPlan = new TrainingPlan
            {
                PlayerId = request.PlayerId,
                StartElo = player.CurrentElo,
                TargetElo = request.TargetElo,
                EstimatedHours = estimatedHours,
                StartDate = DateTime.UtcNow,
                TargetDate = DateTime.UtcNow.AddDays(estimatedHours / 2), // Assuming 2 hours per day
                FocusAreas = recommendations.PrioritizedWeaknesses
                    .ToDictionary(w => w.Type, w => w.Priority),
                Status = TrainingPlanStatus.Active
            };

            // Generate daily schedule for first week
            trainingPlan.DailySchedule = GenerateWeeklySchedule(recommendations, player.SkillLevel);
            
            // Generate weekly and monthly goals
            trainingPlan.WeeklyGoals = GenerateWeeklyGoals(request.TargetElo, player.CurrentElo, recommendations);
            trainingPlan.MonthlyGoals = GenerateMonthlyGoals(request.TargetElo, player.CurrentElo);

            // Save plan
            var savedPlan = await _trainingPlanRepository.CreateAsync(trainingPlan);
            
            result.TrainingPlan = savedPlan;
            result.Profile = profile;
            result.Recommendations = recommendations;
            result.IsSuccessful = true;
            result.Message = "Training plan generated successfully";
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error generating training plan for player {PlayerId}", request.PlayerId);
            result.IsSuccessful = false;
            result.Message = $"Failed to generate training plan: {ex.Message}";
        }

        return result;
    }

    private int CalculateEstimatedHours(int eloGap, PlayerProfile profile)
    {
        // Base calculation: approximately 100 hours per 100 Elo points
        int baseHours = Math.Abs(eloGap) * 100 / 100;
        
        // Adjust based on weaknesses (more weaknesses = more time needed)
        int weaknessCount = profile.Weaknesses.Count(w => w.Value.Severity >= 5);
        baseHours += weaknessCount * 10;
        
        // Adjust based on age of weaknesses (older weaknesses take longer to fix)
        // This is simplified - real implementation would consider this
        
        return Math.Max(baseHours, 20); // Minimum 20 hours
    }

    private List<TrainingDay> GenerateWeeklySchedule(TrainingRecommendation recommendations, SkillLevel skillLevel)
    {
        var schedule = new List<TrainingDay>();
        var exercises = recommendations.RecommendedExercises;
        
        for (int i = 0; i < 7; i++)
        {
            var day = new TrainingDay
            {
                DayNumber = i + 1,
                Date = DateTime.UtcNow.AddDays(i),
                Sessions = new List<TrainingSession>()
            };

            // Add 2-3 sessions per day
            var dailyExercises = exercises.Skip(i * 2).Take(2).ToList();
            foreach (var exercise in dailyExercises)
            {
                day.Sessions.Add(new TrainingSession
                {
                    Type = exercise.Type,
                    Title = exercise.Title,
                    Description = exercise.Description,
                    DurationMinutes = exercise.DurationMinutes,
                    Difficulty = exercise.Difficulty,
                    FocusWeakness = exercise.TargetWeakness,
                    XPReward = exercise.DurationMinutes * 10
                });
            }

            day.EstimatedDurationMinutes = day.Sessions.Sum(s => s.DurationMinutes);
            schedule.Add(day);
        }

        return schedule;
    }

    private List<TrainingGoal> GenerateWeeklyGoals(int targetElo, int currentElo, TrainingRecommendation recommendations)
    {
        var goals = new List<TrainingGoal>();
        int eloGap = targetElo - currentElo;
        
        // Weekly tactics goal
        goals.Add(new TrainingGoal
        {
            Title = "Tactical Vision",
            Description = "Solve tactical puzzles focusing on your weak areas",
            Type = GoalType.TacticsSolved,
            TargetValue = 50,
            Deadline = DateTime.UtcNow.AddDays(7),
            XPReward = 500
        });

        // Weekly games analysis goal
        goals.Add(new TrainingGoal
        {
            Title = "Game Analysis",
            Description = "Play and analyze rated games",
            Type = GoalType.GamesPlayed,
            TargetValue = 10,
            Deadline = DateTime.UtcNow.AddDays(7),
            XPReward = 300
        });

        // Weakness improvement goal
        if (recommendations.PrioritizedWeaknesses.Any())
        {
            var topWeakness = recommendations.PrioritizedWeaknesses.First();
            goals.Add(new TrainingGoal
            {
                Title = $"Improve {topWeakness.Type}",
                Description = $"Complete training sessions for {topWeakness.Type}",
                Type = GoalType.WeaknessImproved,
                TargetValue = 5,
                Deadline = DateTime.UtcNow.AddDays(7),
                XPReward = 400
            });
        }

        return goals;
    }

    private List<TrainingGoal> GenerateMonthlyGoals(int targetElo, int currentElo)
    {
        var goals = new List<TrainingGoal>();
        int eloGap = targetElo - currentElo;
        
        // Monthly rating goal
        int monthlyTargetGain = Math.Min(eloGap, 100); // Max 100 points per month
        goals.Add(new TrainingGoal
        {
            Title = "Rating Improvement",
            Description = $"Gain {monthlyTargetGain} rating points",
            Type = GoalType.RatingGain,
            TargetValue = monthlyTargetGain,
            CurrentValue = 0,
            Deadline = DateTime.UtcNow.AddDays(30),
            XPReward = 1000
        });

        // Monthly training consistency goal
        goals.Add(new TrainingGoal
        {
            Title = "Training Consistency",
            Description = "Maintain a 20-day training streak",
            Type = GoalType.StreakMaintained,
            TargetValue = 20,
            Deadline = DateTime.UtcNow.AddDays(30),
            XPReward = 750
        });

        return goals;
    }
}

/// <summary>
/// Represents the status of a training plan.
/// </summary>
public enum TrainingPlanStatus
{
    Draft,
    Active,
    Paused,
    Completed,
    Abandoned
}

/// <summary>
/// Result of training plan generation.
/// </summary>
public class TrainingPlanResult
{
    public bool IsSuccessful { get; set; }
    public string Message { get; set; } = string.Empty;
    public TrainingPlan? TrainingPlan { get; set; }
    public PlayerProfile? Profile { get; set; }
    public TrainingRecommendation? Recommendations { get; set; }
}
