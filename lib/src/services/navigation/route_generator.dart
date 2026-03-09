import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/pages/auth/login_page.dart';
import 'package:fintrack/src/pages/auth/register_page.dart';
import 'package:fintrack/src/pages/auth/forgot_password_page.dart';
import 'package:fintrack/src/pages/auth/reset_password_page.dart';
import 'package:fintrack/src/pages/common/splash_page.dart';
import 'package:fintrack/src/pages/common/onboarding_page.dart';
import 'package:fintrack/src/pages/common/error_page.dart';
import 'package:fintrack/src/pages/dashboard/dashboard_page.dart';
import 'package:fintrack/src/pages/transactions/transactions_page.dart';
import 'package:fintrack/src/pages/transactions/add_transaction_page.dart';
import 'package:fintrack/src/pages/transactions/transaction_detail_page.dart';
import 'package:fintrack/src/pages/transactions/edit_transaction_page.dart';
import 'package:fintrack/src/pages/budgets/budgets_page.dart';
import 'package:fintrack/src/pages/budgets/add_budget_page.dart';
import 'package:fintrack/src/pages/budgets/budget_detail_page.dart';
import 'package:fintrack/src/pages/budgets/edit_budget_page.dart';
import 'package:fintrack/src/pages/accounts/accounts_page.dart';
import 'package:fintrack/src/pages/accounts/add_account_page.dart';
import 'package:fintrack/src/pages/accounts/account_detail_page.dart';
import 'package:fintrack/src/pages/accounts/edit_account_page.dart';
import 'package:fintrack/src/pages/goals/goals_page.dart';
import 'package:fintrack/src/pages/goals/add_goal_page.dart';
import 'package:fintrack/src/pages/goals/goal_detail_page.dart';
import 'package:fintrack/src/pages/goals/edit_goal_page.dart';
import 'package:fintrack/src/pages/categories/categories_page.dart';
import 'package:fintrack/src/pages/categories/add_category_page.dart';
import 'package:fintrack/src/pages/categories/edit_category_page.dart';
import 'package:fintrack/src/pages/reports/reports_page.dart';
import 'package:fintrack/src/providers/auth_provider.dart';
import 'package:fintrack/src/services/navigation/navigation_service.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;
    final navigationService = NavigationService();

    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(
          builder: (context) => const SplashPage(), // No parameters needed
        );

      case Routes.onboarding:
        return MaterialPageRoute(
          builder: (context) => OnboardingPage(
            onGetStarted: () {
              navigationService.pushReplacementNamed(Routes.login);
            },
            onSkip: () {
              navigationService.pushReplacementNamed(Routes.login);
            },
          ),
        );

      case Routes.login:
        return MaterialPageRoute(
          builder: (context) => const LoginPage(), // No parameters needed
        );

      case Routes.register:
        return MaterialPageRoute(
          builder: (context) => const RegisterPage(), // No parameters needed
        );

      case Routes.forgotPassword:
        return MaterialPageRoute(
          builder: (context) => ForgotPasswordPage(
            onSubmit: (email) {
              Provider.of<AuthProvider>(context, listen: false).forgotPassword(email);
            },
            isLoading: false,
          ),
        );

      case Routes.resetPassword:
        final token = args is String ? args : '';
        return MaterialPageRoute(
          builder: (context) => ResetPasswordPage(
            token: token,
            onResetPassword: (token, newPassword) {
              Provider.of<AuthProvider>(context, listen: false).resetPassword(token, newPassword);
            },
            onBackToLogin: () { // Add this required parameter
              navigationService.pop();
            },
            isLoading: false,
          ),
        );

      case Routes.dashboard:
        final userData = args is Map<String, dynamic> ? args : null;
        return MaterialPageRoute(
          builder: (context) => DashboardPage(
            userName: userData?['userName'] ?? 'User',
            userEmail: userData?['userEmail'] ?? '',
          ),
        );

      case Routes.transactions:
        return MaterialPageRoute(
          builder: (context) => const TransactionsPage(),
        );

      case Routes.addTransaction:
        return MaterialPageRoute(
          builder: (context) => const AddTransactionPage(),
        );

      case Routes.transactionDetail:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => TransactionDetailPage(transactionId: id),
        );

      case Routes.editTransaction:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => EditTransactionPage(transactionId: id),
        );

      case Routes.accounts:
        return MaterialPageRoute(
          builder: (context) => const AccountsPage(),
        );

      case Routes.addAccount:
        return MaterialPageRoute(
          builder: (context) => const AddAccountPage(),
        );

      case Routes.accountDetail:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => AccountDetailPage(accountId: id),
        );

      case Routes.editAccount:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => EditAccountPage(accountId: id),
        );

      case Routes.budgets:
        return MaterialPageRoute(
          builder: (context) => const BudgetsPage(),
        );

      case Routes.addBudget:
        return MaterialPageRoute(
          builder: (context) => const AddBudgetPage(), // No parameters needed
        );

      case Routes.budgetDetail:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => BudgetDetailPage(budgetId: id),
        );

      case Routes.editBudget:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => EditBudgetPage(budgetId: id),
        );

      case Routes.goals:
        return MaterialPageRoute(
          builder: (context) => const GoalsPage(),
        );

      case Routes.addGoal:
        return MaterialPageRoute(
          builder: (context) => const AddGoalPage(),
        );

      case Routes.goalDetail:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => GoalDetailPage(goalId: id),
        );

      case Routes.editGoal:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => EditGoalPage(goalId: id),
        );

      case Routes.categories:
        return MaterialPageRoute(
          builder: (context) => const CategoriesPage(),
        );

      case Routes.addCategory:
        return MaterialPageRoute(
          builder: (context) => const AddCategoryPage(),
        );

      case Routes.editCategory:
        final id = args is int ? args : 0;
        return MaterialPageRoute(
          builder: (context) => EditCategoryPage(categoryId: id),
        );

      case Routes.reports:
        return MaterialPageRoute(
          builder: (context) => const ReportsPage(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => ErrorPage(
            title: 'Page Not Found',
            message: 'The page you are looking for does not exist.',
            actionText: 'Go Home',
            onAction: () {
              NavigationService().pushReplacementNamed(Routes.dashboard);
            },
          ),
        );
    }
  }

  // Animation routes (keep these as they are)
  static Route<dynamic> generateFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Route<dynamic> generateSlideRoute(Widget page, {bool fromRight = true}) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Route<dynamic> generateScaleRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.fastOutSlowIn,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  // Auth check methods
  static bool requiresAuth(String routeName) {
    final publicRoutes = [
      Routes.splash,
      Routes.onboarding,
      Routes.login,
      Routes.register,
      Routes.forgotPassword,
      Routes.resetPassword,
    ];

    return !publicRoutes.contains(routeName);
  }

  static bool isAuthRoute(String routeName) {
    final authRoutes = [
      Routes.login,
      Routes.register,
      Routes.forgotPassword,
      Routes.resetPassword,
    ];

    return authRoutes.contains(routeName);
  }

  // Utility methods
  static String getRouteName(String path) {
    final uri = Uri.parse(path);
    return uri.path;
  }

  static Map<String, String> extractParameters(String path) {
    final uri = Uri.parse(path);
    final params = <String, String>{};

    uri.queryParameters.forEach((key, value) {
      params[key] = value;
    });

    return params;
  }
}