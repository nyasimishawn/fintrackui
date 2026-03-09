import 'package:fintrack/src/utils/enums/transaction_type.dart';

class TransactionRequest {
  final int accountId;
  final int? categoryId;
  final int? toAccountId;
  final double amount;
  final TransactionType type; // Changed from String to TransactionType
  final String description;
  final DateTime transactionDate;
  final String? notes;

  TransactionRequest({
    required this.accountId,
    this.categoryId,
    this.toAccountId,
    required this.amount,
    required this.type, // Now accepts TransactionType enum
    required this.description,
    required this.transactionDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'accountId': accountId,
      'categoryId': categoryId,
      'toAccountId': toAccountId,
      'amount': amount,
      'type': type.toString().split('.').last.toUpperCase(), // Convert enum to API string format
      'description': description,
      'transactionDate': transactionDate.toIso8601String(),
      'notes': notes,
    };
  }
}