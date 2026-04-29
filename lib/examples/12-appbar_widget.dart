// File: appbar_widget.dart
// Purpose: Demonstrates AppBar widget (top application bar)
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class AppBarWidgetExample extends StatelessWidget {
  const AppBarWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with various properties
      appBar: AppBar(
        title: const Text('AppBar Widget Example'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 8,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search clicked')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Container(
            color: Colors.deepPurple.shade300,
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Bottom Tab Area'),
              ),
            ),
          ),
        ),
      ),
      body: const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('AppBar Features:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('• Title'),
                Text('• Leading (back button)'),
                Text('• Actions (icons)'),
                Text('• Bottom widget'),
                Text('• Center title'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}