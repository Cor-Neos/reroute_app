import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reroute_app/providers/auth_provider.dart';
import 'package:reroute_app/screens/auth/login_screen.dart';
import 'package:reroute_app/screens/user/user_home_screen.dart';
import 'package:reroute_app/screens/admin/admin_dashboard_screen.dart';

class AuthWrapper extends StatelessWidget {
  final _authProvider = Get.find<AuthProvider>();

  AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // If not authenticated, show login screen
      if (!_authProvider.isAuthenticated.value) {
        return const LoginScreen();
      }

      // If authenticated, check user type
      if (_authProvider.isAdmin) {
        return const AdminDashboardScreen();
      } else if (_authProvider.isUser) {
        return const UserHomeScreen();
      }

      // Default to login screen if user type is unknown
      return const LoginScreen();
    });
  }
}
