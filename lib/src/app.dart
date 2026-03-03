import 'package:flutter/material.dart';
import 'package:fintrack/src/themes//app_theme.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/services/navigation/route_generator.dart';

class FinTrackApp extends StatefulWidget {
  const FinTrackApp({super.key});

  @override
  State<FinTrackApp> createState() => _FinTrackAppState();
}

class _FinTrackAppState extends State<FinTrackApp> {
  final _navigationService = NavigationService();
  final _secureStorage = SecureStorage();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App Configuration
      title: 'FinTrack',
      debugShowCheckedModeBanner: false,

      // Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // Navigation Configuration
      navigatorKey: _navigationService.navigatorKey,
      initialRoute: Routes.splash,
      onGenerateRoute: RouteGenerator.generateRoute,

      // UI Configuration
      scaffoldMessengerKey: _navigationService.scaffoldMessengerKey,

      // Build Configuration
      builder: (context, child) {
        return GestureDetector(
          onTap: () {
            // Hide keyboard when tapping outside of text fields
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
              currentFocus.focusedChild?.unfocus();
            }
          },
          child: child,
        );
      },
    );
  }

  @override
  void dispose() {
    // Clean up resources if needed
    super.dispose();
  }
}// TODO Implement this library.