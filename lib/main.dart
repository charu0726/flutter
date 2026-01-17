import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme_controller.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/user_dashboard.dart';
import 'pages/parent_setup_page.dart';
import 'pages/chatbot_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const VisionGuardApp(),
    ),
  );
}

class VisionGuardApp extends StatelessWidget {
  const VisionGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vision Guard',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeController.themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const UserDashboard(),
        '/parentSetup': (context) => const ParentSetupPage(),
        '/chatbot': (context) => const ChatbotScreen(),
      },
    );
  }
}
