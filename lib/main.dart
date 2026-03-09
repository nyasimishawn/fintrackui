import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/services/api/api_service.dart';
import 'package:fintrack/src/services/api/auth_service.dart';
import 'package:fintrack/src/services/storage/secure_storage.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';
import 'package:fintrack/src/pages/auth/AuthViewModel.dart';
import 'package:fintrack/src/pages/budgets/BudgetViewModel.dart';
import 'package:fintrack/src/pages/categories/CategoryViewModel.dart';
import 'package:fintrack/src/pages/goals/GoalViewModel.dart';
import 'package:fintrack/src/pages/accounts/AccountViewModel.dart';
import 'package:fintrack/src/pages/transactions/TransactionViewModel.dart';
import 'package:fintrack/src/config/app_config.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/services/navigation/route_generator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  final secureStorage = SecureStorage();
  final apiService = ApiService();
  final authService = AuthService();

  // Initialize API service - using correct property names from AppConfig
  apiService.init(
    baseUrl: '${AppConfig.baseUrl}${AppConfig.apiVersion}', // Combine baseUrl and apiVersion
    connectTimeout: AppConfig.connectTimeout, // Now this works
    receiveTimeout: AppConfig.receiveTimeout, // Now this works
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => AccountViewModel()),
        ChangeNotifierProvider(create: (_) => TransactionViewModel()),
        ChangeNotifierProvider(create: (_) => BudgetViewModel()),
        ChangeNotifierProvider(create: (_) => GoalViewModel()),
        ChangeNotifierProvider(create: (_) => CategoryViewModel()),
      ],
      child: MaterialApp(
        title: AppConfig.appName, // Use appName from config
        debugShowCheckedModeBanner: AppConfig.debugMode, // Use debugMode instead of showDebugBanner
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        navigatorKey: NavigationService().navigatorKey,
        initialRoute: Routes.splash,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}