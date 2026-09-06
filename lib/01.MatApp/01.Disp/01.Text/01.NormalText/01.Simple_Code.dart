import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleTextApp());
}

class SimpleTextApp extends StatelessWidget {
  const SimpleTextApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          // The fundamental Text widget with basic string and styling
          child: Text(
            'Hello, Flutter Text!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
        ),
      ),
    );
  }
}
