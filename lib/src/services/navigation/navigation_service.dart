import 'package:flutter/material.dart';
import 'package:fintrack/src/config/routes.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // Get current context
  BuildContext? get context => navigatorKey.currentContext;

  // Get current state
  NavigatorState? get state => navigatorKey.currentState;

  // Push named route
  Future<T?> pushNamed<T>(
      String routeName, {
        Object? arguments,
      }) {
    if (state == null) {
      throw Exception('NavigationService not initialized');
    }
    return state!.pushNamed<T>(routeName, arguments: arguments);
  }

  // Push named route and remove until
  Future<T?> pushNamedAndRemoveUntil<T>(
      String routeName, {
        Object? arguments,
        bool Function(Route<dynamic>)? predicate,
      }) {
    if (state == null) {
      throw Exception('NavigationService not initialized');
    }
    return state!.pushNamedAndRemoveUntil<T>(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  // Push replacement named route
  Future<T?> pushReplacementNamed<T>(
      String routeName, {
        Object? arguments,
        T? result,
      }) {
    if (state == null) {
      throw Exception('NavigationService not initialized');
    }
    return state!.pushReplacementNamed<T, T?>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  // Pop current route
  void pop<T>([T? result]) {
    if (state == null) {
      throw Exception('NavigationService not initialized');
    }
    state!.pop<T>(result);
  }

  // Pop until named route
  void popUntil(String routeName) {
    if (state == null) {
      throw Exception('NavigationService not initialized');
    }
    state!.popUntil(ModalRoute.withName(routeName));
  }

  // Check if can pop
  bool canPop() {
    if (state == null) {
      return false;
    }
    return state!.canPop();
  }

  // Navigate to home and clear stack
  void goToHome() {
    pushNamedAndRemoveUntil(Routes.dashboard);
  }

  // Navigate to login and clear stack
  void goToLogin() {
    pushNamedAndRemoveUntil(Routes.login);
  }

  // Navigate to splash and clear stack
  void goToSplash() {
    pushNamedAndRemoveUntil(Routes.splash);
  }

  // Show dialog
  Future<T?> showDialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor,
    String? barrierLabel,
    bool useSafeArea = true,
    bool useRootNavigator = true,
    RouteSettings? routeSettings, required BuildContext context,
  }) {
    if (context == null) {
      throw Exception('NavigationService not initialized');
    }
    return showDialog<T>(
      context: context!,
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      useSafeArea: useSafeArea,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
    );
  }

  // Show bottom sheet
  Future<T?> showBottomSheet<T>({
    required WidgetBuilder builder,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    AnimationController? transitionAnimationController,
    bool enableDrag = true,
    bool isDismissible = true,
    bool useRootNavigator = false,
    bool isScrollControlled = false,
    RouteSettings? routeSettings,
  }) {
    if (context == null) {
      throw Exception('NavigationService not initialized');
    }
    return showModalBottomSheet<T>(
      context: context!,
      builder: builder,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      transitionAnimationController: transitionAnimationController,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      routeSettings: routeSettings,
    );
  }

  // Show snackbar
  void showSnackBar(
      String message, {
        Duration duration = const Duration(seconds: 4),
        SnackBarAction? action,
        Color? backgroundColor,
        double? elevation,
        EdgeInsetsGeometry? margin,
        EdgeInsetsGeometry? padding,
        double? width,
        ShapeBorder? shape,
        SnackBarBehavior? behavior,
        Animation<double>? animation,
        void Function()? onVisible,
        DismissDirection dismissDirection = DismissDirection.down,
      }) {
    if (context == null) {
      throw Exception('NavigationService not initialized');
    }

    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
        backgroundColor: backgroundColor,
        elevation: elevation,
        margin: margin,
        padding: padding,
        width: width,
        shape: shape,
        behavior: behavior,
        animation: animation,
        onVisible: onVisible,
        dismissDirection: dismissDirection,
      ),
    );
  }

  // Check current route
  String? get currentRoute {
    if (state == null) return null;

    final route = state!.widget.pages.last.name;
    return route;
  }

  GlobalKey<ScaffoldMessengerState>? get scaffoldMessengerKey => null;

  // Check if route exists in stack
  bool isRouteInStack(String routeName) {
    if (state == null) return false;

    return state!.widget.pages.any((page) => page.name == routeName);
  }

  // Get route arguments
  dynamic getRouteArguments() {
    if (context == null) return null;

    final route = ModalRoute.of(context!);
    return route?.settings.arguments;
  }
}