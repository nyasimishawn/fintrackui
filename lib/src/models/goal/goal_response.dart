import 'package:fintrack/src/utils/enums/goal_status.dart';

class GoalResponse {
  final int id;
  final String name;
  final String? description;
  final double targetAmount;
  final double currentAmount;
  final DateTime? targetDate;
  final GoalStatus status;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final double progressPercentage;
  final int daysRemaining;
  final int userId;
  final int? savingsAccountId;
  final String? savingsAccountName;

  GoalResponse({
    required this.id,
    required this.name,
    this.description,
    required this.targetAmount,
    required this.currentAmount,
    this.targetDate,
    required this.status,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
    required this.progressPercentage,
    required this.daysRemaining,
    required this.userId,
    this.savingsAccountId,
    this.savingsAccountName,
  });

  factory GoalResponse.fromJson(Map<String, dynamic> json) {
    return GoalResponse(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      targetAmount: (json['targetAmount'] ?? 0.0).toDouble(),
      currentAmount: (json['currentAmount'] ?? 0.0).toDouble(),
      targetDate: json['targetDate'] != null ? DateTime.parse(json['targetDate']) : null,
      status: GoalStatus.values.firstWhere(
            (e) => e.name == json['status'],
        orElse: () => GoalStatus.inProgress,
      ),
      isCompleted: json['isCompleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      progressPercentage: (json['progressPercentage'] ?? 0.0).toDouble(),
      daysRemaining: json['daysRemaining'] ?? 0,
      userId: json['userId'] ?? 0,
      savingsAccountId: json['savingsAccountId'],
      savingsAccountName: json['savingsAccountName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      if (targetDate != null) 'targetDate': targetDate!.toIso8601String(),
      'status': status.name,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'progressPercentage': progressPercentage,
      'daysRemaining': daysRemaining,
      'userId': userId,
      if (savingsAccountId != null) 'savingsAccountId': savingsAccountId,
      if (savingsAccountName != null) 'savingsAccountName': savingsAccountName,
    };
  }

  double get remainingAmount => targetAmount - currentAmount;
  bool get isOverdue => targetDate != null && targetDate!.isBefore(DateTime.now()) && !isCompleted;
  bool get isAchieved => currentAmount >= targetAmount;

  GoalResponse copyWith({
    int? id,
    String? name,
    String? description,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    GoalStatus? status,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? progressPercentage,
    int? daysRemaining,
    int? userId,
    int? savingsAccountId,
    String? savingsAccountName,
  }) {
    return GoalResponse(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      status: status ?? this.status,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      daysRemaining: daysRemaining ?? this.daysRemaining,
      userId: userId ?? this.userId,
      savingsAccountId: savingsAccountId ?? this.savingsAccountId,
      savingsAccountName: savingsAccountName ?? this.savingsAccountName,
    );
  }

  @override
  String toString() {
    return 'GoalResponse(id: $id, name: $name, progress: $progressPercentage%, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GoalResponse &&
        other.id == id &&
        other.name == name &&
        other.targetAmount == targetAmount &&
        other.targetDate == targetDate;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    targetAmount.hashCode ^
    targetDate.hashCode;
  }
}
