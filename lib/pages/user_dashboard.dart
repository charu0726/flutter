import 'package:flutter/material.dart';
import 'stats_screen.dart';
import '../user_data.dart';
import 'child_list_screen.dart';
import 'safe_guide_screen.dart';
import 'chatbot_screen.dart';
import 'settings_screen.dart';



class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[600],
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white70),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white70),
          SizedBox(width: 15),
          Icon(Icons.share_outlined, color: Colors.white70),
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.white70),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text(
                'VISION GUARD',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              const Text(
                'User DashBoard',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF27AE60),
                ),
              ),
              const SizedBox(height: 40),

              // First Row
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const StatsScreen(title: 'Your Stats'),
                          ),
                        );
                      },
                      child: _buildDashboardCard(
                        label: 'View Stats',
                        icon: Icons.bar_chart,
                        colors: [Colors.redAccent, Colors.orangeAccent],
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChatbotScreen(),
                        ),
                      );
                    },
                    child: _buildDashboardCard(
                      label: 'Chatbot',
                      icon: Icons.smart_toy,
                      colors: [Colors.purple, Colors.deepPurple],
                    ),
                  ),

                ],
              ),
              const SizedBox(height: 15),

              // Second Row
              Row(
                children: [
                  Expanded(
                    child: _buildDashboardCard(
                      label: 'parental control',
                      icon: Icons.lock_outline,
                      colors: [Colors.yellow[600]!, Colors.orangeAccent],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SafeGuideScreen(),
                          ),
                        );
                      },
                      child: _buildDashboardCard(
                        label: 'safe guide',
                        icon: Icons.check_circle_outline,
                        colors: [Colors.yellow[600]!, Colors.orangeAccent],
                      ),
                    ),
                  ),

                ],
              ),
              if (isParent) ...[
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ChildListScreen(children: parentChildren),
                            ),
                          );
                        },
                        child: _buildDashboardCard(
                          label: 'Child Stats',
                          icon: Icons.group,
                          colors: [Colors.blueAccent, Colors.lightBlueAccent],
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 15),

              // Bottom Centered Card
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SettingsScreen(),
                    ),
                  );
                },
                child: _buildDashboardCard(
                  label: 'Settings',
                  icon: Icons.settings,
                  colors: [Colors.grey, Colors.blueGrey],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard({
    required String label,
    required IconData icon,
    required List<Color> colors,
  }) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.black87),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}