import 'package:fintrack/src/utils/enums/transaction_type.dart';

class TransactionRequest {
  final int accountId;
  final int? categoryId;
  final int? toAccountId;
  final double amount;
  final TransactionType type;
  final String description;
  final DateTime transactionDate;
  final String? notes;

  TransactionRequest({
    required this.accountId,
    this.categoryId,
    this.toAccountId,
    required this.amount,
    required this.type,
    required this.description,
    required this.transactionDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'accountId': accountId,
      if (categoryId != null) 'categoryId': categoryId,
      if (toAccountId != null) 'toAccountId': toAccountId,
      'amount': amount,
      'type': type.name,
      'description': description,
      'transactionDate': transactionDate.toIso8601String(),
      if (notes != null) 'notes': notes,
    };
  }

  TransactionRequest copyWith({
    int? accountId,
    int? categoryId,
    int? toAccountId,
    double? amount,
    TransactionType? type,
    String? description,
    DateTime? transactionDate,
    String? notes,
  }) {
    return TransactionRequest(
      accountId: accountId ?? this.accountId,
      categoryId: categoryId ?? this.categoryId,
      toAccountId: toAccountId ?? this.toAccountId,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      description: description ?? this.description,
      transactionDate: transactionDate ?? this.transactionDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  String toString() {
    return 'TransactionRequest(accountId: $accountId, amount: $amount, type: $type, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TransactionRequest &&
        other.accountId == accountId &&
        other.categoryId == categoryId &&
        other.toAccountId == toAccountId &&
        other.amount == amount &&
        other.type == type &&
        other.description == description &&
        other.transactionDate == transactionDate;
  }

  @override
  int get hashCode {
    return accountId.hashCode ^
    categoryId.hashCode ^
    toAccountId.hashCode ^
    amount.hashCode ^
    type.hashCode ^
    description.hashCode ^
    transactionDate.hashCode;
  }
}

