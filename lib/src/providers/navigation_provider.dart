import 'package:flutter/foundation.dart';

class NavigationProvider with ChangeNotifier {
  // State
  int _currentBottomNavIndex = 0;
  String _currentRoute = '/';
  List<String> _routeHistory = [];
  Map<String, dynamic> _routeParams = {};

  // Getters
  int get currentBottomNavIndex => _currentBottomNavIndex;
  String get currentRoute => _currentRoute;
  List<String> get routeHistory => List.unmodifiable(_routeHistory);
  Map<String, dynamic> get routeParams => Map.unmodifiable(_routeParams);

  // Actions
  void setBottomNavIndex(int index) {
    _currentBottomNavIndex = index;
    notifyListeners();
  }

  void setCurrentRoute(String route, {Map<String, dynamic>? params}) {
    _routeHistory.add(_currentRoute);
    _currentRoute = route;
    _routeParams = params ?? {};
    notifyListeners();
  }

  void goBack() {
    if (_routeHistory.isNotEmpty) {
      _currentRoute = _routeHistory.removeLast();
      _routeParams = {};
      notifyListeners();
    }
  }

  void clearHistory() {
    _routeHistory.clear();
    notifyListeners();
  }

  void setRouteParams(Map<String, dynamic> params) {
    _routeParams = params;
    notifyListeners();
  }

  T? getParam<T>(String key) {
    return _routeParams[key] as T?;
  }

  void clearParams() {
    _routeParams.clear();
    notifyListeners();
  }

  // Navigation helpers
  bool get canGoBack => _routeHistory.isNotEmpty;

  String get previousRoute {
    if (_routeHistory.isEmpty) return '/';
    return _routeHistory.last;
  }

  void resetToHome() {
    _currentBottomNavIndex = 0;
    _currentRoute = '/';
    _routeHistory.clear();
    _routeParams.clear();
    notifyListeners();
  }
}