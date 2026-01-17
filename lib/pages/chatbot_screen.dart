import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  String? selectedAnswer;

  final Map<String, String> qaData = {
    "What is the recommended safe distance?":
        "The recommended safe distance from screens is about 40–50 cm (arm’s length).",

    "Why is keeping a safe distance important?":
        "Keeping a safe distance reduces eye strain, prevents dry eyes, and lowers the risk of digital eye fatigue.",

    "How can I improve my screen habits?":
        "Follow the 20-20-20 rule, blink often, reduce brightness, and avoid screens before sleep.",

    "How can parents track usage?":
        "Parents can monitor screen time, receive alerts, and view reports through the Vision Guard parent dashboard."
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vision Guard AI"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // BOT REMARK
            Row(
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.smart_toy, color: Colors.white),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Hi! I'm your Vision Guard assistant.\nHow can I help you today?",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Suggested Questions",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // QUESTIONS LIST
            ...qaData.keys.map((question) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: Text(question),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    setState(() {
                      selectedAnswer = qaData[question];
                    });
                  },
                ),
              );
            }).toList(),

            const SizedBox(height: 20),

            // ANSWER BOX
            if (selectedAnswer != null)
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.chat, color: Colors.blue),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        selectedAnswer!,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),

            const Spacer(),

            // MORE INFO BUTTON
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    selectedAnswer =
                        "Vision Guard helps reduce eye strain, track screen usage, and promote healthy digital habits.";
                  });
                },
                child: const Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  child: Text("MORE INFO"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
