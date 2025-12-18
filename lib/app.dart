import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habit Game',
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
