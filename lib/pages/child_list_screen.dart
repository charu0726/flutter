import 'package:flutter/material.dart';
import '../user_data.dart';
import 'stats_screen.dart';

class ChildListScreen extends StatelessWidget {
  const ChildListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Child Stats'),
      ),
      body: parentChildren.isEmpty
          ? const Center(child: Text('No children added'))
          : ListView.builder(
              itemCount: parentChildren.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(parentChildren[index]),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StatsScreen(
                          title: '${parentChildren[index]} Stats',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
