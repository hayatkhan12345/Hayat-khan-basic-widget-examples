// File: scaffold_widget.dart
// Purpose: Demonstrates Scaffold widget (basic material design layout)
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class ScaffoldWidgetExample extends StatelessWidget {
  const ScaffoldWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scaffold Widget'),
        backgroundColor: Colors.teal,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.web, size: 60, color: Colors.teal),
            SizedBox(height: 10),
            Text(
              'Scaffold provides the basic structure:',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 5),
            Text('• AppBar at top\n• Body area\n• BottomNavigationBar\n• FloatingActionButton'),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('FAB Clicked!')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}