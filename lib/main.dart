// ============================================================
// Project: Basic and Layout Widgets in Flutter
// University Assignment
// ============================================================
//
// INTRODUCTION TO FLUTTER WIDGETS:
// ============================================================
// Everything in Flutter is a Widget! Widgets are the building blocks
// of a Flutter application's UI.
//
// DIFFERENCES BETWEEN WIDGET TYPES:
// ============================================================
//
// 1. BASIC WIDGETS:
//    - Simple widgets that display content or handle user input
//    - Examples: Text, Icon, Image, Button, TextField
//    - Purpose: Show information or get input from users
//
// 2. LAYOUT WIDGETS:
//    - Organize and arrange other widgets on screen
//    - Examples: Container, Row, Column, Stack, Center
//    - Purpose: Control position, size, and arrangement of widgets
//
// 3. MATERIAL WIDGETS:
//    - Follow Google's Material Design guidelines
//    - Examples: Scaffold, AppBar, FloatingActionButton
//    - Purpose: Provide modern, consistent UI with built-in styling
//
// ============================================================

import 'package:flutter/material.dart';

// Import all example screens
import 'examples/1-text_widget.dart';
import 'examples/2-text_rich_widget.dart';
import 'examples/3-image_asset_widget.dart';
import 'examples/4-image_network_widget.dart';
import 'examples/5-icon_widget.dart';
import 'examples/6-container_widget.dart';
import 'examples/7-center_widget.dart';
import 'examples/8-row_widget.dart';
import 'examples/9-column_widget.dart';
import 'examples/10-stack_widget.dart';
import 'examples/11-scaffold_widget.dart';
import 'examples/12-appbar_widget.dart';
import 'examples/13-elevated_button_widget.dart';
import 'examples/14-text_button_widget.dart';
import 'examples/15-floating_action_button_widget.dart';
import 'examples/16-icon_button_widget.dart';
import 'examples/17-text_field_widget.dart';
import 'examples/18-checkbox_widget.dart';
import 'examples/19-radio_widget.dart';
import 'examples/20-switch_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// Home Screen - Shows list of all widgets
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Basic & Layout Widgets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Section
          Card(
            color: Colors.blue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📱 Flutter Widgets Demo',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This app demonstrates 20 different Flutter widgets\n'
                    'Tap any item below to see the example.',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Basic Widgets Section
          const Text(
            '✨ Basic Widgets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildWidgetItem(
            context,
            title: 'Text Widget',
            subtitle: 'Display styled text on screen',
            icon: Icons.title,
            screen: const TextWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Text.rich Widget',
            subtitle: 'Text with multiple styles',
            icon: Icons.format_paint,
            screen: const TextRichWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Image.asset Widget',
            subtitle: 'Display local images',
            icon: Icons.image,
            screen: const ImageAssetWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Image.network Widget',
            subtitle: 'Display images from URL',
            icon: Icons.cloud_download,
            screen: const ImageNetworkWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Icon Widget',
            subtitle: 'Display Material Icons',
            icon: Icons.star,
            screen: const IconWidgetExample(),
          ),
          const SizedBox(height: 16),

          // Layout Widgets Section
          const Text(
            '📐 Layout Widgets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildWidgetItem(
            context,
            title: 'Container Widget',
            subtitle: 'Box with decoration and positioning',
            icon: Icons.crop_square,
            screen: const ContainerWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Center Widget',
            subtitle: 'Centers child widget',
            icon: Icons.center_focus_strong,
            screen: const CenterWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Row Widget',
            subtitle: 'Horizontal arrangement',
            icon: Icons.view_day,
            screen: const RowWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Column Widget',
            subtitle: 'Vertical arrangement',
            icon: Icons.view_column,
            screen: const ColumnWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Stack Widget',
            subtitle: 'Overlap widgets',
            icon: Icons.layers,
            screen: const StackWidgetExample(),
          ),
          const SizedBox(height: 16),

          // Material Widgets Section
          const Text(
            '🎨 Material Widgets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildWidgetItem(
            context,
            title: 'Scaffold Widget',
            subtitle: 'Basic material design layout',
            icon: Icons.web,
            screen: const ScaffoldWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'AppBar Widget',
            subtitle: 'Top app bar',
            icon: Icons.apps,
            screen: const AppBarWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'ElevatedButton Widget',
            subtitle: 'Raised button with elevation',
            icon: Icons.smart_button,
            screen: const ElevatedButtonWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'TextButton Widget',
            subtitle: 'Flat text button',
            icon: Icons.text_fields,
            screen: const TextButtonWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'FloatingActionButton',
            subtitle: 'Circular action button',
            icon: Icons.add_circle,
            screen: const FloatingActionButtonWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'IconButton Widget',
            subtitle: 'Icon as clickable button',
            icon: Icons.touch_app,
            screen: const IconButtonWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'TextField Widget',
            subtitle: 'Text input field',
            icon: Icons.edit,
            screen: const TextFieldWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Checkbox Widget',
            subtitle: 'Boolean selection toggle',
            icon: Icons.check_box,
            screen: const CheckboxWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Radio Widget',
            subtitle: 'Single selection from options',
            icon: Icons.radio_button_checked,
            screen: const RadioWidgetExample(),
          ),
          _buildWidgetItem(
            context,
            title: 'Switch Widget',
            subtitle: 'On/Off toggle',
            icon: Icons.toggle_on,
            screen: const SwitchWidgetExample(),
          ),
        ],
      ),
    );
  }

  // Helper method to build each list item
  Widget _buildWidgetItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Widget screen,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
      ),
    );
  }
}