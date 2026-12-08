import 'package:flutter/material.dart';

void main() {
  runApp(const StackPracticeApp());
}

class StackPracticeApp extends StatelessWidget {
  const StackPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Widget')),
        body: Center(
          child: Stack(
            children: [
              // Bottom layer
              Container(width: 250, height: 250, color: Colors.blue),

              // Middle layer
              Container(width: 170, height: 170, color: Colors.orange),

              // Top layer
              Container(width: 90, height: 90, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
