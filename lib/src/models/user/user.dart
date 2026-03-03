class User {
  final int? id;
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final UserRole role;
  final bool isEnabled;
  final bool emailVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({
    this.id,
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.role = UserRole.ROLE_USER,
    this.isEnabled = true,
    this.emailVerified = false,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      role: UserRole.values.firstWhere(
            (e) => e.name == json['role'],
        orElse: () => UserRole.ROLE_USER,
      ),
      isEnabled: json['isEnabled'] ?? true,
      emailVerified: json['emailVerified'] ?? false,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'role': role.name,
      'isEnabled': isEnabled,
      'emailVerified': emailVerified,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  String get fullName => '$firstName $lastName';

  User copyWith({
    int? id,
    String? email,
    String? password,
    String? firstName,
    String? lastName,
    UserRole? role,
    bool? isEnabled,
    bool? emailVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      isEnabled: isEnabled ?? this.isEnabled,
      emailVerified: emailVerified ?? this.emailVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $fullName, role: $role)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.id == id &&
        other.email == email &&
        other.firstName == firstName &&
        other.lastName == lastName;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    email.hashCode ^
    firstName.hashCode ^
    lastName.hashCode;
  }
}

enum UserRole {
  ROLE_USER,
  ROLE_ADMIN,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.ROLE_USER:
        return 'User';
      case UserRole.ROLE_ADMIN:
        return 'Administrator';
    }
  }

  bool get isAdmin => this == UserRole.ROLE_ADMIN;
}