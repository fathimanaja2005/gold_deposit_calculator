enum UserRole {
  manager,
  salesman;

  String get displayName {
    switch (this) {
      case UserRole.manager:
        return 'Manager';
      case UserRole.salesman:
        return 'Salesman';
    }
  }

  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'manager':
        return UserRole.manager;
      case 'salesman':
        return UserRole.salesman;
      default:
        throw ArgumentError('Unknown role: $role');
    }
  }
}

class UserModel {
  final String username;
  final String displayName;
  final UserRole role;

  const UserModel({
    required this.username,
    required this.displayName,
    required this.role,
  });

  Map<String, String> toMap() {
    return {
      'username': username,
      'displayName': displayName,
      'role': role.name,
    };
  }

  factory UserModel.fromMap(Map<String, String> map) {
    return UserModel(
      username: map['username'] ?? '',
      displayName: map['displayName'] ?? '',
      role: UserRole.fromString(map['role'] ?? 'salesman'),
    );
  }

  @override
  String toString() => 'UserModel(username: $username, role: ${role.displayName})';
}
