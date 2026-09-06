// Step 1: Import Flutter's UI toolkit
import 'package:flutter/widgets.dart';

// Step 2: The starting gate of Dart
void main() {
  // Step 3: Tell Flutter to start drawing the app on the screen
  runApp(
    //Step 4: Custom named Class is used as the root widget of the application.
    const MyApp(),
  );
}

// Step 5: Create a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
class MyApp extends StatelessWidget {
  // Step 6: Define a constructor for the MyApp class that takes an optional key parameter and passes it to the superclass constructor.
  const MyApp({super.key});
  // Step 7: Override the build method to define the visual layout of the widget.
  @override
  // Step 8: The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // Step 9: Return a Text widget that displays the string 'My first named widget' on the screen.
    return const Text('My first named widget');
  }
}
