import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_screen.dart';

class GharKhojApp extends StatelessWidget {
  const GharKhojApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GharKhoj',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color(0xFF16866A),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF16866A)),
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
