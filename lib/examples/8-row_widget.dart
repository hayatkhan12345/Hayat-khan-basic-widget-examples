// File: row_widget.dart
// Purpose: Demonstrates Row widget for horizontal arrangement
// Widget Type: Layout Widget

import 'package:flutter/material.dart';

class RowWidgetExample extends StatelessWidget {
  const RowWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Row Widget Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Row arranges children horizontally'),
            const SizedBox(height: 20),

            // Basic Row
            Container(
              color: Colors.grey.shade200,
              child: const Row(
                children: [
                  Text('Item 1'),
                  SizedBox(width: 20),
                  Text('Item 2'),
                  SizedBox(width: 20),
                  Text('Item 3'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Row with MainAxisAlignment
            const Text('MainAxisAlignment.spaceEvenly:'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColoredBox(Colors.red),
                _buildColoredBox(Colors.green),
                _buildColoredBox(Colors.blue),
              ],
            ),
            const SizedBox(height: 20),

            const Text('MainAxisAlignment.spaceBetween:'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildColoredBox(Colors.orange),
                _buildColoredBox(Colors.purple),
                _buildColoredBox(Colors.teal),
              ],
            ),
            const SizedBox(height: 20),

            const Text('CrossAxisAlignment.center (vertical alignment):'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildColoredBox(Colors.pink, height: 30),
                _buildColoredBox(Colors.indigo, height: 60),
                _buildColoredBox(Colors.cyan, height: 45),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColoredBox(Color color, {double height = 50}) {
    return Container(
      width: 60,
      height: height,
      color: color,
      child: Center(
        child: Text(
          color.toString().substring(14, 18),
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}