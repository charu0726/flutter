import 'package:flutter/material.dart';

class SafeGuideScreen extends StatefulWidget {
  const SafeGuideScreen({super.key});

  @override
  State<SafeGuideScreen> createState() => _SafeGuideScreenState();
}

class _SafeGuideScreenState extends State<SafeGuideScreen> {
  bool isTesting = false;

  void startTest() {
    setState(() => isTesting = true);
    // Simulating a scan delay
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => isTesting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Distance Verified!")),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          children: [
            const Text(
              'Safe Distance Guide',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            // Eye-to-Phone Illustration
            Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: isTesting
                  ? const Center(child: CircularProgressIndicator())
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.visibility, size: 50, color: Colors.blue),
                  const Icon(Icons.compare_arrows, size: 30),
                  Icon(Icons.smartphone, size: 60, color: Colors.green[700]),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.check_circle, size: 80, color: Color(0xFF76FF03)),
            const Text(
              'perfect distance',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // Quick Tips Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.cyan[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.indigoAccent[100],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text('Quick tips', style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 10),
                  const Text('• least 40 cm away from your screen'),
                  const Text('• sit in a well lit area'),
                ],
              ),
            ),
            const Spacer(),
            // Bottom Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: startTest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF76FF03),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Test Again'),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan[200],
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('learn more'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}