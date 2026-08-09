import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

enum AuthState {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  StorageService? _storageService;

  AuthState _authState = AuthState.initial;
  UserModel? _currentUser;
  String? _errorMessage;

  AuthState get authState => _authState;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _authState == AuthState.authenticated;
  bool get isLoading => _authState == AuthState.loading;
  UserRole? get userRole => _currentUser?.role;

  /// Initialize the provider: restore session from SharedPreferences
  Future<void> initialize() async {
    _storageService = await StorageService.getInstance();

    if (_storageService!.isLoggedIn) {
      final username = _storageService!.username;
      final role = _storageService!.userRole;
      final displayName = _storageService!.displayName;

      if (username.isNotEmpty && role.isNotEmpty) {
        _currentUser = UserModel(
          username: username,
          displayName: displayName,
          role: UserRole.fromString(role),
        );
        _authState = AuthState.authenticated;
      } else {
        _authState = AuthState.unauthenticated;
      }
    } else {
      _authState = AuthState.unauthenticated;
    }
    notifyListeners();
  }

  /// Login with username and password
  Future<bool> login(String username, String password) async {
    _authState = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.authenticate(username, password);

      if (user != null) {
        _currentUser = user;
        _authState = AuthState.authenticated;

        // Persist session
        await _storageService?.saveUserSession(
          username: user.username,
          role: user.role.name,
          displayName: user.displayName,
        );

        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Invalid username or password';
        _authState = AuthState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'An unexpected error occurred. Please try again.';
      _authState = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  /// Logout and clear session
  Future<void> logout() async {
    _authState = AuthState.loading;
    notifyListeners();

    await _storageService?.clearSession();
    _currentUser = null;
    _errorMessage = null;
    _authState = AuthState.unauthenticated;
    notifyListeners();
  }

  /// Clear error state
  void clearError() {
    _errorMessage = null;
    if (_authState == AuthState.error) {
      _authState = AuthState.unauthenticated;
    }
    notifyListeners();
  }
}
