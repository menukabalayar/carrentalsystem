
import 'package:carrentalsystem/pages/login_page.dart';
import 'package:carrentalsystem/pages/onboarding_page.dart';
import 'package:carrentalsystem/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DriveEasy',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const OnboardingPage(),
    );
  }
}