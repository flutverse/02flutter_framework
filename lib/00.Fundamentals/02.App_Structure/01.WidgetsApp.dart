// import the Flutter's core widgets and functionality.
import 'package:flutter/widgets.dart';

// The main function is the entry point of the application.
void main() {
  // The runApp function takes the given Widget and makes it the root of the widget tree.
  runApp(
    // The MyApp class is a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
    MyApp(),
  );
}

// The MyApp class is a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
class MyApp extends StatelessWidget {
  // The constructor for the MyApp class takes an optional key parameter and passes it to the superclass constructor.
  const MyApp({super.key});
  // The build method is overridden to define the visual layout of the widget.
  @override
  // The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // The WidgetsApp widget is used to create a basic application structure without the Material Design components.
    return WidgetsApp(
      // The color property is set to white (0xFFFFFFFF) to define the background color of the application.
      color: Color(0xFFFFFFFF),
      // The builder property is a callback function that takes a BuildContext and a child widget, and returns a Widget to be displayed on the screen.
      builder: (context, child) => const Text('Hello, Flutter!'),
    );
  }
}
