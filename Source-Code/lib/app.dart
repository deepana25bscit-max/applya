import 'package:flutter/material.dart';

/// Root widget for APPLYA.
/// Full theming and navigation will be implemented in Milestone M1.
class ApplyaApp extends StatelessWidget {
  const ApplyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APPLYA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E40AF)),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('APPLYA — Government Services Application Organizer'),
        ),
      ),
    );
  }
}
