// File: icon_button_widget.dart
// Purpose: Demonstrates IconButton widget (icon as clickable button)
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class IconButtonWidgetExample extends StatefulWidget {
  const IconButtonWidgetExample({super.key});

  @override
  State<IconButtonWidgetExample> createState() => _IconButtonWidgetExampleState();
}

class _IconButtonWidgetExampleState extends State<IconButtonWidgetExample> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IconButton Widget Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'IconButton - Icon that responds to taps',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Like button example
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    size: 50,
                    color: _isLiked ? Colors.red : Colors.grey,
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  _isLiked ? 'Liked!' : 'Not liked',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Row of IconButtons
            const Text('Various IconButtons:'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => _showMessage('Camera'),
                  icon: const Icon(Icons.camera_alt, size: 40),
                ),
                IconButton(
                  onPressed: () => _showMessage('Gallery'),
                  icon: const Icon(Icons.photo, size: 40),
                ),
                IconButton(
                  onPressed: () => _showMessage('Share'),
                  icon: const Icon(Icons.share, size: 40),
                ),
                IconButton(
                  onPressed: () => _showMessage('Delete'),
                  icon: const Icon(Icons.delete, size: 40),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action icon pressed')),
    );
  }
}