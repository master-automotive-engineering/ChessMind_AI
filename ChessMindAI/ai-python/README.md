# ChessMind AI - Python AI Services

This directory contains the Python-based AI services for ChessMind AI.

## Components

### 1. Player Profiler (`player_profiler.py`)
Builds comprehensive psychological and chess profiles from game data.

### 2. Weakness Detector (`weakness_detector.py`)
Identifies patterns in player mistakes and weaknesses.

### 3. Explanation Engine (`explanation_engine.py`)
Generates human-like explanations using LLMs.

### 4. Puzzle Generator (`puzzle_generator.py`)
Creates personalized tactical puzzles.

### 5. Roadmap Generator (`roadmap_generator.py`)
Creates personalized training roadmaps.

### 6. Prediction Engine (`prediction_engine.py`)
Predicts rating growth and tournament performance.

## Requirements

```bash
pip install -r requirements.txt
```

## Running the AI Service

```bash
python main.py
```

## API Endpoints

The Python service exposes REST APIs for:
- `/api/profile/build` - Build player profile
- `/api/weakness/detect` - Detect weaknesses
- `/api/explain/move` - Generate move explanations
- `/api/puzzle/generate` - Generate puzzles
- `/api/roadmap/create` - Create training roadmap
- `/api/predict/rating` - Predict rating

## Models

The service uses:
- PyTorch for neural networks
- ONNX for model deployment
- Pre-trained LLMs for natural language generation
- Stockfish/Leela for position analysis
