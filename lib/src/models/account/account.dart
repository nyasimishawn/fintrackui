import 'package:fintrack/src/utils/enums/account_type.dart';


class Account {
  final int? id;
  final String name;
  final AccountType type;
  final double balance;
  final double initialBalance;
  final String? description;
  final String currency;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;

  Account({
    this.id,
    required this.name,
    required this.type,
    this.balance = 0.0,
    this.initialBalance = 0.0,
    this.description,
    this.currency = 'USD',
    this.createdAt,
    this.updatedAt,
    this.userId,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      id: json['id'],
      name: json['name'] ?? '',
      type: AccountType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => AccountType.other,
      ),
      balance: (json['balance'] ?? 0.0).toDouble(),
      initialBalance: (json['initialBalance'] ?? 0.0).toDouble(),
      description: json['description'],
      currency: json['currency'] ?? 'USD',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'type': type.name,
      'balance': balance,
      'initialBalance': initialBalance,
      if (description != null) 'description': description,
      'currency': currency,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (userId != null) 'userId': userId,
    };
  }

  Account copyWith({
    int? id,
    String? name,
    AccountType? type,
    double? balance,
    double? initialBalance,
    String? description,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      initialBalance: initialBalance ?? this.initialBalance,
      description: description ?? this.description,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'Account(id: $id, name: $name, type: $type, balance: $balance, initialBalance: $initialBalance, description: $description, currency: $currency, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Account &&
        other.id == id &&
        other.name == name &&
        other.type == type &&
        other.balance == balance &&
        other.initialBalance == initialBalance &&
        other.description == description &&
        other.currency == currency &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    type.hashCode ^
    balance.hashCode ^
    initialBalance.hashCode ^
    description.hashCode ^
    currency.hashCode ^
    userId.hashCode;
  }
}


extension AccountTypeExtension on AccountType {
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

  String get iconAsset {
    switch (this) {
      case AccountType.cash:
        return 'assets/icons/accounts/cash.svg';
      case AccountType.bank:
        return 'assets/icons/accounts/bank.svg';
      case AccountType.wallet:
        return 'assets/icons/accounts/wallet.svg';
      case AccountType.mPesa:
        return 'assets/icons/accounts/wallet.svg';
      case AccountType.creditCard:
        return 'assets/icons/accounts/credit_card.svg';
      case AccountType.investment:
        return 'assets/icons/accounts/investment.svg';
      case AccountType.savings:
        return 'assets/icons/accounts/savings.svg';
      case AccountType.other:
        return 'assets/icons/accounts/bank.svg';
    }
  }
}

