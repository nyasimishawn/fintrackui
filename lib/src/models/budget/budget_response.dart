class BudgetResponse {
  final int id;
  final String name;
  final String? description;
  final double amount;
  final double spentAmount;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final int alertThreshold;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double progressPercentage;
  final bool isOverBudget;
  final int userId;
  final int? categoryId;
  final String? categoryName;

  BudgetResponse({
    required this.id,
    required this.name,
    this.description,
    required this.amount,
    required this.spentAmount,
    required this.startDate,
    required this.endDate,
    required this.isActive,
    required this.alertThreshold,
    required this.createdAt,
    required this.updatedAt,
    required this.progressPercentage,
    required this.isOverBudget,
    required this.userId,
    this.categoryId,
    this.categoryName,
  });

  factory BudgetResponse.fromJson(Map<String, dynamic> json) {
    return BudgetResponse(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      amount: (json['amount'] ?? 0.0).toDouble(),
      spentAmount: (json['spentAmount'] ?? 0.0).toDouble(),
      startDate: DateTime.parse(json['startDate'] ?? DateTime.now().toIso8601String()),
      endDate: DateTime.parse(json['endDate'] ?? DateTime.now().toIso8601String()),
      isActive: json['isActive'] ?? true,
      alertThreshold: json['alertThreshold'] ?? 80,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      progressPercentage: (json['progressPercentage'] ?? 0.0).toDouble(),
      isOverBudget: json['isOverBudget'] ?? false,
      userId: json['userId'] ?? 0,
      categoryId: json['categoryId'],
      categoryName: json['categoryName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      'amount': amount,
      'spentAmount': spentAmount,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'isActive': isActive,
      'alertThreshold': alertThreshold,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'progressPercentage': progressPercentage,
      'isOverBudget': isOverBudget,
      'userId': userId,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
    };
  }

  double get remainingAmount => amount - spentAmount;
  int get daysRemaining => endDate.difference(DateTime.now()).inDays;
  bool get isExpired => endDate.isBefore(DateTime.now());
  bool get isNearLimit => progressPercentage >= alertThreshold && !isOverBudget;

  BudgetResponse copyWith({
    int? id,
    String? name,
    String? description,
    double? amount,
    double? spentAmount,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    int? alertThreshold,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? progressPercentage,
    bool? isOverBudget,
    int? userId,
    int? categoryId,
    String? categoryName,
  }) {
    return BudgetResponse(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      spentAmount: spentAmount ?? this.spentAmount,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      alertThreshold: alertThreshold ?? this.alertThreshold,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      isOverBudget: isOverBudget ?? this.isOverBudget,
      userId: userId ?? this.userId,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
    );
  }

  @override
  String toString() {
    return 'BudgetResponse(id: $id, name: $name, progress: $progressPercentage%, isOverBudget: $isOverBudget)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is BudgetResponse &&
        other.id == id &&
        other.name == name &&
        other.amount == amount &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    amount.hashCode ^
    startDate.hashCode ^
    endDate.hashCode ^
    categoryId.hashCode;
  }
}