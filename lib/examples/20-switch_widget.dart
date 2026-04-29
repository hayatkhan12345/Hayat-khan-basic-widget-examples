// File: switch_widget.dart
// Purpose: Demonstrates Switch widget for on/off toggles
// Widget Type: Material Widget

import 'package:flutter/material.dart';

class SwitchWidgetExample extends StatefulWidget {
  const SwitchWidgetExample({super.key});

  @override
  State<SwitchWidgetExample> createState() => _SwitchWidgetExampleState();
}

class _SwitchWidgetExampleState extends State<SwitchWidgetExample> {
  bool _isWifiEnabled = true;
  bool _isBluetoothEnabled = false;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Switch Widget Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Switch - On/Off toggle widget',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),

              // Basic Switch
              const Text('Settings:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // WiFi switch
              SwitchListTile(
                title: const Text('Wi-Fi'),
                subtitle: const Text('Connect to wireless networks'),
                value: _isWifiEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isWifiEnabled = value;
                  });
                },
                secondary: const Icon(Icons.wifi),
                activeColor: Colors.blue,
              ),

              // Bluetooth switch
              SwitchListTile(
                title: const Text('Bluetooth'),
                subtitle: const Text('Connect to Bluetooth devices'),
                value: _isBluetoothEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isBluetoothEnabled = value;
                  });
                },
                secondary: const Icon(Icons.bluetooth),
                activeColor: Colors.blue,
              ),

              // Dark Mode switch
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Enable dark theme'),
                value: _isDarkMode,
                onChanged: (bool value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
                secondary: const Icon(Icons.dark_mode),
                activeColor: Colors.blue,
              ),

              const SizedBox(height: 30),

              // Show status
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isDarkMode ? Colors.grey.shade800 : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      'Current Status:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Wi-Fi: ${_isWifiEnabled ? "ON" : "OFF"}\n'
                      'Bluetooth: ${_isBluetoothEnabled ? "ON" : "OFF"}\n'
                      'Dark Mode: ${_isDarkMode ? "ON" : "OFF"}',
                      style: TextStyle(
                        fontSize: 14,
                        color: _isDarkMode ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}