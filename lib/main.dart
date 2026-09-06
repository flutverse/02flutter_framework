// Step 1: Import Flutter's UI toolkit
import 'package:flutter/widgets.dart';

// Step 2: The starting gate of Dart
void main() {
  // Step 3: Tell Flutter to start drawing the app on the screen
  runApp(
    // Step 4: Create a widget that draws a red square on the screen
     MyApp(),
  );
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFF0000),
      width: 100,
      height: 100,
    );
  }
}