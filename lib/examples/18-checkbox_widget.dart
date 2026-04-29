// File: checkbox_widget.dart
// Purpose: Demonstrates Checkbox widget for boolean selection
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class CheckboxWidgetExample extends StatefulWidget {
  const CheckboxWidgetExample({super.key});

  @override
  State<CheckboxWidgetExample> createState() => _CheckboxWidgetExampleState();
}

class _CheckboxWidgetExampleState extends State<CheckboxWidgetExample> {
  bool _isChecked1 = false;
  bool _isChecked2 = false;
  bool _isChecked3 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkbox Widget Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Checkbox - Toggle for boolean values',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Checkbox with label
              Row(
                children: [
                  Checkbox(
                    value: _isChecked1,
                    onChanged: (bool? value) {
                      setState(() {
                        _isChecked1 = value ?? false;
                      });
                    },
                  ),
                  const Text('Enable notifications'),
                ],
              ),

              // Checkbox tile with better UI
              CheckboxListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Enable dark theme'),
                value: _isChecked2,
                onChanged: (bool? value) {
                  setState(() {
                    _isChecked2 = value ?? false;
                  });
                },
                secondary: const Icon(Icons.dark_mode),
              ),

              CheckboxListTile(
                title: const Text('Auto-save'),
                subtitle: const Text('Save data automatically'),
                value: _isChecked3,
                onChanged: (bool? value) {
                  setState(() {
                    _isChecked3 = value ?? false;
                  });
                },
                secondary: const Icon(Icons.save),
              ),

              const SizedBox(height: 30),

              // Show selected options
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Selected:\n'
                  'Notifications: ${_isChecked1 ? "ON" : "OFF"}\n'
                  'Dark Mode: ${_isChecked2 ? "ON" : "OFF"}\n'
                  'Auto-save: ${_isChecked3 ? "ON" : "OFF"}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}