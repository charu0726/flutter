import 'package:flutter/material.dart';
import 'stats_screen.dart';

class ChildListScreen extends StatelessWidget {
  final List<String> children;

  const ChildListScreen({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Child Stats'),
        backgroundColor: Colors.green,
      ),
      body: children.isEmpty
          ? const Center(child: Text('No children added'))
          : ListView.builder(
        itemCount: children.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(children[index]),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StatsScreen(
                    title: '${children[index]} Stats',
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
