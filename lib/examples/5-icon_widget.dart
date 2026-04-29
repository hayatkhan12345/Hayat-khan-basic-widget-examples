// File: icon_widget.dart
// Purpose: Demonstrates Icon widget for displaying icons
// Widget Type: Basic Widget

import 'package:flutter/material.dart';

class IconWidgetExample extends StatelessWidget {
  const IconWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Icon Widget Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Material Icons',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Different sizes and colors
            const Icon(Icons.star, size: 30, color: Colors.amber),
            const SizedBox(height: 10),
            const Icon(Icons.favorite, size: 50, color: Colors.red),
            const SizedBox(height: 10),
            const Icon(Icons.thumb_up, size: 40, color: Colors.blue),
            const SizedBox(height: 10),

            // Icon with background using Container
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(12),
              child: const Icon(Icons.person, size: 40, color: Colors.blue),
            ),
            const SizedBox(height: 20),

            // Row of icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.music_note, size: 40, color: Colors.purple),
                SizedBox(width: 20),
                Icon(Icons.videocam, size: 40, color: Colors.green),
                SizedBox(width: 20),
                Icon(Icons.photo_camera, size: 40, color: Colors.orange),
              ],
            ),
            const SizedBox(height: 20),

            // Icon with text label
            Column(
              children: const [
                Icon(Icons.home, size: 30, color: Colors.grey),
                SizedBox(height: 5),
                Text('Home'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}