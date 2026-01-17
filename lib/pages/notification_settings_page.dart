import 'package:flutter/material.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  bool alerts = true;
  bool screenTime = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Activity Alerts'),
            value: alerts,
            onChanged: (value) {
              setState(() => alerts = value);
            },
          ),
          SwitchListTile(
            title: const Text('Screen Time Reports'),
            value: screenTime,
            onChanged: (value) {
              setState(() => screenTime = value);
            },
          ),
        ],
      ),
    );
  }
}
