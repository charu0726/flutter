import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'database/database_helper.dart';
import 'models/user_model.dart';
import 'models/usage_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint('APP STARTED');

  final db = DatabaseHelper.instance;

  try {
    await db.insertUser({
      'username': 'Charu',
      'email': 'charu@gmail.com',
      'password': '123456',
    });
    debugPrint('USER INSERTED');
  } catch (e) {
    debugPrint('USER ALREADY EXISTS');
  }

  UserModel? user = await db.loginUser('charu@gmail.com', '123456');

  if (user != null) {
    debugPrint('LOGIN SUCCESSFUL');
    debugPrint('WELCOME ${user.username}');

    await db.insertUsage(
      userId: user.userId,
      logType: 'screen_time',
      value: 120,
    );

    await db.insertUsage(
      userId: user.userId,
      logType: 'alert',
      value: 1,
    );

    List<UsageModel> report = await db.getMonthlyReport(user.userId);

    for (var row in report) {
      debugPrint('Month: ${row.month}');
      debugPrint('Total Events: ${row.totalEvents}');
      debugPrint('Total Value: ${row.totalValue}');
    }
  } else {
    debugPrint('INVALID EMAIL OR PASSWORD');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'SQLite Backend Test Running',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
=======
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/user_dashboard.dart';
import 'pages/parent_setup_page.dart';
import 'pages/settings_screen.dart';

void main() {
  runApp(const VisionGuardApp());
}

class VisionGuardApp extends StatelessWidget {
  const VisionGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const UserDashboard(),
        '/parentSetup': (context) => const ParentSetupPage(),
      },
>>>>>>> origin/flutter-frontend
    );
  }
}
