// File: text_button_widget.dart
// Purpose: Demonstrates TextButton widget (flat text button)
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class TextButtonWidgetExample extends StatefulWidget {
  const TextButtonWidgetExample({super.key});

  @override
  State<TextButtonWidgetExample> createState() => _TextButtonWidgetExampleState();
}

class _TextButtonWidgetExampleState extends State<TextButtonWidgetExample> {
  String _message = 'Tap a button';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TextButton Widget Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'TextButton - Flat button without elevation',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Basic TextButton
            TextButton(
              onPressed: () {
                setState(() {
                  _message = 'Basic button clicked';
                });
              },
              child: const Text('Basic TextButton'),
            ),
            const SizedBox(height: 10),

            // Styled TextButton
            TextButton(
              onPressed: () {
                setState(() {
                  _message = 'Styled button clicked';
                });
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue,
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: const Text('Styled TextButton'),
            ),
            const SizedBox(height: 30),

            // Display message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _message,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}