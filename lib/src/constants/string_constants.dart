class AppStrings {
  // App Name & Basic Info
  static const String appName = 'FinTrack';
  static const String appTagline = 'Take Control of Your Finances';
  static const String appDescription = 'Personal finance tracker for managing income, expenses, budgets, and goals';

  // Common Actions
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String create = 'Create';
  static const String update = 'Update';
  static const String confirm = 'Confirm';
  static const String dismiss = 'Dismiss';
  static const String retry = 'Retry';
  static const String continueText = 'Continue';
  static const String back = 'Back';
  static const String next = 'Next';
  static const String skip = 'Skip';
  static const String done = 'Done';
  static const String ok = 'OK'; // Added missing 'ok' constant
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String sort = 'Sort';
  static const String export = 'Export';
  static const String import = 'Import';
  static const String sync = 'Sync';
  static const String settings = 'Settings';
  static const String help = 'Help';
  static const String about = 'About';

  // Authentication
  static const String login = 'Login';
  static const String register = 'Register';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String resetPassword = 'Reset Password';
  static const String dontHaveAccount = "Don't have an account?";
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String signUp = 'Sign Up';
  static const String signIn = 'Sign In';

  // Navigation
  static const String home = 'Home';
  static const String dashboard = 'Dashboard';
  static const String accounts = 'Accounts';
  static const String transactions = 'Transactions';
  static const String budgets = 'Budgets';
  static const String goals = 'Goals';
  static const String reports = 'Reports';
  static const String categories = 'Categories';
  static const String profile = 'Profile';

  // Financial Terms
  static const String income = 'Income';
  static const String expense = 'Expense';
  static const String transfer = 'Transfer';
  static const String balance = 'Balance';
  static const String amount = 'Amount';
  static const String total = 'Total';
  static const String budget = 'Budget';
  static const String goal = 'Goal';
  static const String category = 'Category';
  static const String account = 'Account';
  static const String transaction = 'Transaction';
  static const String description = 'Description';
  static const String date = 'Date';
  static const String time = 'Time';
  static const String notes = 'Notes';
  static const String currency = 'Currency';
  static const String type = 'Type';
  static const String status = 'Status';
  static const String progress = 'Progress';

  // Messages
  static const String loading = 'Loading...';
  static const String processing = 'Processing...';
  static const String saving = 'Saving...';
  static const String deleting = 'Deleting...';
  static const String updating = 'Updating...';
  static const String syncing = 'Syncing...';

  // Success Messages
  static const String success = 'Success';
  static const String savedSuccessfully = 'Saved successfully';
  static const String deletedSuccessfully = 'Deleted successfully';
  static const String updatedSuccessfully = 'Updated successfully';
  static const String createdSuccessfully = 'Created successfully';
  static const String loginSuccessful = 'Login successful';
  static const String registrationSuccessful = 'Registration successful';
  static const String logoutSuccessful = 'Logout successful';

  // Error Messages
  static const String error = 'Error';
  static const String somethingWentWrong = 'Something went wrong';
  static const String networkError = 'Network error';
  static const String serverError = 'Server error';
  static const String unauthorized = 'Unauthorized';
  static const String forbidden = 'Forbidden';
  static const String notFound = 'Not found';
  static const String validationError = 'Validation error';
  static const String invalidEmail = 'Invalid email address';
  static const String invalidPassword = 'Invalid password';
  static const String passwordsDontMatch = 'Passwords do not match';
  static const String requiredField = 'This field is required';
  static const String insufficientFunds = 'Insufficient funds';

  // Empty States
  static const String noAccounts = 'No accounts yet';
  static const String noTransactions = 'No transactions yet';
  static const String noBudgets = 'No budgets yet';
  static const String noGoals = 'No goals yet';
  static const String noCategories = 'No categories yet';
  static const String noResults = 'No results found';
  static const String tryChangingFilters = 'Try changing your filters';

  // Onboarding
  static const String onboardingTitle1 = 'Track Your Finances';
  static const String onboardingDescription1 = 'Monitor your income and expenses in one place';

  static const String onboardingTitle2 = 'Set Budgets & Goals';
  static const String onboardingDescription2 = 'Plan your spending and achieve your financial goals';

  static const String onboardingTitle3 = 'Get Insights';
  static const String onboardingDescription3 = 'Understand your financial habits with detailed reports';

  // Settings
  static const String appearance = 'Appearance';
  static const String language = 'Language';
  static const String currencySettings = 'Currency';
  static const String notifications = 'Notifications';
  static const String security = 'Security';
  static const String backup = 'Backup & Sync';
  static const String helpSupport = 'Help & Support';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';

  // Time Periods
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String thisWeek = 'This Week';
  static const String lastWeek = 'Last Week';
  static const String thisMonth = 'This Month';
  static const String lastMonth = 'Last Month';
  static const String thisYear = 'This Year';
  static const String lastYear = 'Last Year';
  static const String custom = 'Custom';

  // Financial Status
  static const String active = 'Active';
  static const String inactive = 'Inactive';
  static const String completed = 'Completed';
  static const String cancelled = 'Cancelled';
  static const String overdue = 'Overdue';
  static const String pending = 'Pending';
}

class ValidationMessages {
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 6 characters';
  static const String passwordMaxLength = 'Password must be less than 100 characters';
  static const String confirmPasswordRequired = 'Please confirm your password';
  static const String passwordsMustMatch = 'Passwords must match';
  static const String nameRequired = 'Name is required';
  static const String nameMaxLength = 'Name must be less than 100 characters';
  static const String amountRequired = 'Amount is required';
  static const String amountInvalid = 'Please enter a valid amount';
  static const String amountPositive = 'Amount must be greater than 0';
  static const String dateRequired = 'Date is required';
  static const String dateInvalid = 'Please enter a valid date';
  static const String descriptionMaxLength = 'Description must be less than 500 characters';
  static const String notesMaxLength = 'Notes must be less than 1000 characters';
}

class ButtonTexts {
  static const String addAccount = 'Add Account';
  static const String addTransaction = 'Add Transaction';
  static const String addBudget = 'Add Budget';
  static const String addGoal = 'Add Goal';
  static const String addCategory = 'Add Category';
  static const String viewAll = 'View All';
  static const String seeDetails = 'See Details';
  static const String markComplete = 'Mark Complete';
  static const String recalculate = 'Recalculate';
  static const String exportData = 'Export Data';
  static const String importData = 'Import Data';
  static const String backupNow = 'Backup Now';
  static const String restore = 'Restore';
  static const String changePassword = 'Change Password';
  static const String enableBiometric = 'Enable Biometric';
  static const String disableBiometric = 'Disable Biometric';
}

class DialogTitles {
  static const String confirmDelete = 'Confirm Delete';
  static const String confirmLogout = 'Confirm Logout';
  static const String selectDate = 'Select Date';
  static const String selectCategory = 'Select Category';
  static const String selectAccount = 'Select Account';
  static const String filterOptions = 'Filter Options';
  static const String sortOptions = 'Sort Options';
  static const String exportOptions = 'Export Options';
  static const String importOptions = 'Import Options';
  static const String settings = 'Settings';
  static const String aboutApp = 'About App';
}

class SnackbarMessages {
  static const String transactionAdded = 'Transaction added successfully';
  static const String transactionUpdated = 'Transaction updated successfully';
  static const String transactionDeleted = 'Transaction deleted successfully';
  static const String accountAdded = 'Account added successfully';
  static const String accountUpdated = 'Account updated successfully';
  static const String accountDeleted = 'Account deleted successfully';
  static const String budgetAdded = 'Budget added successfully';
  static const String budgetUpdated = 'Budget updated successfully';
  static const String budgetDeleted = 'Budget deleted successfully';
  static const String goalAdded = 'Goal added successfully';
  static const String goalUpdated = 'Goal updated successfully';
  static const String goalDeleted = 'Goal deleted successfully';
  static const String categoryAdded = 'Category added successfully';
  static const String categoryUpdated = 'Category updated successfully';
  static const String categoryDeleted = 'Category deleted successfully';
  static const String profileUpdated = 'Profile updated successfully';
  static const String settingsSaved = 'Settings saved successfully';
  static const String backupCreated = 'Backup created successfully';
  static const String dataImported = 'Data imported successfully';
  static const String dataExported = 'Data exported successfully';
}