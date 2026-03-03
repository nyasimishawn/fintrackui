import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

extension ContextExtensions on BuildContext {
  // Theme shortcuts
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // MediaQuery shortcuts
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;
  double get statusBarHeight => mediaQuery.padding.top;
  double get bottomPadding => mediaQuery.padding.bottom;
  double get safeAreaTop => mediaQuery.padding.top;
  double get safeAreaBottom => mediaQuery.padding.bottom;
  double get safeAreaLeft => mediaQuery.padding.left;
  double get safeAreaRight => mediaQuery.padding.right;

  // Responsive helpers
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 900;
  bool get isDesktop => screenWidth >= 900;
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;

  // Navigation shortcuts
  NavigatorState get navigator => Navigator.of(this);
  void pop<T>([T? result]) => navigator.pop<T>(result);

  Future<T?> push<T>(Route<T> route) => navigator.push<T>(route);

  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) =>
      navigator.pushNamed<T>(routeName, arguments: arguments);

  Future<T?> pushReplacementNamed<T, TO extends Object?>(
      String routeName, {
        Object? arguments,
        TO? result,
      }) =>
      navigator.pushReplacementNamed<T, TO>(
        routeName,
        arguments: arguments,
        result: result,
      );

  Future<T?> pushAndRemoveUntil<T>(
      Route<T> newRoute,
      bool Function(Route<dynamic>) predicate,
      ) =>
      navigator.pushAndRemoveUntil<T>(newRoute, predicate);

  // Focus management
  void unfocus() {
    final currentFocus = FocusScope.of(this);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  void requestFocus(FocusNode focusNode) {
    FocusScope.of(this).requestFocus(focusNode);
  }

  // Scaffold helpers
  ScaffoldState get scaffold => Scaffold.of(this);
  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  void showSnackBar(
      String message, {
        Duration duration = const Duration(seconds: 4),
        SnackBarAction? action,
        Color? backgroundColor,
        double? elevation,
      }) {
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
        backgroundColor: backgroundColor,
        elevation: elevation,
      ),
    );
  }

  void showErrorSnackBar(String message) {
    showSnackBar(
      message,
      backgroundColor: AppColors.error,
      duration: const Duration(seconds: 5),
    );
  }

  void showSuccessSnackBar(String message) {
    showSnackBar(
      message,
      backgroundColor: AppColors.success,
      duration: const Duration(seconds: 3),
    );
  }

  void showWarningSnackBar(String message) {
    showSnackBar(
      message,
      backgroundColor: AppColors.warning,
      duration: const Duration(seconds: 4),
    );
  }

  void hideCurrentSnackBar() {
    scaffoldMessenger.hideCurrentSnackBar();
  }

  void removeCurrentSnackBar() {
    scaffoldMessenger.removeCurrentSnackBar();
  }

  // Dialog helpers
  Future<T?> showAppDialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor,
    bool useSafeArea = true,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
  }) {
    return showDialog<T>(
      context: this,
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      useSafeArea: useSafeArea,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
    );
  }

  Future<T?> showAppBottomSheet<T>({
    required WidgetBuilder builder,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    bool enableDrag = true,
    bool isDismissible = true,
    bool useRootNavigator = false,
    bool isScrollControlled = false,
    RouteSettings? routeSettings,
  }) {
    return showModalBottomSheet<T>(
      context: this,
      builder: builder,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      routeSettings: routeSettings,
    );
  }

  // Localization shortcuts
  String get currentLanguage => Localizations.localeOf(this).languageCode;

  // Text scale factor
  double get textScaleFactor => mediaQuery.textScaleFactor;

  // Brightness
  Brightness get platformBrightness => mediaQuery.platformBrightness;
  bool get isDarkMode => platformBrightness == Brightness.dark;
  bool get isLightMode => platformBrightness == Brightness.light;

  // Platform
  TargetPlatform get platform => Theme.of(this).platform;
  bool get isAndroid => platform == TargetPlatform.android;
  bool get isIOS => platform == TargetPlatform.iOS;

  // Safe area insets
  EdgeInsets get safeAreaInsets => mediaQuery.padding;

  // Device pixel ratio
  double get devicePixelRatio => mediaQuery.devicePixelRatio;

  // Check if keyboard is visible
  bool get isKeyboardVisible => mediaQuery.viewInsets.bottom > 0;

  // Keyboard height
  double get keyboardHeight => mediaQuery.viewInsets.bottom;

  // Check if device is in accessibility mode
  bool get isAccessibilityMode => mediaQuery.accessibleNavigation;

  // Check if bold text is enabled
  bool get isBoldTextEnabled => mediaQuery.boldText;

  // Check if invert colors is enabled
  bool get isInvertColorsEnabled => mediaQuery.invertColors;

  // Check if high contrast is enabled
  bool get isHighContrastEnabled => mediaQuery.highContrast;

  // Check if disable animations is enabled
  bool get isDisableAnimationsEnabled => mediaQuery.disableAnimations;

  // Get current route name
  String? get currentRoute {
    final route = ModalRoute.of(this);
    return route?.settings.name;
  }

  // Get route arguments
  dynamic get routeArguments {
    final route = ModalRoute.of(this);
    return route?.settings.arguments;
  }

  // Check if current route is active
  bool isRouteActive(String routeName) {
    final current = currentRoute;
    return current == routeName;
  }

  // Show loading indicator
  void showLoading({String message = 'Loading...'}) {
    showAppDialog(
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Text(message),
          ],
        ),
      ),
    );
  }

  // Hide loading indicator
  void hideLoading() {
    navigator.pop();
  }
}
