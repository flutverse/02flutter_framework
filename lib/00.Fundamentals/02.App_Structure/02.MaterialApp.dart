// imported the Flutter's Material Design widgets and functionality.
import 'package:flutter/material.dart';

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
    // The MaterialApp widget is used to create a Material Design application structure with built-in navigation, theming, and other features.
    return MaterialApp(
      // The Scaffold widget provides a basic visual structure for the application, including an app bar and a body.
      home: Scaffold(
        // The appBar property is used to create a material design app bar with a title.
        appBar: AppBar(
          // The title property is used to set the title of the app bar, which is displayed at the top of the screen.
          title: const Text('MaterialApp'),
        ),
        // The body property is used to define the main content of the application, which is displayed below the app bar.
        body: const Text('Hello, Material!'),
      ),
    );
  }
}
