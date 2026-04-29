// File: text_rich_widget.dart
// Purpose: Demonstrates Text.rich widget for text with multiple styles
// Widget Type: Basic Widget

import 'package:flutter/material.dart';

class TextRichWidgetExample extends StatelessWidget {
  const TextRichWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text.rich Widget Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Text.rich with TextSpan children
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Hello ',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.blue,
                      ),
                    ),
                    TextSpan(
                      text: 'Flutter ',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    TextSpan(
                      text: 'World!',
                      style: TextStyle(
                        fontSize: 24,
                        fontStyle: FontStyle.italic,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // More complex example with different styles
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'I ❤️ ',
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                    TextSpan(
                      text: 'Flutter',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(
                      text: ' Development',
                      style: TextStyle(fontSize: 20, color: Colors.purple),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Example with WidgetSpan (adding icons inside text)
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Press ',
                      style: TextStyle(fontSize: 18),
                    ),
                    WidgetSpan(
                      child: Icon(Icons.favorite, size: 20, color: Colors.red),
                    ),
                    const TextSpan(
                      text: ' to like',
                      style: TextStyle(fontSize: 18),
                    ),
                    const TextSpan(
                      text: ' Flutter',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}