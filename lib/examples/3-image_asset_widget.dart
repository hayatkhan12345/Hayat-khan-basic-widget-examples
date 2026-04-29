// File: image_asset_widget.dart
// Purpose: Demonstrates Image.asset widget for local images
// Widget Type: Basic Widget
// NOTE: Add an image to assets/images/sample.jpg and update pubspec.yaml

import 'package:flutter/material.dart';

class ImageAssetWidgetExample extends StatelessWidget {
  const ImageAssetWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image.asset Widget Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Local Image Example',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Note: To use this, you need to:
            // 1. Create assets/images/ folder
            // 2. Add an image named 'sample.jpg'
            // 3. Update pubspec.yaml with assets section
            Image.asset(
              'assets/images/hayat.png', // Path to image
              width: 200,
              height: 200,
              fit: BoxFit.cover, // How to fit image in frame
            ),
            const SizedBox(height: 20),

            // Alternative: If you don't have an image, use a placeholder
            Container(
              width: 200,
              height: 200,
              color: Colors.grey.shade300,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 50, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Add image to assets/images/sample.jpg'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
