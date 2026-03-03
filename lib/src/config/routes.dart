class Routes {
  // Authentication Routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String verifyEmail = '/verify-email';

  // Main App Routes
  static const String dashboard = '/dashboard';
  static const String home = '/home';
  static const String overview = '/overview';

  // Account Routes
  static const String accounts = '/accounts';
  static const String accountDetail = '/account-detail';
  static const String addAccount = '/add-account';
  static const String editAccount = '/edit-account';

  // Transaction Routes
  static const String transactions = '/transactions';
  static const String transactionDetail = '/transaction-detail';
  static const String addTransaction = '/add-transaction';
  static const String editTransaction = '/edit-transaction';
  static const String transactionFilter = '/transaction-filter';

  // Budget Routes
  static const String budgets = '/budgets';
  static const String budgetDetail = '/budget-detail';
  static const String addBudget = '/add-budget';
  static const String editBudget = '/edit-budget';
  static const String budgetProgress = '/budget-progress';

  // Goal Routes
  static const String goals = '/goals';
  static const String goalDetail = '/goal-detail';
  static const String addGoal = '/add-goal';
  static const String editGoal = '/edit-goal';
  static const String goalProgress = '/goal-progress';

  // Report Routes
  static const String reports = '/reports';
  static const String monthlyReport = '/monthly-report';
  static const String categoryReport = '/category-report';
  static const String incomeExpenseReport = '/income-expense-report';
  static const String budgetReport = '/budget-report';
  static const String goalReport = '/goal-report';

  // Category Routes
  static const String categories = '/categories';
  static const String addCategory = '/add-category';
  static const String editCategory = '/edit-category';

  // Profile & Settings Routes
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String security = '/security';
  static const String notifications = '/notifications';
  static const String about = '/about';
  static const String help = '/help';

  // Utility Routes
  static const String search = '/search';
  static const String filters = '/filters';
  static const String export = '/export';
  static const String import = '/import';

  // Error Routes
  static const String error = '/error';
  static const String notFound = '/not-found';
  static const String maintenance = '/maintenance';
}

class RoutePaths {
  // Path parameters
  static const String id = 'id';
  static const String accountId = 'accountId';
  static const String transactionId = 'transactionId';
  static const String budgetId = 'budgetId';
  static const String goalId = 'goalId';
  static const String categoryId = 'categoryId';
  static const String year = 'year';
  static const String month = 'month';
  static const String token = 'token';
  static const String type = 'type';

  // Route paths with parameters
  static String accountDetailPath(int id) => '${Routes.accountDetail}/$id';
  static String transactionDetailPath(int id) => '${Routes.transactionDetail}/$id';
  static String budgetDetailPath(int id) => '${Routes.budgetDetail}/$id';
  static String goalDetailPath(int id) => '${Routes.goalDetail}/$id';
  static String editAccountPath(int id) => '${Routes.editAccount}/$id';
  static String editTransactionPath(int id) => '${Routes.editTransaction}/$id';
  static String editBudgetPath(int id) => '${Routes.editBudget}/$id';
  static String editGoalPath(int id) => '${Routes.editGoal}/$id';
  static String editCategoryPath(int id) => '${Routes.editCategory}/$id';
  static String monthlyReportPath(int year, int month) =>
      '${Routes.monthlyReport}/$year/$month';
}

class RouteNames {
  // Route names for navigation
  static const String splash = 'Splash';
  static const String onboarding = 'Onboarding';
  static const String login = 'Login';
  static const String register = 'Register';
  static const String dashboard = 'Dashboard';
  static const String accounts = 'Accounts';
  static const String transactions = 'Transactions';
  static const String budgets = 'Budgets';
  static const String goals = 'Goals';
  static const String reports = 'Reports';
  static const String categories = 'Categories';
  static const String profile = 'Profile';
  static const String settings = 'Settings';
}