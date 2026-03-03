import 'package:fintrack/src/utils/enums/account_type.dart';



class AccountResponse {
  final int id;
  final String name;
  final AccountType type;
  final double balance;
  final double initialBalance;
  final String? description;
  final String currency;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int userId;

  AccountResponse({
    required this.id,
    required this.name,
    required this.type,
    required this.balance,
    required this.initialBalance,
    this.description,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
  });



  factory AccountResponse.fromJson(Map<String, dynamic> json) {
    return AccountResponse(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      type: AccountType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => AccountType.other,
      ),
      balance: (json['balance'] ?? 0.0).toDouble(),
      initialBalance: (json['initialBalance'] ?? 0.0).toDouble(),
      description: json['description'],
      currency: json['currency'] ?? 'USD',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      userId: json['userId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'balance': balance,
      'initialBalance': initialBalance,
      if (description != null) 'description': description,
      'currency': currency,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'userId': userId,
    };
  }

  AccountResponse copyWith({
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
    return AccountResponse(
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
    return 'AccountResponse(id: $id, name: $name, type: $type, balance: $balance, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AccountResponse &&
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
