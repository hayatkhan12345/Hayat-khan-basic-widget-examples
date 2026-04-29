// File: radio_widget.dart
// Purpose: Demonstrates Radio widget for single selection from options
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class RadioWidgetExample extends StatefulWidget {
  const RadioWidgetExample({super.key});

  @override
  State<RadioWidgetExample> createState() => _RadioWidgetExampleState();
}

class _RadioWidgetExampleState extends State<RadioWidgetExample> {
  String _selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radio Widget Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Radio - Single selection from a group',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Group title
              const Text(
                'Choose your favorite color:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Radio with label using Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio<String>(
                    value: 'Red',
                    groupValue: _selectedOption,
                    onChanged: (String? value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                  const Text('Red'),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'Green',
                    groupValue: _selectedOption,
                    onChanged: (String? value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                  const Text('Green'),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'Blue',
                    groupValue: _selectedOption,
                    onChanged: (String? value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                  const Text('Blue'),
                ],
              ),

              const SizedBox(height: 30),

              // Better UI using RadioListTile
              const Text('Payment Method:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              RadioListTile<String>(
                title: const Text('Credit Card'),
                subtitle: const Text('Pay with credit/debit card'),
                value: 'Credit Card',
                groupValue: _selectedOption,
                onChanged: (String? value) {
                  setState(() {
                    _selectedOption = value!;
                  });
                },
                secondary: const Icon(Icons.credit_card),
              ),
              RadioListTile<String>(
                title: const Text('PayPal'),
                subtitle: const Text('Pay with PayPal account'),
                value: 'PayPal',
                groupValue: _selectedOption,
                onChanged: (String? value) {
                  setState(() {
                    _selectedOption = value!;
                  });
                },
                secondary: const Icon(Icons.payment),
              ),
              RadioListTile<String>(
                title: const Text('Cash on Delivery'),
                subtitle: const Text('Pay when you receive'),
                value: 'COD',
                groupValue: _selectedOption,
                onChanged: (String? value) {
                  setState(() {
                    _selectedOption = value!;
                  });
                },
                secondary: const Icon(Icons.attach_money),
              ),

              const SizedBox(height: 30),

              // Display selected option
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green),
                ),
                child: Text(
                  'Selected: $_selectedOption',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}