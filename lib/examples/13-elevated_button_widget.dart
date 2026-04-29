// File: elevated_button_widget.dart
// Purpose: Demonstrates ElevatedButton widget (raised button)
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class ElevatedButtonWidgetExample extends StatefulWidget {
  const ElevatedButtonWidgetExample({super.key});

  @override
  State<ElevatedButtonWidgetExample> createState() => _ElevatedButtonWidgetExampleState();
}

class _ElevatedButtonWidgetExampleState extends State<ElevatedButtonWidgetExample> {
  int _clickCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ElevatedButton Widget Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'ElevatedButton - Button with elevation/shadow',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Basic ElevatedButton
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _clickCount++;
                });
              },
              child: const Text('Click Me!'),
            ),
            const SizedBox(height: 20),

            // Styled ElevatedButton
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
              ),
              child: const Text('Styled Button'),
            ),
            const SizedBox(height: 20),

            // Button with icon
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.favorite),
              label: const Text('Like'),
            ),
            const SizedBox(height: 30),

            // Display click count
            Text(
              'Button clicked: $_clickCount times',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}