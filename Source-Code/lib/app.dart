import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

/// Root widget for APPLYA.
class ApplyaApp extends StatelessWidget {
  const ApplyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APPLYA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const LoginScreen(),
    );
  }
}
