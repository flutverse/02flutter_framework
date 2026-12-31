import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MainAxisAlignmentPracticeApp());

class MainAxisAlignmentPracticeApp extends StatelessWidget {
  const MainAxisAlignmentPracticeApp({super.key});

  Widget _buildItems() {
    return Row(
      children: [
        Container(width: 32, height: 32, color: Colors.deepPurple),
        const SizedBox(width: 8),
        Container(width: 32, height: 32, color: Colors.orange),
        const SizedBox(width: 8),
        Container(width: 32, height: 32, color: Colors.green),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MainAxisAlignment Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Row – Horizontal Main Axis'),
              for (final alignment in MainAxisAlignment.values) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(alignment.name),
                ),
                Container(
                  height: 64,
                  color: Colors.grey.shade300,
                  child: Row(
                    mainAxisAlignment: alignment,
                    children: [
                      Container(width: 32, height: 32, color: Colors.deepPurple),
                      Container(width: 32, height: 32, color: Colors.orange),
                      Container(width: 32, height: 32, color: Colors.green),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              const Text('Column – Vertical Main Axis'),
              for (final alignment in MainAxisAlignment.values) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(alignment.name),
                ),
                Container(
                  width: 120,
                  height: 160,
                  color: Colors.grey.shade300,
                  child: Column(
                    mainAxisAlignment: alignment,
                    children: [
                      Container(width: 32, height: 24, color: Colors.deepPurple),
                      Container(width: 32, height: 24, color: Colors.orange),
                      Container(width: 32, height: 24, color: Colors.green),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. ENUM OVERVIEW – MAINAXISALIGNMENT
================================================================================

📌 MainAxisAlignment কী?
   - MainAxisAlignment হলো Flex layout-এর main axis-এ children-এর position ও
     free-space distribution নির্ধারণের enum।
   - এটি Widget নয়; Row, Column ও Flex-এর mainAxisAlignment parameter-এ ব্যবহৃত হয়।

📌 Main axis:
   - Row: horizontal।
   - Column: vertical।
   - Flex: direction অনুযায়ী horizontal বা vertical।

📌 Default:
   - Row ও Column-এর mainAxisAlignment default MainAxisAlignment.start।

================================================================================
🇧🇩 3. ENUM VALUES
================================================================================

1. MainAxisAlignment.start
   - Main axis-এর শুরুতে children সাজায়।
   - Row-তে start TextDirection দ্বারা এবং Column-এ VerticalDirection দ্বারা
     প্রভাবিত হয়।

2. MainAxisAlignment.end
   - Main axis-এর শেষে children সাজায়।

3. MainAxisAlignment.center
   - Children-কে main axis-এর মাঝখানে রাখে।

4. MainAxisAlignment.spaceBetween
   - Children-এর মাঝখানে সমান space দেয়; দুই প্রান্তে extra space থাকে না।

5. MainAxisAlignment.spaceAround
   - প্রতিটি child-এর চারপাশে সমান space দেয়; দুই প্রান্তের space মাঝের gap-এর অর্ধেক।

6. MainAxisAlignment.spaceEvenly
   - দুই প্রান্ত এবং children-এর মাঝখানে সমান space দেয়।

📌 Space distribution কাজ করতে main axis-এ অতিরিক্ত available space থাকতে হবে।
   MainAxisSize.min বা unbounded main axis-এ space* values প্রত্যাশিত ফল নাও দিতে পারে।

================================================================================
🇧🇩 4. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; যেমন 'spaceBetween'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<MainAxisAlignment>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

2. CrossAxisAlignment
   - Cross axis বরাবর child alignment নির্ধারণ করে।

3. Row
   - Horizontal main axis ব্যবহার করে।

4. Column
   - Vertical main axis ব্যবহার করে।

5. Flex
   - direction অনুযায়ী Row/Column-এর মতো layout করে।

6. TextDirection
   - Horizontal main axis-এর start/end direction resolve করে।

7. VerticalDirection
   - Vertical main axis-এর start/end direction resolve করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Center

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: const [
    Icon(Icons.home),
    Icon(Icons.star),
  ],
);

📌 B. Space between

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 C. Space around

Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 D. Space evenly

Column(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: const [
    Text('First'),
    Text('Second'),
    Text('Third'),
  ],
);

📌 E. Read all enum values

for (final alignment in MainAxisAlignment.values) {
  debugPrint(alignment.name);
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MainAxisAlignment
- MainAxisSize
- CrossAxisAlignment
- Row
- Column
- Flex
- TextDirection
- VerticalDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Compare all six MainAxisAlignment values in a Row.
2. Compare the same values in a Column.
3. Compare spaceBetween, spaceAround and spaceEvenly.
4. Change MainAxisSize.max to MainAxisSize.min and observe space distribution.
5. Change TextDirection and observe Row start/end.
6. Change VerticalDirection and observe Column start/end.
7. Iterate over MainAxisAlignment.values and print each name.
8. Use MainAxisAlignment.values.byName('center').

================================================================================
*/
