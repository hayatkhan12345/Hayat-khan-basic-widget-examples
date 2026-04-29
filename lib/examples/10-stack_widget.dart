// File: stack_widget.dart
// Purpose: Demonstrates Stack widget for overlapping widgets
// Widget Type: Layout Widget

import 'package:flutter/material.dart';

class StackWidgetExample extends StatelessWidget {
  const StackWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stack Widget Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Stack allows widgets to overlap'),
            const SizedBox(height: 20),

            // Stack example
            Stack(
              alignment: Alignment.center,
              children: [
                // Background - Large circle
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
                // Middle - Square
                Container(
                  width: 150,
                  height: 150,
                  color: Colors.green,
                ),
                // Top - Small circle
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'Top!',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Positioned widgets inside Stack
            const Text('Using Positioned for exact placement:'),
            const SizedBox(height: 20),
            Container(
              width: 250,
              height: 250,
              color: Colors.grey.shade200,
              child: Stack(
                children: [
                  Container(color: Colors.blue.shade100),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.red,
                      child: const Text('Top Left'),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.green,
                      child: const Text('Bottom Right'),
                    ),
                  ),
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: Icon(Icons.star, color: Colors.amber, size: 40),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}