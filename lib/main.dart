import 'package:flutter/material.dart';
import 'package:fintrack/src/app.dart';
import 'package:fintrack/src/config/app_config.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/services/storage/local_storage.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await _initializeServices();

  // Run the app
  runApp(const FinTrackApp());
}

Future<void> _initializeServices() async {
  try {
    // Initialize storage services
    await LocalStorage().init();
    await SecureStorage().init();

    // Initialize API services
    ApiService().init(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
    );

    AuthService().init();

    // Additional service initializations can go here
    print('🎯 FinTrack Services Initialized Successfully');
    print('📱 App Version: ${AppConfig.appVersion}');
    print('🌐 Environment: ${BuildConfig.environment}');
    print('🔗 API Base URL: ${AppConfig.baseUrl}');

  } catch (error) {
    print('❌ Error initializing services: $error');
    // You might want to handle initialization errors more gracefully
    // For example, show an error screen or retry logic
  }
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