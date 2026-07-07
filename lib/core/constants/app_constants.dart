/// Application-wide constants for ChessMind AI
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'ChessMind AI';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userPreferencesKey = 'user_preferences';
  static const String themeModeKey = 'theme_mode';
  
  // API Endpoints (Mocked)
  static const String baseUrl = 'https://api.chessmind.ai';
  static const String websocketUrl = 'wss://ws.chessmind.ai';
  
  // Timeouts
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Elo Ranges
  static const int beginnerMax = 800;
  static const int intermediateMin = 800;
  static const int intermediateMax = 1600;
  static const int advancedMin = 1600;
  static const int expertMin = 2000;
  static const int masterMin = 2200;
  
  // Training
  static const int dailyPuzzles = 5;
  static const int puzzleRushTime = 180; // seconds
  static const int maxAnalysisDepth = 20;
  
  // Cache
  static const int cacheDuration = 3600; // seconds
  
  // Animation Durations
  static const int fastAnimation = 200; // ms
  static const int normalAnimation = 300; // ms
  static const int slowAnimation = 500; // ms
  
  // Board Settings
  static const double boardAspectRatio = 1.0;
  static const int minBoardSize = 200;
  static const int maxBoardSize = 800;
  static const double defaultBoardSize = 400;
  
  // Analysis
  static const double evaluationThreshold = 0.5;
  static const double mistakeThreshold = 1.0;
  static const double blunderThreshold = 2.0;
  
  // Subscription Plans
  static const String freePlan = 'free';
  static const String premiumPlan = 'premium';
  static const String proPlan = 'pro';
  
  // Social
  static const int maxMessageLength = 500;
  static const int maxCommentLength = 1000;
  
  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
  
  // Feature Flags
  static const bool enableVoiceChat = true;
  static const bool enableBlindfoldMode = true;
  static const bool enableCloudAnalysis = true;
}

/// Rating categories
enum RatingCategory {
  beginner,
  intermediate,
  advanced,
  expert,
  master,
  grandmaster,
}

extension RatingCategoryExtension on int {
  RatingCategory get category {
    if (this < AppConstants.beginnerMax) return RatingCategory.beginner;
    if (this < AppConstants.intermediateMax) return RatingCategory.intermediate;
    if (this < AppConstants.expertMin) return RatingCategory.advanced;
    if (this < AppConstants.masterMin) return RatingCategory.expert;
    if (this < 2400) return RatingCategory.master;
    return RatingCategory.grandmaster;
  }
  
  String get categoryName {
    switch (category) {
      case RatingCategory.beginner:
        return 'Beginner';
      case RatingCategory.intermediate:
        return 'Intermediate';
      case RatingCategory.advanced:
        return 'Advanced';
      case RatingCategory.expert:
        return 'Expert';
      case RatingCategory.master:
        return 'Master';
      case RatingCategory.grandmaster:
        return 'Grandmaster';
    }
  }
}
