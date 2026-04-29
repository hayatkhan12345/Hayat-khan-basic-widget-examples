// File: center_widget.dart
// Purpose: Demonstrates Center widget to center child widget
// Widget Type: Layout Widget

import 'package:flutter/material.dart';

class CenterWidgetExample extends StatelessWidget {
  const CenterWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Center Widget Example'),
      ),
      body: Container(
        color: Colors.grey.shade200,
        // Center widget centers its child
        child: const Center(
          child: Text(
            'This text is centered\nboth horizontally and vertically!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}