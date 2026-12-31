import 'package:flutter/material.dart';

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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('VerticalDirection Practice')),
        body: Center(
          child: Container(
            width: 220,
            height: 180,
            color: Colors.deepPurple.shade100,
            child: const Column(
              verticalDirection: VerticalDirection.up,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('First'),
                Text('Second'),
                Text('Third'),
              ],
            ),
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
   - VerticalDirection হলো vertical axis বরাবর layout direction নির্ধারণের enum।
   - এটি Widget নয়; Column ও Flex-এর মতো layout widget-এর verticalDirection
     parameter-এ value হিসেবে ব্যবহৃত হয়।

📌 Enum values:

1. VerticalDirection.down
   - Vertical layout top থেকে bottom-এর দিকে চলে।
   - Default value।

2. VerticalDirection.up
   - Vertical layout bottom থেকে top-এর দিকে চলে।

📌 MainAxisAlignment-এর সঙ্গে সম্পর্ক:
   - Column-এ verticalDirection.up হলে mainAxis start bottom side-এ হয়।
   - verticalDirection.down হলে mainAxis start top side-এ হয়।

================================================================================
🇧🇩 3. ENUM VALUES AND USAGE
================================================================================

VerticalDirection.down
VerticalDirection.up

📌 Example:

Column(
  verticalDirection: VerticalDirection.down,
  children: const [
    Text('First'),
    Text('Second'),
  ],
);

Column(
  verticalDirection: VerticalDirection.up,
  children: const [
    Text('First'),
    Text('Second'),
  ],
);

================================================================================
🇧🇩 4. ENUM PROPERTIES
================================================================================

Dart enum-এর inherited properties:

1. name → String
   - Enum value-এর নাম; যেমন 'up' বা 'down'।

2. index → int
   - Enum declaration order অনুযায়ী zero-based index।

3. values → List<VerticalDirection>
   - সব enum value-এর immutable list।

================================================================================
🇧🇩 5. ENUM METHODS
================================================================================

1. VerticalDirection.values
   - সব enum value iterate করতে ব্যবহৃত হয়।

2. VerticalDirection.values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

3. toString()
   - Enum value-এর string representation দেয়।

📌 VerticalDirection-এর নিজস্ব custom instance method নেই; উপরের API Dart enum
   থেকে পাওয়া।

================================================================================
🇧🇩 6. RELATED ENUMS AND LAYOUT API
================================================================================

1. Axis
   - Horizontal বা vertical axis নির্ধারণ করে।

2. AxisDirection
   - Scrollable/axis direction-এর up, down, left ও right direction নির্ধারণ করে।

3. MainAxisAlignment
   - Flex main axis বরাবর child spacing ও position নির্ধারণ করে।

4. CrossAxisAlignment
   - Flex cross axis বরাবর child alignment নির্ধারণ করে।

5. Flex
   - Row ও Column-এর base layout widget।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- VerticalDirection
- Axis
- AxisDirection
- Flex
- Column
- MainAxisAlignment
- CrossAxisAlignment
- RenderFlex
- Row

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Column-এ VerticalDirection.down ব্যবহার করো।
2. একই Column-এ VerticalDirection.up ব্যবহার করো।
3. MainAxisAlignment.start ও end-এর অবস্থান তুলনা করো।
4. MainAxisAlignment.center দিয়ে পরীক্ষা করো।
5. VerticalDirection.values iterate করে সব value print করো।
6. values.byName('up') ব্যবহার করো।
7. Column ও Flex-এ verticalDirection পরীক্ষা করো।
8. VerticalDirection এবং AxisDirection-এর পার্থক্য ব্যাখ্যা করো।

================================================================================
*/
