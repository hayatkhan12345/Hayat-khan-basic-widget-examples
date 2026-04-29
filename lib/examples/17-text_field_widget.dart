// File: text_field_widget.dart
// Purpose: Demonstrates TextField widget for text input
// Widget Type: Basic Widget

import 'package:flutter/material.dart';

class TextFieldWidgetExample extends StatefulWidget {
  const TextFieldWidgetExample({super.key});

  @override
  State<TextFieldWidgetExample> createState() => _TextFieldWidgetExampleState();
}

class _TextFieldWidgetExampleState extends State<TextFieldWidgetExample> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _displayText = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TextField Widget Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'TextField - Input field for user text',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Basic TextField
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'Enter your name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Email TextField with validation
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Submit Button
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _displayText = 'Hello, ${_nameController.text}!\nEmail: ${_emailController.text}';
                });
              },
              child: const Text('Submit'),
            ),
            const SizedBox(height: 30),

            // Display submitted text
            if (_displayText.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green),
                ),
                child: Text(
                  _displayText,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}