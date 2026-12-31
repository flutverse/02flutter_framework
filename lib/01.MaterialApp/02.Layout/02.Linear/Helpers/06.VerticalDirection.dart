import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const VerticalDirectionPracticeApp());

class VerticalDirectionPracticeApp extends StatelessWidget {
  const VerticalDirectionPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('VerticalDirection Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Column – Main Axis direction'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    verticalDirection: VerticalDirection.down,
                    children: [
                      Container(width: 48, height: 48, color: Colors.teal),
                      Container(width: 48, height: 48, color: Colors.teal),
                      Container(width: 48, height: 48, color: Colors.teal),
                    ],
                  ),
                  Column(
                    verticalDirection: VerticalDirection.up,
                    children: [
                      Container(width: 48, height: 48, color: Colors.teal),
                      Container(width: 48, height: 48, color: Colors.teal),
                      Container(width: 48, height: 48, color: Colors.teal),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text('Row – Cross Axis direction'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    verticalDirection: VerticalDirection.down,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 40, height: 40, color: Colors.teal),
                      Container(width: 40, height: 72, color: Colors.teal),
                    ],
                  ),
                  Row(
                    verticalDirection: VerticalDirection.up,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 40, height: 40, color: Colors.teal),
                      Container(width: 40, height: 72, color: Colors.teal),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. ENUM OVERVIEW – VERTICALDIRECTION
================================================================================

📌 VerticalDirection কী?
   - VerticalDirection হলো vertical layout direction নির্ধারণের enum।
   - এটি Widget নয়; Flex, Row ও Column-এর verticalDirection parameter-এ ব্যবহৃত হয়।

📌 Enum values:
   1. VerticalDirection.down
      - Vertical start top এবং end bottom।
      - Row ও Column-এর default value।

   2. VerticalDirection.up
      - Vertical start bottom এবং end top।

================================================================================
🇧🇩 3. VERTICALDIRECTION IN ROW AND COLUMN
================================================================================

1. Column
   - Main axis vertical।
   - verticalDirection.up হলে first child নিচে এবং পরের child উপরের দিকে সাজে।
   - verticalDirection.down হলে first child উপরে এবং পরের child নিচের দিকে সাজে।

2. Row
   - Main axis horizontal, cross axis vertical।
   - verticalDirection CrossAxisAlignment.start/end-এর vertical meaning প্রভাবিত করে।
   - up হলে cross-axis start bottom side; down হলে top side।

3. Flex
   - direction: Axis.vertical হলে Column-এর মতো main-axis behavior।
   - direction: Axis.horizontal হলে Row-এর মতো cross-axis behavior।

📌 TextDirection-এর সঙ্গে পার্থক্য:
   - TextDirection horizontal start/end direction নিয়ন্ত্রণ করে।
   - VerticalDirection vertical start/end direction নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 4. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; 'up' অথবা 'down'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<VerticalDirection>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MainAxisAlignment
   - Main axis-এর start/end direction অনুযায়ী children position করে।

2. CrossAxisAlignment
   - Row-এর vertical cross axis-এ start/end behavior নির্ধারণ করে।

3. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

4. TextDirection
   - Horizontal start/end direction নির্ধারণ করে।

5. Axis
   - Flex-এর main axis horizontal নাকি vertical নির্ধারণ করে।

6. Flex / Row / Column
   - verticalDirection parameter গ্রহণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Column from top to bottom

Column(
  verticalDirection: VerticalDirection.down,
  children: const [
    Text('First'),
    Text('Second'),
  ],
);

📌 B. Column from bottom to top

Column(
  verticalDirection: VerticalDirection.up,
  children: const [
    Text('First'),
    Text('Second'),
  ],
);

📌 C. Row cross-axis start

Row(
  verticalDirection: VerticalDirection.down,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Text('Small'),
    Text('Large'),
  ],
);

📌 D. Row cross-axis start reversed

Row(
  verticalDirection: VerticalDirection.up,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Text('Small'),
    Text('Large'),
  ],
);

📌 E. Read enum values

for (final direction in VerticalDirection.values) {
  debugPrint(direction.name);
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- VerticalDirection
- TextDirection
- Axis
- Flex
- Row
- Column
- MainAxisAlignment
- CrossAxisAlignment
- MainAxisSize

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Compare VerticalDirection.down and up in a Column.
2. Observe how the first child position changes.
3. Compare CrossAxisAlignment.start in a Row with up and down.
4. Compare MainAxisAlignment.start in a Column with up and down.
5. Change TextDirection and observe Row horizontal order separately.
6. Use VerticalDirection.values to list enum values.
7. Compare Row and Column behavior.
8. Explain the difference between TextDirection and VerticalDirection.

================================================================================
*/
