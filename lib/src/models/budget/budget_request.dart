class BudgetRequest {
  final String name;
  final String? description;
  final double amount;
  final int? categoryId;
  final DateTime startDate;
  final DateTime endDate;
  final int alertThreshold;

  BudgetRequest({
    required this.name,
    this.description,
    required this.amount,
    this.categoryId,
    required this.startDate,
    required this.endDate,
    this.alertThreshold = 80,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description != null) 'description': description,
      'amount': amount,
      if (categoryId != null) 'categoryId': categoryId,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'alertThreshold': alertThreshold,
    };
  }

  BudgetRequest copyWith({
    String? name,
    String? description,
    double? amount,
    int? categoryId,
    DateTime? startDate,
    DateTime? endDate,
    int? alertThreshold,
  }) {
    return BudgetRequest(
      name: name ?? this.name,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      alertThreshold: alertThreshold ?? this.alertThreshold,
    );
  }

  @override
  String toString() {
    return 'BudgetRequest(name: $name, amount: $amount, categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is BudgetRequest &&
        other.name == name &&
        other.amount == amount &&
        other.categoryId == categoryId &&
        other.startDate == startDate &&
        other.endDate == endDate;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    amount.hashCode ^
    categoryId.hashCode ^
    startDate.hashCode ^
    endDate.hashCode;
  }
}