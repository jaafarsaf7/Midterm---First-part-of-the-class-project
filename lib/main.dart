import 'package:flutter/material.dart';

void main() {
  // Entry point for the app
  runApp(const ToggleApp());
}

class ToggleApp extends StatelessWidget {
  const ToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Wrap the home in MaterialApp for theming, routing, and debug banner control
    return MaterialApp(
      title: 'Toggle Message Demo',
      debugShowCheckedModeBanner: false,
      home: const ToggleHome(),
    );
  }
}

class ToggleHome extends StatefulWidget {
  const ToggleHome({super.key});

  @override
  State<ToggleHome> createState() => _ToggleHomeState();
}

class _ToggleHomeState extends State<ToggleHome> {
  // Simple boolean state to track which message to show
  bool showFirst = true;

  // Two preset messages we will toggle between
  final String firstMessage = 'Hello from Flutter. Keep going.';
  final String secondMessage = 'Switch flipped. You got this.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Non-white background to meet the requirement
      backgroundColor: Colors.blueGrey.shade200,
      body: SafeArea(
        // Center keeps content visually balanced on various screen sizes
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            // Column stacks the message "box" and the toggle button vertically
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Message container styled like a simple text box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      // Light shadow for depth and legibility
                      BoxShadow(
                        blurRadius: 8,
                        offset: Offset(0, 4),
                        color: Color.fromARGB(60, 0, 0, 0),
                      ),
                    ],
                  ),
                  child: Text(
                    // Choose the text based on the boolean flag
                    showFirst ? firstMessage : secondMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Toggle button makes state change explicit to the user
                ElevatedButton.icon(
                  onPressed: () {
                    // Flip the flag and trigger a rebuild to update the UI
                    setState(() {
                      showFirst = !showFirst;
                    });
                  },
                  icon: const Icon(Icons.sync),
                  label: const Text('Toggle Message'),
                  style: ElevatedButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    textStyle: const TextStyle(fontSize: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
