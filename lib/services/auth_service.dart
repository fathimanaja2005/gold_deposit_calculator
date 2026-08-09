import '../models/user_model.dart';

class AuthService {
  // Hardcoded users for Phase 1
  static final Map<String, Map<String, String>> _users = {
    'manager': {
      'password': 'manager123',
      'displayName': 'Manager',
      'role': 'manager',
    },
    'sales': {
      'password': 'sales123',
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

    if (userRecord['password'] != password) return null;

    return UserModel(
      username: username.toLowerCase().trim(),
      displayName: userRecord['displayName']!,
      role: UserRole.fromString(userRecord['role']!),
    );
  }
}
