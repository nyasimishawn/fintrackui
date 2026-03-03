enum TransactionType {
  income,
  expense,
  transfer;

  String get displayName {
    switch (this) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.transfer:
        return 'Transfer';
    }
  }

  String get apiValue {
    switch (this) {
      case TransactionType.income:
        return 'INCOME';
      case TransactionType.expense:
        return 'EXPENSE';
      case TransactionType.transfer:
        return 'TRANSFER';
    }
  }

  String get iconAsset {
    switch (this) {
      case TransactionType.income:
        return 'assets/icons/income.svg';
      case TransactionType.expense:
        return 'assets/icons/expense.svg';
      case TransactionType.transfer:
        return 'assets/icons/transfer.svg';
    }
  }

  String get colorVariant {
    switch (this) {
      case TransactionType.income:
        return 'income';
      case TransactionType.expense:
        return 'expense';
      case TransactionType.transfer:
        return 'transfer';
    }
  }

  bool get isIncome => this == TransactionType.income;
  bool get isExpense => this == TransactionType.expense;
  bool get isTransfer => this == TransactionType.transfer;

  static TransactionType fromApiValue(String value) {
    switch (value.toUpperCase()) {
      case 'INCOME':
        return TransactionType.income;
      case 'EXPENSE':
        return TransactionType.expense;
      case 'TRANSFER':
        return TransactionType.transfer;
      default:
        return TransactionType.expense;
    }
  }

  static TransactionType fromDisplayName(String displayName) {
    switch (displayName.toLowerCase()) {
      case 'income':
        return TransactionType.income;
      case 'expense':
        return TransactionType.expense;
      case 'transfer':
        return TransactionType.transfer;
      default:
        return TransactionType.expense;
    }
  }

  static List<TransactionType> get valuesForSelection => [
    TransactionType.income,
    TransactionType.expense,
    TransactionType.transfer,
  ];

  String get shortCode {
    switch (this) {
      case TransactionType.income:
        return 'IN';
      case TransactionType.expense:
        return 'EX';
      case TransactionType.transfer:
        return 'TR';
    }
  }

  String get description {
    switch (this) {
      case TransactionType.income:
        return 'Money coming into your accounts';
      case TransactionType.expense:
        return 'Money going out of your accounts';
      case TransactionType.transfer:
        return 'Moving money between your accounts';
    }
  }

  bool get affectsBalance {
    switch (this) {
      case TransactionType.income:
        return true;
      case TransactionType.expense:
        return true;
      case TransactionType.transfer:
        return false; // Transfer doesn't change total balance
    }
  }

  bool get requiresCategory {
    switch (this) {
      case TransactionType.income:
        return true;
      case TransactionType.expense:
        return true;
      case TransactionType.transfer:
        return false;
    }
  }

  bool get requiresToAccount {
    return this == TransactionType.transfer;
  }

  static Map<TransactionType, String> get displayMap => {
    TransactionType.income: 'Income',
    TransactionType.expense: 'Expense',
    TransactionType.transfer: 'Transfer',
  };

  static List<String> get displayNames =>
      values.map((type) => type.displayName).toList();
}