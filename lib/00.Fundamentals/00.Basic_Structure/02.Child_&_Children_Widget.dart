import 'package:flutter/widgets.dart';

// This is imported to use Flutter's core widgets and functionality.
void main() {
  // The main function is the entry point of the application.
  runApp(
    // The runApp function takes the given Widget and makes it the root of the widget tree.
    Center(
      // The Center widget is a layout widget that centers its child within itself.
      child: const Column(
        // The Column widget is a layout widget that arranges its children vertically.
        children: [
          // The children property is a list of widgets that will be displayed in the Column.
          Text('First child'),
          Text('Second child'),
        ],
      ),
    ),
  );
}
