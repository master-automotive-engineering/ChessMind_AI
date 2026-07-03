# ChessMind AI - Flutter Frontend

A world-class AI chess coaching platform frontend built with Flutter.

## Architecture

This project follows Clean Architecture principles:

```
lib/
├── core/                    # Core utilities, theme, router, extensions
│   ├── config/
│   ├── theme/
│   ├── constants/
│   ├── router/
│   ├── extensions/
│   ├── widgets/
│   └── services/
├── features/                # Feature modules
│   ├── dashboard/
│   │   ├── presentation/   # UI layer (pages, widgets)
│   │   ├── application/    # State management (providers)
│   │   ├── domain/         # Business logic (models, repositories)
│   │   └── infrastructure/ # Data sources (mocked)
│   ├── analysis/
│   ├── coach/
│   ├── training/
│   └── ... (other features)
└── shared/                  # Shared utilities
```

## Tech Stack

- **Flutter**: 3.x+
- **Dart**: 3.x+
- **State Management**: Riverpod
- **Routing**: GoRouter
- **Code Generation**: Freezed, Json Serializable
- **UI**: Material 3, Responsive Framework
- **Chess**: dartchess, chessground

## Features Implemented

### Dashboard (`/dashboard`)
- Current Elo display with progress tracking
- Target Elo visualization
- Training streak counter
- Stats cards (Tactical Rating, Endgame Rating, Visualization, Streak)
- Daily tasks with completion tracking
- Weakness radar chart
- Recent games list with accuracy
- AI Coach personalized lesson recommendations
- Pull-to-refresh functionality
- Responsive layout (Mobile/Tablet/Desktop)
- Shimmer loading states

### Navigation
- Adaptive navigation (Bottom bar for mobile, Navigation rail for tablet/desktop)
- Shell route architecture
- Deep linking support ready

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Run code generation:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Run the app:
```bash
flutter run
```

## Design Principles

- **Material 3**: Modern design language
- **Chess-inspired colors**: Gold accent, dark surfaces
- **Glassmorphism**: Subtle transparency effects
- **Responsive**: Adapts to mobile, tablet, and desktop
- **60 FPS animations**: Smooth transitions
- **Dark mode first**: Optimized for extended use

## Project Structure per Feature

Each feature follows this structure:

```
feature_name/
├── presentation/
│   ├── pages/          # Full-screen widgets
│   ├── widgets/        # Reusable components
│   └── controllers/    # View controllers (if needed)
├── application/
│   └── providers/      # Riverpod state management
├── domain/
│   ├── models/         # Business entities
│   └── repositories/   # Repository interfaces
└── infrastructure/
    └── repository_impl.dart  # Mock implementations
```

## Key Components

### Theme
- `ChessMindColors`: Custom color palette
- `ChessMindTheme`: Material 3 theme configuration

### Router
- `AppRouter`: GoRouter configuration with adaptive navigation shell

### State Management
- Riverpod providers for each feature
- Selectors for derived state
- Notifiers for business logic

## Future Features to Implement

- AI Coach chat interface
- Game analysis board with engine
- Opening trainer with tree view
- Tactics puzzle system
- Endgame practice modules
- Blindfold training
- Profile with achievements
- Settings and preferences
- Community features
- Leaderboards

## Notes

- Backend is mocked - no Firebase or API integration
- Repository pattern used for easy backend integration later
- Dependency injection ready with get_it/injectable
- All business logic separated from UI
- Production-quality code following best practices
