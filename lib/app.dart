
import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';
import 'pages/onboarding_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/dashboard_page.dart';

class GharKhojApp extends StatelessWidget {
  const GharKhojApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GharKhoj',
      theme: ThemeData(
        primaryColor: const Color(0xFF16866A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16866A),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
