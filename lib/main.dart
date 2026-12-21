import 'package:flutter/material.dart';

import 'models/user_role.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/session_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final token = await SessionService.getToken();
  final role = await SessionService.getRole();
  runApp(MyApp(role: token != null ? role : null));
}

class MyApp extends StatelessWidget {
  final UserRole? role;

  const MyApp({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: role == null ? const LoginScreen() : HomeScreen(role: role!),
    );
  }
}
