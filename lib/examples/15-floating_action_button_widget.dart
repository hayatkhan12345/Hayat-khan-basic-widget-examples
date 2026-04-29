// File: floating_action_button_widget.dart
// Purpose: Demonstrates FloatingActionButton widget
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class FloatingActionButtonWidgetExample extends StatefulWidget {
  const FloatingActionButtonWidgetExample({super.key});

  @override
  State<FloatingActionButtonWidgetExample> createState() => _FloatingActionButtonWidgetExampleState();
}

class _FloatingActionButtonWidgetExampleState extends State<FloatingActionButtonWidgetExample> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Counter: $_counter')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FloatingActionButton Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'FAB - Circular button that "floats" above content',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            const Icon(Icons.add, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            Text(
              'Counter: $_counter',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        tooltip: 'Increment Counter',
      ),
    );
  }
}