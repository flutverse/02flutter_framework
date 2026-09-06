// imported the Flutter's Cupertino widgets and functionality.
import 'package:flutter/cupertino.dart';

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
    // The CupertinoApp widget is used to create a Cupertino-style application structure with built-in navigation, theming, and other features.
    return const CupertinoApp(
      // The home property is used to define the main content of the application, which is displayed below the navigation bar.
      home: CupertinoPageScaffold(
        // The navigationBar property is used to create a Cupertino-style navigation bar with a title.
        navigationBar: CupertinoNavigationBar(middle: Text('CupertinoApp')),
        // The child property is used to define the main content of the application, which is displayed below the navigation bar.
        child: Center(child: Text('Hello, Cupertino!')),
      ),
    );
  }
}
