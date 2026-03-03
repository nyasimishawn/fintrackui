import 'package:fintrack/src/utils/enums/transaction_type.dart';

class CategoryResponse {
  final int id;
  final String name;
  final String description;
  final TransactionType transactionType;
  final bool isSystem;
  final DateTime createdAt;
  final int? userId;

  CategoryResponse({
    required this.id,
    required this.name,
    required this.description,
    required this.transactionType,
    required this.isSystem,
    required this.createdAt,
    this.userId,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      transactionType: TransactionType.values.firstWhere(
            (e) => e.name == json['transactionType'],
        orElse: () => TransactionType.expense,
      ),
      isSystem: json['isSystem'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'transactionType': transactionType.name,
      'isSystem': isSystem,
      'createdAt': createdAt.toIso8601String(),
      if (userId != null) 'userId': userId,
    };
  }

  CategoryResponse copyWith({
    int? id,
    String? name,
    String? description,
    TransactionType? transactionType,
    bool? isSystem,
    DateTime? createdAt,
    int? userId,
  }) {
    return CategoryResponse(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      transactionType: transactionType ?? this.transactionType,
      isSystem: isSystem ?? this.isSystem,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'CategoryResponse(id: $id, name: $name, type: $transactionType)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CategoryResponse &&
        other.id == id &&
        other.name == name &&
        other.transactionType == transactionType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    transactionType.hashCode;
  }
  TransactionType get type => transactionType;
}
