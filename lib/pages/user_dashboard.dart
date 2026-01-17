import 'package:flutter/material.dart';
import '../user_data.dart';
import 'stats_screen.dart';
import 'safe_guide_screen.dart';
import 'chatbot_screen.dart';
import 'settings_screen.dart';
import 'child_list_screen.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final List<_DashboardItem> items = [
      _DashboardItem(
        label: 'View Stats',
        icon: Icons.bar_chart,
        colors: isDark
            ? [Colors.deepOrange.shade700, Colors.brown.shade700]
            : [Colors.redAccent, Colors.orangeAccent],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const StatsScreen(title: 'Your Stats'),
            ),
          );
        },
      ),
      _DashboardItem(
        label: 'Chatbot',
        icon: Icons.smart_toy,
        colors: isDark
            ? [Colors.deepPurple.shade700, Colors.purple.shade900]
            : [Colors.purple, Colors.deepPurple],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ChatbotScreen()),
          );
        },
      ),
      _DashboardItem(
        label: 'Safe Guide',
        icon: Icons.check_circle_outline,
        colors: isDark
            ? [Colors.amber.shade800, Colors.orange.shade900]
            : [Colors.amber, Colors.orangeAccent],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SafeGuideScreen()),
          );
        },
      ),
      _DashboardItem(
        label: 'Settings',
        icon: Icons.settings,
        colors: isDark
            ? [Colors.blueGrey.shade700, Colors.grey.shade800]
            : [Colors.blueGrey, Colors.grey],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          );
        },
      ),
    ];

    if (isParent) {
      items.insert(
        2,
        _DashboardItem(
          label: 'Child Stats',
          icon: Icons.group,
          colors: isDark
              ? [Colors.blue.shade700, Colors.indigo.shade900]
              : [Colors.blueAccent, Colors.lightBlueAccent],
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ChildListScreen(),
              ),
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'VISION GUARD',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),

      // 🔥 THEME-AWARE BACKGROUND
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    theme.colorScheme.surface,
                    theme.colorScheme.background,
                  ]
                : const [
                    Color(0xFFE8F8F5),
                    Color(0xFFFDFEFE),
                    Color(0xFFEAF2F8),
                  ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isParent ? 'Parent Dashboard' : 'User Dashboard',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                isParent
                    ? 'Monitor and guide your child safely'
                    : 'Track your screen habits wisely',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 25),
              Expanded(
                child: GridView.builder(
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: item.onTap,
                      child: _DashboardCard(item: item),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final _DashboardItem item;

  const _DashboardCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: item.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, size: 42, color: theme.colorScheme.onPrimary),
          const SizedBox(height: 10),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardItem {
  final String label;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;

  _DashboardItem({
    required this.label,
    required this.icon,
    required this.colors,
    required this.onTap,
  });
}
