import 'package:flutter/material.dart';
import '../user_data.dart';

class ParentSetupPage extends StatefulWidget {
  const ParentSetupPage({super.key});

  @override
  State<ParentSetupPage> createState() => _ParentSetupPageState();
}

class _ParentSetupPageState extends State<ParentSetupPage> {
  final TextEditingController childEmailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  final List<String> children = [];

  // STEP 1: SEND OTP (DEMO)
  void sendOtp() {
    final email = childEmailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid email')),
      );
      return;
    }

    // Generate 4-digit OTP (demo)
    generatedOtp =
        (1000 + (DateTime.now().millisecondsSinceEpoch % 9000)).toString();
    pendingChildEmail = email;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('OTP sent to $email : $generatedOtp')),
    );
  }

  // STEP 2: VERIFY OTP & ADD CHILD
  void verifyOtpAndAddChild() {
    if (otpController.text.trim() == generatedOtp &&
        pendingChildEmail != null) {
      setState(() {
        children.add(pendingChildEmail!);
        pendingChildEmail = null;
        generatedOtp = null;
        childEmailController.clear();
        otpController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Child added successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid OTP')),
      );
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
              'Add Child Email',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // CHILD EMAIL
            TextField(
              controller: childEmailController,
              decoration: const InputDecoration(
                hintText: 'Enter child email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // SEND OTP BUTTON
            ElevatedButton(
              onPressed: sendOtp,
              child: const Text('Send OTP'),
            ),

            const SizedBox(height: 10),

            // OTP FIELD
            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                hintText: 'Enter OTP',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // VERIFY BUTTON
            ElevatedButton(
              onPressed: verifyOtpAndAddChild,
              child: const Text('Verify & Add Child'),
            ),

            const SizedBox(height: 20),

            // CHILD LIST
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

            // OK BUTTON
            ElevatedButton(
              onPressed: () {
                parentChildren.clear();
                parentChildren.addAll(children);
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
