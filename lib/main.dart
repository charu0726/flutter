import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/user_dashboard.dart';
import 'pages/parent_setup_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VisionGuardApp());
}

class VisionGuardApp extends StatelessWidget {
  const VisionGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vision Guard',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const UserDashboard(),
        '/parentSetup': (context) => const ParentSetupPage(),
      },
    );
  }
}

