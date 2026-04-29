// File: text_widget.dart
// Purpose: Demonstrates the Text widget for displaying styled text
// Widget Type: Basic Widget

import 'package:flutter/material.dart';

class TextWidgetExample extends StatelessWidget {
  const TextWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text Widget Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Simple Text
              const Text('Hello Flutter'),
              const SizedBox(height: 20),

              // Styled Text with TextStyle
              const Text(
                'Hello Flutter',
                style: TextStyle(
                  fontSize: 32,      // Large font size
                  fontWeight: FontWeight.bold,  // Bold text
                  color: Colors.blue,           // Blue color
                ),
              ),
              const SizedBox(height: 20),

              // Multiple styles example
              Text(
                'Flutter is Amazing!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepPurple.shade700,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),

              // Text with background and decoration
              Container(
                color: Colors.yellow.shade100,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Decorated Text',
                    style: TextStyle(
                      fontSize: 20,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.red,
                      decorationThickness: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}