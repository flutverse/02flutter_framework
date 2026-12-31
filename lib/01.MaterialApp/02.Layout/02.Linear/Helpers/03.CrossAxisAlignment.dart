import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CrossAxisAlignmentPracticeApp());

class CrossAxisAlignmentPracticeApp extends StatelessWidget {
  const CrossAxisAlignmentPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CrossAxisAlignment Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final alignment in CrossAxisAlignment.values) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 4),
                  child: Text(alignment.name),
                ),
                Container(
                  height: 100,
                  color: Colors.grey.shade300,
                  child: Row(
                    crossAxisAlignment: alignment,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Container(
                        color: Colors.teal,
                        padding: const EdgeInsets.all(8),
                        child: const Text(
                          'Small',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      Container(
                        color: Colors.teal,
                        padding: const EdgeInsets.all(8),
                        child: const Text(
                          'Large',
                          style: TextStyle(color: Colors.white, fontSize: 32),
                        ),
                      ),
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
🇧🇩 2. ENUM OVERVIEW – CROSSAXISALIGNMENT
================================================================================

📌 CrossAxisAlignment কী?
   - CrossAxisAlignment হলো Flex layout-এর cross axis-এ children-এর alignment
     নির্ধারণের enum।
   - এটি Widget নয়; Row, Column ও Flex-এর crossAxisAlignment parameter-এ ব্যবহৃত হয়।

📌 Cross axis:
   - Row: vertical।
   - Column: horizontal।
   - Flex: main axis-এর perpendicular axis।

📌 Default:
   - Row ও Column-এর crossAxisAlignment default CrossAxisAlignment.center।

================================================================================
🇧🇩 3. ENUM VALUES
================================================================================

1. CrossAxisAlignment.start
   - Cross axis-এর শুরুতে children align করে।

2. CrossAxisAlignment.end
   - Cross axis-এর শেষে children align করে।

3. CrossAxisAlignment.center
   - Cross axis-এর মাঝখানে children align করে।
   - Default value।

4. CrossAxisAlignment.stretch
   - Children-কে cross axis-এ available extent পর্যন্ত stretch করে।
   - Child-এর cross-axis constraints tight হয়।

5. CrossAxisAlignment.baseline
   - Child-এর text baseline অনুযায়ী align করে।
   - Horizontal Flex (সাধারণত Row) এবং textBaseline value প্রয়োজন।
   - Column-এ baseline alignment সমর্থিত নয়।

================================================================================
🇧🇩 4. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; যেমন 'stretch'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<CrossAxisAlignment>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MainAxisAlignment
   - Main axis বরাবর child position ও spacing নির্ধারণ করে।

2. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

3. TextBaseline
   - Alphabetic বা ideographic baseline type নির্ধারণ করে।

4. Row
   - Horizontal main axis এবং vertical cross axis ব্যবহার করে।

5. Column
   - Vertical main axis এবং horizontal cross axis ব্যবহার করে।

6. Flex
   - direction অনুযায়ী Row/Column-এর মতো layout করে।

7. VerticalDirection / TextDirection
   - Start/end direction resolve করতে প্রভাব ফেলে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Start

Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Text('Small', style: TextStyle(fontSize: 16)),
    Text('Large', style: TextStyle(fontSize: 36)),
  ],
);

📌 B. End

Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: const [
    Text('Small', style: TextStyle(fontSize: 16)),
    Text('Large', style: TextStyle(fontSize: 36)),
  ],
);

📌 C. Stretch

SizedBox(
  height: 100,
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(width: 60, color: Colors.teal),
      Container(width: 60, color: Colors.teal),
    ],
  ),
);

📌 D. Baseline

Row(
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: const [
    Text('Small', style: TextStyle(fontSize: 16)),
    Text('Large', style: TextStyle(fontSize: 36)),
  ],
);

📌 E. Stretch in Column

SizedBox(
  width: 240,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(height: 40, color: Colors.teal),
      Container(height: 40, color: Colors.teal),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CrossAxisAlignment
- MainAxisAlignment
- MainAxisSize
- TextBaseline
- Row
- Column
- Flex
- TextDirection
- VerticalDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Compare start, end and center in a Row.
2. Compare start, end and center in a Column.
3. Use stretch in a Row and observe child height.
4. Use stretch in a Column and observe child width.
5. Align different font sizes with baseline in a Row.
6. Remove textBaseline and observe the assertion for baseline alignment.
7. Compare MainAxisAlignment with CrossAxisAlignment.
8. Iterate over CrossAxisAlignment.values and print each name.

================================================================================
*/
