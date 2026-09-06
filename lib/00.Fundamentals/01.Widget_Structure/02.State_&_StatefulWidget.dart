// Step 1: Import Flutter's UI toolkit
import 'package:flutter/widgets.dart';

// Step 2: The starting gate of Dart
void main() {
  // Step 3: Tell Flutter to start drawing the app on the screen
  runApp(
    //Step 4: Custom named Class is used as the root widget of the application.
    const Counter(),
  );
}

// Step 5: Create a custom named class that extends StatefulWidget to define the structure and behavior of the widget.
class Counter extends StatefulWidget {
  // Step 6: Define a constructor for the Counter class that takes an optional key parameter and passes it to the superclass constructor.
  const Counter({super.key});
  // Step 7: Override the createState method to create an instance of the _CounterState class, which holds the mutable state for the Counter widget.

  @override
  // Step 8: The createState method returns an instance of the _CounterState class, which is responsible for managing the state of the Counter widget.
  State<Counter> createState() => _CounterState();
}

// Step 9: Create a private class _CounterState that extends State<Counter> to define the mutable state for the Counter widget.
class _CounterState extends State<Counter> {
  // Step 10: Define a counter variable to hold the current count value, initialized to 0.
  int counter = 0;
  // Step 11: Override the build method to define the visual layout of the widget.

  @override
  // Step 12: The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // Step 13: Return a Column widget that arranges its children vertically.
    return Column(
      // Step 14: The children property is a list of widgets that will be displayed in the Column.
      children: [
        // Step 15: Display the current counter value using a Text widget.
        Text('$counter'),
        // Step 16: Use a GestureDetector widget to detect tap gestures and update the counter value when tapped.
        GestureDetector(
          // Step 17: The onTap callback is triggered when the GestureDetector is tapped, calling setState to update the counter value.
          onTap: () => setState(() => counter++),
          // Step 18: Display a Text widget that prompts the user to tap to add to the counter.
          child: const Text('Tap to add'),
        ),
      ],
    );
  }
}

// Workflow of StatefulWidget
// 1. runApp creates the Counter widget.
// 2. createState creates _CounterState.
// 3. build creates the first widget tree.
// 4. Tapping calls setState.
// 5. Flutter calls build again with the new counter value.
