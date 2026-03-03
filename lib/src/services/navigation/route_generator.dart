import 'package:flutter/material.dart';
import 'package:fintrack/src/config/routes.dart';
import 'package:fintrack/src/pages/auth/login_page.dart';
import 'package:fintrack/src/pages/auth/register_page.dart';
import 'package:fintrack/src/pages/auth/forgot_password_page.dart';
import 'package:fintrack/src/pages/auth/reset_password_page.dart';
import 'package:fintrack/src/pages/common/splash_page.dart';
import 'package:fintrack/src/pages/common/onboarding_page.dart';
import 'package:fintrack/src/pages/common/error_page.dart';
import 'package:fintrack/src/pages/dashboard/dashboard_page.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(
          builder: (_) => SplashPage(
            onInitializationComplete: () {
              Navigator.of(_).pushReplacementNamed(Routes.dashboard);
            },
          ),
        );

      case Routes.onboarding:
        return MaterialPageRoute(
          builder: (_) => OnboardingPage(
            onGetStarted: () {
              Navigator.of(_).pushReplacementNamed(Routes.register);
            },
            onSkip: () {
              Navigator.of(_).pushReplacementNamed(Routes.login);
            },
          ),
        );

      case Routes.login:
        return MaterialPageRoute(
          builder: (_) => LoginPage(
            onLogin: (email, password) async {
              Navigator.of(_).pushReplacementNamed(
                Routes.dashboard,
                arguments: {
                  'userName': 'User Name',
                  'userEmail': email,
                },
              );
            },
            onRegister: () {
              Navigator.of(_).pushNamed(Routes.register);
            },
            onForgotPassword: () {
              Navigator.of(_).pushNamed(Routes.forgotPassword);
            },
            isLoading: false,
          ),
        );

      case Routes.register:
        return MaterialPageRoute(
          builder: (_) => RegisterPage(
            onRegister: (firstName, lastName, email, password) async {
              Navigator.of(_).pushReplacementNamed(
                Routes.dashboard,
                arguments: {
                  'userName': '$firstName $lastName',
                  'userEmail': email,
                },
              );
            },
            onLogin: () {
              Navigator.of(_).pushReplacementNamed(Routes.login);
            },
            isLoading: false,
          ),
        );

      case Routes.forgotPassword:
        return MaterialPageRoute(
          builder: (_) => ForgotPasswordPage(
            onResetPassword: (email) async {
              Navigator.of(_).pop();
            },
            onBackToLogin: () {
              Navigator.of(_).pop();
            },
            isLoading: false,
          ),
        );

      case Routes.resetPassword:
        final token = args is String ? args : (args as Map<String, dynamic>?)?['token'] ?? '';
        return MaterialPageRoute(
          builder: (_) => ResetPasswordPage(
            token: token,
            onResetPassword: (token, newPassword) async {
              Navigator.of(_).pushReplacementNamed(Routes.login);
            },
            onBackToLogin: () {
              Navigator.of(_).pushReplacementNamed(Routes.login);
            },
            isLoading: false,
          ),
        );

      case Routes.dashboard:
        final Map<String, dynamic>? userData = args is Map<String, dynamic> ? args : null;
        return MaterialPageRoute(
          builder: (_) => DashboardPage(
            userName: userData?['userName'] ?? 'User',
            userEmail: userData?['userEmail'] ?? 'user@example.com',
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => ErrorPage(
            title: 'Page Not Found',
            message: 'The page you are looking for does not exist.',
            actionText: 'Go Home',
            onAction: () {
              Navigator.of(_).pushReplacementNamed(Routes.dashboard);
            },
          ),
        );
    }
  }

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