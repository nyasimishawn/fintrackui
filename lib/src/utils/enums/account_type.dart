enum AccountType {
  cash,
  bank,
  wallet,
  mPesa,
  creditCard,
  investment,
  savings,
  other;

  String get displayName {
    switch (this) {
      case AccountType.cash:
        return 'Cash';
      case AccountType.bank:
        return 'Bank Account';
      case AccountType.wallet:
        return 'Digital Wallet';
      case AccountType.mPesa:
        return 'M-Pesa';
      case AccountType.creditCard:
        return 'Credit Card';
      case AccountType.investment:
        return 'Investment';
      case AccountType.savings:
        return 'Savings';
      case AccountType.other:
        return 'Other';
    }
  }

  String get apiValue {
    switch (this) {
      case AccountType.cash:
        return 'CASH';
      case AccountType.bank:
        return 'BANK';
      case AccountType.wallet:
        return 'WALLET';
      case AccountType.mPesa:
        return 'M_PESA';
      case AccountType.creditCard:
        return 'CREDIT_CARD';
      case AccountType.investment:
        return 'INVESTMENT';
      case AccountType.savings:
        return 'SAVINGS';
      case AccountType.other:
        return 'OTHER';
    }
  }

  String get iconAsset {
    switch (this) {
      case AccountType.cash:
        return 'assets/icons/accounts/cash.svg';
      case AccountType.bank:
        return 'assets/icons/accounts/bank.svg';
      case AccountType.wallet:
        return 'assets/icons/accounts/wallet.svg';
      case AccountType.mPesa:
        return 'assets/icons/accounts/mpesa.svg';
      case AccountType.creditCard:
        return 'assets/icons/accounts/credit_card.svg';
      case AccountType.investment:
        return 'assets/icons/accounts/investment.svg';
      case AccountType.savings:
        return 'assets/icons/accounts/savings.svg';
      case AccountType.other:
        return 'assets/icons/accounts/other.svg';
    }
  }

  String get description {
    switch (this) {
      case AccountType.cash:
        return 'Physical cash in hand';
      case AccountType.bank:
        return 'Traditional bank account';
      case AccountType.wallet:
        return 'Digital wallet or mobile money';
      case AccountType.mPesa:
        return 'M-Pesa mobile money account';
      case AccountType.creditCard:
        return 'Credit card account';
      case AccountType.investment:
        return 'Investment or brokerage account';
      case AccountType.savings:
        return 'Savings account';
      case AccountType.other:
        return 'Other type of account';
    }
  }

  bool get canHaveNegativeBalance {
    switch (this) {
      case AccountType.creditCard:
        return true;
      case AccountType.bank:
        return true; // With overdraft
      default:
        return false;
    }
  }

  bool get isLiquid {
    switch (this) {
      case AccountType.cash:
      case AccountType.bank:
      case AccountType.wallet:
      case AccountType.mPesa:
      case AccountType.savings:
        return true;
      case AccountType.creditCard:
      case AccountType.investment:
      case AccountType.other:
        return false;
    }
  }

  bool get canBeUsedForTransfers {
    switch (this) {
      case AccountType.cash:
      case AccountType.bank:
      case AccountType.wallet:
      case AccountType.mPesa:
      case AccountType.savings:
        return true;
      case AccountType.creditCard:
      case AccountType.investment:
      case AccountType.other:
        return false;
    }
  }

  static AccountType fromApiValue(String value) {
    switch (value.toUpperCase()) {
      case 'CASH':
        return AccountType.cash;
      case 'BANK':
        return AccountType.bank;
      case 'WALLET':
        return AccountType.wallet;
      case 'M_PESA':
        return AccountType.mPesa;
      case 'CREDIT_CARD':
        return AccountType.creditCard;
      case 'INVESTMENT':
        return AccountType.investment;
      case 'SAVINGS':
        return AccountType.savings;
      case 'OTHER':
        return AccountType.other;
      default:
        return AccountType.other;
    }
  }

  static AccountType fromDisplayName(String displayName) {
    switch (displayName.toLowerCase()) {
      case 'cash':
        return AccountType.cash;
      case 'bank account':
      case 'bank':
        return AccountType.bank;
      case 'digital wallet':
      case 'wallet':
        return AccountType.wallet;
      case 'm-pesa':
      case 'mpesa':
        return AccountType.mPesa;
      case 'credit card':
        return AccountType.creditCard;
      case 'investment':
        return AccountType.investment;
      case 'savings':
        return AccountType.savings;
      case 'other':
        return AccountType.other;
      default:
        return AccountType.other;
    }
  }

  static List<AccountType> get primaryAccountTypes => [
    AccountType.cash,
    AccountType.bank,
    AccountType.wallet,
    AccountType.mPesa,
  ];

  static List<AccountType> get secondaryAccountTypes => [
    AccountType.creditCard,
    AccountType.investment,
    AccountType.savings,
    AccountType.other,
  ];

  static List<AccountType> get valuesForSelection => [
    AccountType.cash,
    AccountType.bank,
    AccountType.wallet,
    AccountType.mPesa,
    AccountType.creditCard,
    AccountType.investment,
    AccountType.savings,
    AccountType.other,
  ];

  String get shortCode {
    switch (this) {
      case AccountType.cash:
        return 'CASH';
      case AccountType.bank:
        return 'BANK';
      case AccountType.wallet:
        return 'WALL';
      case AccountType.mPesa:
        return 'MPESA';
      case AccountType.creditCard:
        return 'CARD';
      case AccountType.investment:
        return 'INV';
      case AccountType.savings:
        return 'SAVE';
      case AccountType.other:
        return 'OTH';
    }
  }

  int get sortOrder {
    switch (this) {
      case AccountType.cash:
        return 1;
      case AccountType.bank:
        return 2;
      case AccountType.wallet:
        return 3;
      case AccountType.mPesa:
        return 4;
      case AccountType.savings:
        return 5;
      case AccountType.creditCard:
        return 6;
      case AccountType.investment:
        return 7;
      case AccountType.other:
        return 8;
    }
  }

  static Map<AccountType, String> get displayMap => {
    AccountType.cash: 'Cash',
    AccountType.bank: 'Bank Account',
    AccountType.wallet: 'Digital Wallet',
    AccountType.mPesa: 'M-Pesa',
    AccountType.creditCard: 'Credit Card',
    AccountType.investment: 'Investment',
    AccountType.savings: 'Savings',
    AccountType.other: 'Other',
  };

  static List<String> get displayNames =>
      values.map((type) => type.displayName).toList();

}