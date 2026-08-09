import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import '../screens/dashboard/manager_dashboard.dart';
import '../screens/dashboard/salesman_dashboard.dart';
import '../screens/login/login_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../theme/app_theme.dart';

class GoldDepositCalculatorApp extends StatelessWidget {
  const GoldDepositCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gold Deposit Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _buildRoute(const SplashScreen(), settings);
      case '/login':
        return _buildRoute(const LoginScreen(), settings);
      case '/dashboard':
        return _buildDashboardRoute(settings);
      default:
        return _buildRoute(const SplashScreen(), settings);
    }
  }

  MaterialPageRoute<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: settings,
    );
  }

  MaterialPageRoute<dynamic> _buildDashboardRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) {
        final authProvider = context.read<AuthProvider>();
        final role = authProvider.userRole;

        if (role == UserRole.manager) {
          return const ManagerDashboard();
        } else {
          return const SalesmanDashboard();
        }
      },
      settings: settings,
    );
  }
}
