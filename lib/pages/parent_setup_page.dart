import 'package:flutter/material.dart';
import '../user_data.dart';

class ParentSetupPage extends StatefulWidget {
  const ParentSetupPage({super.key});

  @override
  State<ParentSetupPage> createState() => _ParentSetupPageState();
}

class _ParentSetupPageState extends State<ParentSetupPage> {
  final TextEditingController childController = TextEditingController();
  final List<String> children = [];

  void addChild() {
    final name = childController.text.trim();
    if (name.isNotEmpty) {
      setState(() {
        children.add(name);
        childController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Children'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Child Username',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: childController,
                    decoration: const InputDecoration(
                      hintText: 'Enter child username',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: addChild,
                  child: const Text('Add'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: children.isEmpty
                  ? const Text('No children added yet')
                  : ListView.builder(
                itemCount: children.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(children[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          children.removeAt(index);
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: () {
                parentChildren = children; // save globally
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }
}
