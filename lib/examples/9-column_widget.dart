// File: column_widget.dart
// Purpose: Demonstrates Column widget for vertical arrangement
// Widget Type: Layout Widget

import 'package:flutter/material.dart';

class ColumnWidgetExample extends StatelessWidget {
  const ColumnWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Column Widget Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Column arranges children vertically',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              _buildColoredBox(Colors.red, 'Top'),
              const SizedBox(height: 10),
              _buildColoredBox(Colors.green, 'Middle'),
              const SizedBox(height: 10),
              _buildColoredBox(Colors.blue, 'Bottom'),

              const SizedBox(height: 30),

              const Text('Different MainAxisAlignments:'),
              const SizedBox(height: 10),

              // Column with spaceEvenly
              Container(
                color: Colors.grey.shade200,
                height: 150,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('Item A'),
                    Text('Item B'),
                    Text('Item C'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColoredBox(Color color, String text) {
    return Container(
      width: 200,
      height: 50,
      color: color,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}