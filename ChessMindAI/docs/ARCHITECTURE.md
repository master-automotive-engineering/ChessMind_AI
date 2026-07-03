# ChessMind AI - Architecture Documentation

## System Overview

ChessMind AI is built on a modular Clean Architecture that separates concerns into distinct layers:

```
┌─────────────────────────────────────────────────────────────┐
│                      Presentation Layer                      │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │   Flutter   │  │   Web App   │  │   Mobile Apps       │  │
│  │   Desktop   │  │   (React)   │  │   (iOS/Android)     │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼ HTTP/WebSocket
┌─────────────────────────────────────────────────────────────┐
│                       API Gateway Layer                      │
│  ┌─────────────────────────────────────────────────────────┐│
│  │              ASP.NET Core Web API                        ││
│  │         (Controllers, SignalR Hubs, Middleware)          ││
│  └─────────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼ CQRS/MediatR
┌─────────────────────────────────────────────────────────────┐
│                    Application Layer                         │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────┐ │
│  │   Commands   │ │    Queries   │ │    Event Handlers    │ │
│  │   (Write)    │ │    (Read)    │ │   (Notifications)    │ │
│  └──────────────┘ └──────────────┘ └──────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼ Interfaces
┌─────────────────────────────────────────────────────────────┐
│                      Domain Layer                            │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────┐ │
│  │   Entities   │ │ Value Objects│ │   Domain Services    │ │
│  │   (Player,   │ │   (FEN,      │ │   (Chess Logic,      │ │
│  │    Game,     │ │    ELO)      │ │    Analysis Rules)   │ │
│  │    Puzzle)   │ │              │ │                      │ │
│  └──────────────┘ └──────────────┘ └──────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼ Implementations
┌─────────────────────────────────────────────────────────────┐
│                   Infrastructure Layer                       │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────┐ │
│  │ Repositories │ │  External    │ │    Message Queue     │ │
│  │ (EF Core,    │ │  Services    │ │    (Redis, RabbitMQ) │ │
│  │  PostgreSQL) │ │ (Stockfish,  │ │                      │ │
│  │              │ │  Python AI)  │ │                      │ │
│  └──────────────┘ └──────────────┘ └──────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼ gRPC/REST
┌─────────────────────────────────────────────────────────────┐
│                      AI Services Layer                       │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────┐ │
│  │   Player     │ │   Weakness   │ │    Explanation       │ │
│  │   Profiler   │ │   Detector   │ │      Engine          │ │
│  │  (PyTorch)   │ │   (ML)       │ │    (LLM-based)       │ │
│  └──────────────┘ └──────────────┘ └──────────────────────┘ │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────┐ │
│  │   Puzzle     │ │   Roadmap    │ │    Prediction        │ │
│  │  Generator   │ │  Generator   │ │      Engine          │ │
│  │              │ │              │ │                      │ │
│  └──────────────┘ └──────────────┘ └──────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

## Data Flow

### Game Analysis Flow

```
User uploads PGN
      │
      ▼
API Controller receives file
      │
      ▼
AnalyzeGameCommand created
      │
      ▼
MediatR dispatches to handler
      │
      ▼
Handler calls IChessEngine (Stockfish)
      │
      ▼
Engine analyzes each position
      │
      ▼
IAIAnalysisService generates explanations
      │
      ▼
Weaknesses detected and stored
      │
      ▼
Results returned to user via SignalR
```

### Training Plan Generation Flow

```
User sets target Elo
      │
      ▼
GenerateTrainingPlanCommand
      │
      ▼
AI builds player profile
      │
      ▼
Weaknesses analyzed
      │
      ▼
Personalized exercises generated
      │
      ▼
Daily schedule created
      │
      ▼
Goals set (weekly/monthly)
      │
      ▼
Plan saved and displayed
```

## Key Design Patterns

### 1. CQRS (Command Query Responsibility Segregation)
- Commands for write operations (AnalyzeGame, CreateTrainingPlan)
- Queries for read operations (GetPlayerProfile, GetPuzzles)
- Separate optimization paths for reads and writes

### 2. Repository Pattern
- Abstract data access behind interfaces
- Enable unit testing with mocks
- Support multiple data stores (PostgreSQL, Redis, SQLite)

### 3. Strategy Pattern
- Different analysis strategies (Stockfish, Leela, Hybrid)
- Pluggable explanation engines
- Configurable puzzle generation algorithms

### 4. Observer Pattern
- Real-time notifications via SignalR
- Progress tracking events
- Achievement unlocks

### 5. Factory Pattern
- Opponent simulation creation
- Puzzle generation based on weakness type
- Dynamic training session creation

## Database Schema

### Core Tables

```sql
-- Players table
CREATE TABLE players (
    id UUID PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    current_elo INTEGER DEFAULT 1500,
    target_elo INTEGER,
    skill_level INTEGER,
    -- Psychological metrics
    aggressiveness INTEGER,
    defensive_skill INTEGER,
    risk_tolerance INTEGER,
    -- Statistics
    games_played INTEGER DEFAULT 0,
    blunder_rate DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Games table
CREATE TABLE games (
    id UUID PRIMARY KEY,
    player_id UUID REFERENCES players(id),
    pgn TEXT NOT NULL,
    fen_start TEXT,
    fen_end TEXT,
    result VARCHAR(10),
    opponent_name VARCHAR(100),
    opponent_elo INTEGER,
    opening_eco VARCHAR(10),
    opening_name VARCHAR(100),
    accuracy DECIMAL(5,2),
    blunders INTEGER,
    mistakes INTEGER,
    played_date TIMESTAMP,
    analyzed_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Detected weaknesses
CREATE TABLE weaknesses (
    id UUID PRIMARY KEY,
    player_id UUID REFERENCES players(id),
    weakness_type VARCHAR(50) NOT NULL,
    severity INTEGER CHECK (severity BETWEEN 1 AND 10),
    occurrence_count INTEGER DEFAULT 1,
    first_detected TIMESTAMP DEFAULT NOW(),
    last_detected TIMESTAMP DEFAULT NOW(),
    is_improving BOOLEAN DEFAULT FALSE
);

-- Training plans
CREATE TABLE training_plans (
    id UUID PRIMARY KEY,
    player_id UUID REFERENCES players(id),
    start_elo INTEGER,
    target_elo INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(20),
    progress_percentage DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Puzzles with spaced repetition
CREATE TABLE puzzles (
    id UUID PRIMARY KEY,
    fen TEXT NOT NULL,
    solution_moves TEXT[],
    difficulty VARCHAR(20),
    themes TEXT[],
    rating INTEGER,
    -- Spaced repetition data
    sr_status VARCHAR(20) DEFAULT 'new',
    sr_interval INTEGER DEFAULT 0,
    sr_ease_factor DECIMAL(3,1) DEFAULT 2.5,
    sr_next_review DATE,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Player puzzle progress
CREATE TABLE player_puzzle_progress (
    player_id UUID REFERENCES players(id),
    puzzle_id UUID REFERENCES puzzles(id),
    status VARCHAR(20),
    attempts INTEGER DEFAULT 0,
    correct_attempts INTEGER DEFAULT 0,
    last_attempted TIMESTAMP,
    PRIMARY KEY (player_id, puzzle_id)
);
```

## Caching Strategy

### Redis Cache Keys

```
player:{id}:profile          - Player profile (TTL: 1 hour)
player:{id}:weaknesses       - Detected weaknesses (TTL: 30 min)
player:{id}:puzzles:due      - Due puzzles for review (TTL: 5 min)
game:{id}:analysis           - Game analysis results (TTL: 24 hours)
puzzle:{id}                  - Puzzle data (TTL: 1 week)
opening:{eco}                - Opening information (TTL: 1 month)
leaderboard:daily            - Daily leaderboard (TTL: 1 hour)
```

### Cache Invalidation

- Player profile: Invalidate on game analysis completion
- Weaknesses: Invalidate when new weakness detected
- Puzzles: Invalidate after puzzle attempt
- Leaderboards: Refresh every hour

## Security Considerations

### Authentication
- JWT tokens for API authentication
- Refresh token rotation
- OAuth2 integration (Chess.com, Lichess)

### Authorization
- Role-based access control (Player, Coach, Admin)
- Resource-level permissions
- Rate limiting per user tier

### Data Protection
- Encryption at rest (PostgreSQL TDE)
- Encryption in transit (TLS 1.3)
- GDPR compliance for EU users
- Data retention policies

## Scalability

### Horizontal Scaling
- Stateless API servers behind load balancer
- Redis cluster for distributed caching
- PostgreSQL read replicas
- Kubernetes auto-scaling

### Performance Optimization
- Connection pooling (Npgsql, StackExchange.Redis)
- Async/await throughout
- Batch operations for bulk imports
- GPU acceleration for AI inference

## Monitoring & Observability

### Metrics (Prometheus)
- Request latency (p50, p95, p99)
- Error rates by endpoint
- Cache hit/miss ratios
- AI service response times
- Database query performance

### Logging (Serilog + ELK)
- Structured logging
- Correlation IDs for request tracing
- Log levels: Debug, Information, Warning, Error

### Tracing (OpenTelemetry)
- Distributed tracing across services
- Span collection for complex operations
- Integration with Jaeger/Zipkin

## Deployment

### Development
```bash
docker-compose up -d
```

### Production (Kubernetes)
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: chessmind-api
spec:
  replicas: 3
  selector:
    matchLabels:
      app: chessmind-api
  template:
    spec:
      containers:
      - name: api
        image: chessmind/api:latest
        resources:
          requests:
            memory: "256Mi"
            cpu: "250m"
          limits:
            memory: "512Mi"
            cpu: "500m"
```

This architecture supports the goal of analyzing 100,000 games in minutes while supporting millions of users with sub-second response times.
