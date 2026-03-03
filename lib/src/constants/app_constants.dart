class AppConstants {
  // App Information
  static const String appName = 'FinTrack';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String appPackageName = 'com.zajabow.fintrack';

  // API Configuration
  static const int apiTimeout = 30000; // 30 seconds
  static const int apiRetryAttempts = 3;
  static const int apiCacheDuration = 300; // 5 minutes

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  static const int itemsPerPageOptions = 3;

  // Currency & Financial
  static const String defaultCurrency = 'USD';
  static const String defaultCurrencySymbol = '\$';
  static const int decimalPlaces = 2;
  static const int maxDecimalPlaces = 4;
  static const double maxTransactionAmount = 1000000000.0; // 1 billion

  // Date & Time
  static const int daysInWeek = 7;
  static const int monthsInYear = 12;
  static const int weeksInMonth = 4;
  static const int maxYearsBack = 10;
  static const int maxYearsForward = 10;

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd'; // For API and storage
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss'; // For API and storage
  static const String displayDateFormat = 'MMM dd, yyyy'; // For UI display
  static const String displayTimeFormat = 'HH:mm'; // For time display
  static const String displayDateTimeFormat = 'MMM dd, yyyy HH:mm'; // Full datetime for display
  static const String monthYearFormat = 'MMMM yyyy'; // For month-year displays
  static const String shortDateFormat = 'MM/dd/yyyy'; // Short date format
  static const String apiDateFormat = 'yyyy-MM-dd'; // ISO format for APIs

  // Validation Limits
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 100;
  static const int maxEmailLength = 255;
  static const int maxNameLength = 100;
  static const int maxDescriptionLength = 500;
  static const int maxNotesLength = 1000;
  static const int maxSearchQueryLength = 100;

  // File Upload
  static const int maxFileSize = 10485760; // 10MB
  static const int maxImageSize = 2097152; // 2MB
  static const int maxAttachmentCount = 5;

  // Cache Settings
  static const int cacheTimeoutShort = 60; // 1 minute
  static const int cacheTimeoutMedium = 300; // 5 minutes
  static const int cacheTimeoutLong = 1800; // 30 minutes
  static const int cacheTimeoutDay = 86400; // 24 hours

  // Security
  static const int pinLength = 6;
  static const int biometricAuthTimeout = 300; // 5 minutes
  static const int sessionTimeout = 1800; // 30 minutes

  // Notifications
  static const int budgetAlertThreshold = 80; // percentage
  static const int goalReminderDays = 7; // days before target
  static const int maxNotificationRetention = 30; // days

  // Performance
  static const int debounceDelay = 300; // milliseconds
  static const int throttleDelay = 1000; // milliseconds
  static const int animationDuration = 300; // milliseconds
  static const int splashDelay = 2000; // milliseconds

  // Feature Flags
  static const bool enableBiometricAuth = true;
  static const bool enableDarkMode = true;
  static const bool enableOfflineMode = true;
  static const bool enableSync = true;
  static const bool enableBackup = true;
  static const bool enableExport = true;
  static const bool enableImport = true;
  static const bool enableNotifications = true;
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;

  // Debug & Development
  static const bool isDebug = true;
  static const bool logNetworkRequests = true;
  static const bool logDatabaseOperations = false;
  static const bool showPerformanceOverlay = false;
  static const bool showSemanticsDebugger = false;

  // Localization
  static const String defaultLanguage = 'en';
  static const String defaultCountry = 'US';
  static const List<String> supportedLanguages = ['en', 'es', 'fr', 'de'];

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String themeModeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String currencyKey = 'currency';
  static const String firstLaunchKey = 'first_launch';
  static const String biometricEnabledKey = 'biometric_enabled';

  // Database
  static const String databaseName = 'fintrack.db';
  static const int databaseVersion = 1;

  // Network
  static const int maxRedirects = 5;
  static const int receiveDataTimeout = 15000; // 15 seconds
  static const int sendTimeout = 15000; // 15 seconds
}

class BuildConstants {
  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  static bool get isProduction => environment == 'production';
  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';

  static const String buildName = String.fromEnvironment(
    'BUILD_NAME',
    defaultValue: 'Development',
  );

  static const String buildDate = String.fromEnvironment(
    'BUILD_DATE',
    defaultValue: 'Unknown',
  );
}

class FinancialConstants {
  // Budget Constants
  static const double minBudgetAmount = 0.01;
  static const double maxBudgetAmount = 10000000.0;
  static const int minBudgetDuration = 1; // day
  static const int maxBudgetDuration = 365; // days

  // Goal Constants
  static const double minGoalAmount = 0.01;
  static const double maxGoalAmount = 10000000.0;
  static const int minGoalDuration = 1; // day
  static const int maxGoalDuration = 3650; // days (10 years)

  // Transaction Constants
  static const double minTransactionAmount = 0.01;
  static const int maxTransactionsPerPage = 50;
  static const int recentTransactionsCount = 10;

  // Account Constants
  static const double minAccountBalance = -1000000.0;
  static const double maxAccountBalance = 1000000000.0;
  static const int maxAccountsPerUser = 50;

  // Category Constants
  static const int maxUserCategories = 100;
  static const int maxSystemCategories = 50;
}

class LayoutConstants {
  // Screen Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  // Container Widths
  static const double maxContainerWidth = 1200;
  static const double mediumContainerWidth = 800;
  static const double smallContainerWidth = 600;

  // Aspect Ratios
  static const double cardAspectRatio = 16 / 9;
  static const double chartAspectRatio = 16 / 9;
  static const double imageAspectRatio = 4 / 3;
}