"""
ChessMind AI - Main Python Service Entry Point

This service provides AI-powered chess analysis, player profiling,
weakness detection, and personalized training recommendations.
"""

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
import uvicorn
from typing import List, Dict, Any
from datetime import datetime
import logging

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

app = FastAPI(
    title="ChessMind AI",
    description="The world's smartest chess coach - AI-powered chess improvement platform",
    version="1.0.0"
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Configure appropriately for production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
async def root():
    """Health check endpoint."""
    return {
        "service": "ChessMind AI",
        "version": "1.0.0",
        "status": "running",
        "timestamp": datetime.utcnow().isoformat()
    }


@app.get("/api/info")
async def get_info():
    """Get service information."""
    return {
        "name": "ChessMind AI",
        "version": "1.0.0",
        "description": "AI-powered chess improvement platform",
        "capabilities": [
            "Player Profiling",
            "Weakness Detection",
            "Move Explanation",
            "Puzzle Generation",
            "Training Roadmap",
            "Rating Prediction",
            "Psychological Analysis"
        ]
    }


@app.post("/api/profile/build")
async def build_player_profile(player_id: str, games: List[Dict[str, Any]]):
    """
    Build a comprehensive player profile from game history.
    
    Args:
        player_id: Unique identifier for the player
        games: List of game data including PGN, results, etc.
    
    Returns:
        Complete player profile with strengths, weaknesses, and playing style
    """
    logger.info(f"Building profile for player {player_id} with {len(games)} games")
    
    # Placeholder implementation
    # In production, this would call the PlayerProfiler module
    profile = {
        "player_id": player_id,
        "estimated_elo": 1500,
        "skill_level": "intermediate",
        "playing_style": {
            "aggression": 60,
            "positional": 55,
            "tactical": 65,
            "solid": 50
        },
        "weaknesses": [],
        "strengths": [],
        "generated_at": datetime.utcnow().isoformat()
    }
    
    return profile


@app.post("/api/weakness/detect")
async def detect_weaknesses(player_id: str, game_analysis: Dict[str, Any]):
    """
    Detect weaknesses from game analysis.
    
    Args:
        player_id: Unique identifier for the player
        game_analysis: Analyzed game data with move evaluations
    
    Returns:
        List of detected weaknesses with severity and recommendations
    """
    logger.info(f"Detecting weaknesses for player {player_id}")
    
    # Placeholder implementation
    weaknesses = [
        {
            "type": "hanging_pieces",
            "severity": 7,
            "occurrence_count": 3,
            "description": "Tends to leave pieces undefended",
            "recommended_exercises": ["piece_safety_drills", "hanging_piece_puzzles"]
        }
    ]
    
    return {"weaknesses": weaknesses}


@app.post("/api/explain/move")
async def explain_move(
    fen: str,
    played_move: str,
    best_move: str,
    skill_level: str = "intermediate"
):
    """
    Generate human-like explanation for a move.
    
    Args:
        fen: Position FEN
        played_move: The move the player made
        best_move: The engine's best move
        skill_level: Player's skill level for adaptive explanation
    
    Returns:
        Natural language explanation adapted to skill level
    """
    logger.info(f"Explaining move {played_move} vs {best_move} for {skill_level} player")
    
    explanations = {
        "beginner": "This move loses material. Always check if your pieces are safe before moving.",
        "intermediate": "This move weakens your position. Consider piece coordination and king safety.",
        "advanced": "This move misses a tactical opportunity. Look for ways to improve piece activity.",
        "expert": "This move is strategically inferior. The positional disadvantages outweigh temporary gains.",
        "master": "This move fails to account for long-term strategic considerations.",
        "grandmaster": "This move shows a subtle misunderstanding of the position's dynamic potential."
    }
    
    return {
        "explanation": explanations.get(skill_level, explanations["intermediate"]),
        "why_failed": f"The move {played_move} allows the opponent to gain an advantage.",
        "better_thought_process": "A stronger player would consider candidate moves and calculate variations.",
        "how_to_avoid": "Practice calculating forcing moves and checking for threats before each move.",
        "key_concepts": ["piece_safety", "candidate_moves", "calculation"]
    }


@app.post("/api/puzzle/generate")
async def generate_puzzle(
    player_id: str,
    weakness_type: str = None,
    difficulty: str = "medium"
):
    """
    Generate personalized puzzles based on player weaknesses.
    
    Args:
        player_id: Unique identifier for the player
        weakness_type: Specific weakness to target (optional)
        difficulty: Puzzle difficulty level
    
    Returns:
        Generated puzzle with solution and explanation
    """
    logger.info(f"Generating {difficulty} puzzle for player {player_id}")
    
    puzzle = {
        "id": "puzzle_123",
        "fen": "r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq - 4 4",
        "solution": ["Ng5", "d5", "exd5", "Na5"],
        "themes": ["fork", "discovered_attack"],
        "difficulty": difficulty,
        "rating": 1500
    }
    
    return puzzle


@app.post("/api/roadmap/create")
async def create_training_roadmap(
    player_id: str,
    current_elo: int,
    target_elo: int
):
    """
    Create a personalized training roadmap.
    
    Args:
        player_id: Unique identifier for the player
        current_elo: Current rating
        target_elo: Target rating
    
    Returns:
        Training roadmap with schedule, goals, and focus areas
    """
    elo_gap = target_elo - current_elo
    estimated_hours = max(abs(elo_gap), 20)
    
    roadmap = {
        "player_id": player_id,
        "start_elo": current_elo,
        "target_elo": target_elo,
        "estimated_hours": estimated_hours,
        "focus_areas": [
            {"type": "tactics", "priority": 8},
            {"type": "endgames", "priority": 6},
            {"type": "openings", "priority": 5}
        ],
        "weekly_schedule": [
            {"day": 1, "sessions": ["tactics_30min", "game_analysis_30min"]},
            {"day": 2, "sessions": ["endgame_study_45min", "puzzles_15min"]}
        ],
        "goals": {
            "weekly": {"tactics_solved": 50, "games_analyzed": 5},
            "monthly": {"rating_gain": min(elo_gap, 100)}
        }
    }
    
    return roadmap


@app.post("/api/predict/rating")
async def predict_rating(
    player_id: str,
    training_hours: int,
    current_elo: int
):
    """
    Predict future rating based on training.
    
    Args:
        player_id: Unique identifier for the player
        training_hours: Planned training hours per week
        current_elo: Current rating
    
    Returns:
        Rating prediction with confidence interval
    """
    # Simplified prediction model
    weekly_improvement = training_hours * 2  # ~2 points per hour
    predicted_elo_30_days = current_elo + (weekly_improvement * 4)
    predicted_elo_90_days = current_elo + (weekly_improvement * 12)
    
    return {
        "current_elo": current_elo,
        "predictions": {
            "30_days": {
                "predicted_elo": predicted_elo_30_days,
                "confidence_interval": [predicted_elo_30_days - 50, predicted_elo_30_days + 50]
            },
            "90_days": {
                "predicted_elo": predicted_elo_90_days,
                "confidence_interval": [predicted_elo_90_days - 100, predicted_elo_90_days + 100]
            }
        }
    }


@app.get("/api/psychology/analyze")
async def analyze_psychology(player_id: str, recent_games: List[Dict[str, Any]]):
    """
    Analyze psychological state from recent games.
    
    Args:
        player_id: Unique identifier for the player
        recent_games: Recent game results and patterns
    
    Returns:
        Psychological insights and recommendations
    """
    logger.info(f"Analyzing psychology for player {player_id}")
    
    return {
        "current_state": "calm",
        "confidence_level": 65,
        "tilt_frequency": 15,
        "time_pressure_performance": 70,
        "recommendations": [
            "Take breaks after losses",
            "Practice time management drills",
            "Use breathing exercises before games"
        ]
    }


if __name__ == "__main__":
    uvicorn.run(
        "main:app",
        host="0.0.0.0",
        port=8000,
        reload=True,
        log_level="info"
    )
