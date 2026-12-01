import '../models/user_model.dart';

class AuthService {
  // Passwords are injected at build time and never stored in the repo:
  // flutter build apk --dart-define=MANAGER_PASSWORD=xxx --dart-define=SALES_PASSWORD=yyy
  static final Map<String, Map<String, String>> _users = {
    'manager': {
      'password': const String.fromEnvironment('MANAGER_PASSWORD'),
      'displayName': 'Manager',
      'role': 'manager',
    },
    'sales': {
      'password': const String.fromEnvironment('SALES_PASSWORD'),
      'displayName': 'Salesman',
      'role': 'salesman',
    },
  };

  /// Authenticates user with username and password.
  /// Returns [UserModel] on success, null on failure.
  Future<UserModel?> authenticate(String username, String password) async {
    // Simulate network delay for realistic UX
    await Future.delayed(const Duration(milliseconds: 800));

    final userRecord = _users[username.toLowerCase().trim()];
    if (userRecord == null) return null;
    if (password.isEmpty) return null; // reject empty passwords

    if (userRecord['password'] != password) return null;

    return UserModel(
      username: username.toLowerCase().trim(),
      displayName: userRecord['displayName']!,
      role: UserRole.fromString(userRecord['role']!),
    );
  }
}
