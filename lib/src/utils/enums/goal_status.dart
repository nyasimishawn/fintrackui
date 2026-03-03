enum GoalStatus {
  inProgress,
  completed,
  cancelled;


  String get displayName {
    switch (this) {
      case GoalStatus.inProgress:
        return 'In Progress';
      case GoalStatus.completed:
        return 'Completed';
      case GoalStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get apiValue {
    switch (this) {
      case GoalStatus.inProgress:
        return 'IN_PROGRESS';
      case GoalStatus.completed:
        return 'COMPLETED';
      case GoalStatus.cancelled:
        return 'CANCELLED';
    }
  }

  String get iconAsset {
    switch (this) {
      case GoalStatus.inProgress:
        return 'assets/icons/status/in_progress.svg';
      case GoalStatus.completed:
        return 'assets/icons/status/completed.svg';
      case GoalStatus.cancelled:
        return 'assets/icons/status/cancelled.svg';
    }
  }

  String get colorVariant {
    switch (this) {
      case GoalStatus.inProgress:
        return 'primary';
      case GoalStatus.completed:
        return 'success';
      case GoalStatus.cancelled:
        return 'error';
    }
  }

  bool get isActive => this == GoalStatus.inProgress;
  bool get isCompleted => this == GoalStatus.completed;
  bool get isCancelled => this == GoalStatus.cancelled;

  static GoalStatus fromApiValue(String value) {
    switch (value.toUpperCase()) {
      case 'IN_PROGRESS':
        return GoalStatus.inProgress;
      case 'COMPLETED':
        return GoalStatus.completed;
      case 'CANCELLED':
        return GoalStatus.cancelled;
      default:
        return GoalStatus.inProgress;
    }
  }

  static GoalStatus fromDisplayName(String displayName) {
    switch (displayName.toLowerCase()) {
      case 'in progress':
        return GoalStatus.inProgress;
      case 'completed':
        return GoalStatus.completed;
      case 'cancelled':
        return GoalStatus.cancelled;
      default:
        return GoalStatus.inProgress;
    }
  }

  static List<GoalStatus> get activeStatuses => [GoalStatus.inProgress];

  static List<GoalStatus> get inactiveStatuses => [
    GoalStatus.completed,
    GoalStatus.cancelled,
  ];

  static List<GoalStatus> get valuesForSelection => [
    GoalStatus.inProgress,
    GoalStatus.completed,
    GoalStatus.cancelled,
  ];

  String get description {
    switch (this) {
      case GoalStatus.inProgress:
        return 'Goal is currently being worked on';
      case GoalStatus.completed:
        return 'Goal has been successfully achieved';
      case GoalStatus.cancelled:
        return 'Goal was cancelled before completion';
    }
  }

  bool get canEdit {
    switch (this) {
      case GoalStatus.inProgress:
        return true;
      case GoalStatus.completed:
      case GoalStatus.cancelled:
        return false;
    }
  }

  bool get canDelete {
    return true; // All statuses can be deleted
  }

  bool get canMarkComplete {
    return this == GoalStatus.inProgress;
  }

  bool get canCancel {
    return this == GoalStatus.inProgress;
  }

  bool get canReactivate {
    return this == GoalStatus.cancelled;
  }

  String get actionButtonText {
    switch (this) {
      case GoalStatus.inProgress:
        return 'Mark Complete';
      case GoalStatus.completed:
        return 'Reopen';
      case GoalStatus.cancelled:
        return 'Reactivate';
    }
  }

  static Map<GoalStatus, String> get displayMap => {
    GoalStatus.inProgress: 'In Progress',
    GoalStatus.completed: 'Completed',
    GoalStatus.cancelled: 'Cancelled',
  };

  static List<String> get displayNames =>
      values.map((type) => type.displayName).toList();

  GoalStatus get nextStatus {
    switch (this) {
      case GoalStatus.inProgress:
        return GoalStatus.completed;
      case GoalStatus.completed:
        return GoalStatus.inProgress;
      case GoalStatus.cancelled:
        return GoalStatus.inProgress;
    }
  }

  String get progressDescription {
    switch (this) {
      case GoalStatus.inProgress:
        return 'Working towards goal';
      case GoalStatus.completed:
        return 'Goal achieved!';
      case GoalStatus.cancelled:
        return 'Goal cancelled';
    }
  }
}