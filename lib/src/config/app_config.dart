class AppConfig {
  // App Information
  static const String appName = 'FinTrack';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Personal Finance Tracker';

  // API Configuration
  static const String baseUrl = 'http://localhost:8050';
  static const String apiVersion = '/api/v1';
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Currency & Financial Settings
  static const String defaultCurrency = 'USD';
  static const int decimalPlaces = 2;
  static const String currencySymbol = '\$';

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String displayTimeFormat = 'HH:mm';

  // Validation Limits
  static const int maxEmailLength = 255;
  static const int maxNameLength = 100;
  static const int maxDescriptionLength = 500;
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 100;
  static const double maxTransactionAmount = 1000000000.0; // 1 billion

  // File Upload Limits
  static const int maxFileSize = 10485760; // 10MB in bytes
  static const List<String> allowedFileTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'application/pdf',
  ];

  // Cache Settings
  static const int cacheTimeout = 300; // 5 minutes in seconds
  static const int authTokenRefreshThreshold = 300000; // 5 minutes in milliseconds

  // Feature Flags
  static const bool enableBiometricAuth = true;
  static const bool enableDarkMode = true;
  static const bool enableOfflineMode = true;
  static const bool enableNotifications = true;
  static const bool enableSync = true;

  // Notification Settings
  static const int budgetAlertThreshold = 80; // percentage
  static const int goalReminderDays = 7; // days before goal target date

  // Debug Settings
  static const bool debugMode = true;
  static const bool logApiCalls = true;
  static const bool logDatabaseOperations = false;
}

class BuildConfig {
  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  static bool get isProduction => environment == 'production';
  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';
}