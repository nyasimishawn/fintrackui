import 'package:fintrack/src/utils/enums/account_type.dart';

class AccountRequest {
  final String name;
  final AccountType type;
  final double balance;
  final double? initialBalance;
  final String? description;
  final String currency;

  AccountRequest({
    required this.name,
    required this.type,
    required this.balance,
    this.initialBalance,
    this.description,
    this.currency = 'USD',
  });

  // Convert to JSON for API requests
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'name': name,
      'type': type.name, // Using the enum's name property like in your other models
      'balance': balance,
      'currency': currency,
    };

    // Only add optional fields if they're not null
    if (initialBalance != null) {
      data['initialBalance'] = initialBalance;
    }

    if (description != null && description!.isNotEmpty) {
      data['description'] = description;
    }

    return data;
  }

  // Factory constructor for creating from JSON (if needed)
  factory AccountRequest.fromJson(Map<String, dynamic> json) {
    return AccountRequest(
      name: json['name'] ?? '',
      type: AccountType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => AccountType.other,
      ),
      balance: (json['balance'] ?? 0.0).toDouble(),
      initialBalance: json['initialBalance']?.toDouble(),
      description: json['description'],
      currency: json['currency'] ?? 'USD',
    );
  }

  // CopyWith method for updating specific fields
  AccountRequest copyWith({
    String? name,
    AccountType? type,
    double? balance,
    double? initialBalance,
    String? description,
    String? currency,
  }) {
    return AccountRequest(
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      initialBalance: initialBalance ?? this.initialBalance,
      description: description ?? this.description,
      currency: currency ?? this.currency,
    );
  }

  @override
  String toString() {
    return 'AccountRequest(name: $name, type: $type, balance: $balance, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AccountRequest &&
        other.name == name &&
        other.type == type &&
        other.balance == balance &&
        other.initialBalance == initialBalance &&
        other.description == description &&
        other.currency == currency;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    type.hashCode ^
    balance.hashCode ^
    initialBalance.hashCode ^
    description.hashCode ^
    currency.hashCode;
  }
}