import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MainAxisSizePracticeApp());

class MainAxisSizePracticeApp extends StatelessWidget {
  const MainAxisSizePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MainAxisSize Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('MainAxisSize.max'),
              Container(
                color: Colors.grey.shade300,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(width: 60, height: 60, color: Colors.teal),
                    const SizedBox(width: 12),
                    Container(width: 60, height: 60, color: Colors.teal),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('MainAxisSize.min'),
              Container(
                color: Colors.grey.shade300,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 60, height: 60, color: Colors.teal),
                    const SizedBox(width: 12),
                    Container(width: 60, height: 60, color: Colors.teal),
                  ],
                ),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget।
2. Scaffold page structure তৈরি করে।
3. Center Column-কে page-এর কেন্দ্রে রাখে।
4. প্রথম Row-তে MainAxisSize.max দেওয়া হয়েছে; bounded parent-এর available
   horizontal space নিতে চেষ্টা করে।
5. দ্বিতীয় Row-তে MainAxisSize.min দেওয়া হয়েছে; children-এর প্রয়োজনীয় width
   অনুযায়ী ছোট হতে চেষ্টা করে।
6. দুই Row-এর grey Container background তাদের layout width তুলনা করতে সাহায্য করে।

================================================================================
🇧🇩 3. ENUM OVERVIEW – MAINAXISSIZE
================================================================================

📌 MainAxisSize কী?
   - MainAxisSize হলো Flex layout-এর main axis-এ Row/Column কতটুকু জায়গা নেবে
     তা নির্ধারণের enum।
   - এটি Widget নয়; Row, Column ও Flex-এর mainAxisSize parameter-এ ব্যবহৃত হয়।

📌 Enum values:
   1. MainAxisSize.max
      - Parent constraints যতটুকু main-axis space অনুমতি দেয়, ততটুকু নিতে চেষ্টা করে।
      - Row ও Column-এর default value।

   2. MainAxisSize.min
      - Children-এর প্রয়োজনীয় main-axis extent অনুযায়ী যতটা সম্ভব ছোট হতে চেষ্টা করে।
      - Parent-এর minimum constraints অবশ্যই মানতে হয়।

📌 Important:
   - Parent-এর main axis unbounded হলে MainAxisSize.max-এর জন্য finite maximum
     পাওয়া যায় না; সে ক্ষেত্রে layout child size অনুযায়ী হতে পারে।
   - MainAxisSize.min parent-এর minimum constraints অতিক্রম করতে পারে না।
   - MainAxisSize এবং MainAxisAlignment আলাদা বিষয়: প্রথমটি Flex-এর নিজের size,
     দ্বিতীয়টি children-এর position/spacing নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 4. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; যেমন 'max' বা 'min'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<MainAxisSize>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MainAxisAlignment
   - Main axis-এ children-এর position ও spacing নির্ধারণ করে।

2. CrossAxisAlignment
   - Cross axis-এ children-এর alignment নির্ধারণ করে।

3. Flex
   - Row ও Column-এর base layout widget।

4. Row
   - Horizontal main axis ব্যবহার করে।

5. Column
   - Vertical main axis ব্যবহার করে।

6. BoxConstraints
   - Parent-এর minimum ও maximum width/height নির্ধারণ করে।

7. Expanded / Flexible
   - Flex-এর remaining main-axis space children-এর মধ্যে বণ্টন করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Row uses max

Row(
  mainAxisSize: MainAxisSize.max,
  children: const [
    Icon(Icons.home),
    Icon(Icons.star),
  ],
);

📌 B. Row uses min

Row(
  mainAxisSize: MainAxisSize.min,
  children: const [
    Icon(Icons.home),
    Icon(Icons.star),
  ],
);

📌 C. Column uses min

Column(
  mainAxisSize: MainAxisSize.min,
  children: const [
    Text('First'),
    Text('Second'),
  ],
);

📌 D. Compare with MainAxisAlignment

Row(
  mainAxisSize: MainAxisSize.max,
  mainAxisAlignment: MainAxisAlignment.center,
  children: const [
    Icon(Icons.home),
    Icon(Icons.star),
  ],
);

📌 E. Read enum values

for (final size in MainAxisSize.values) {
  debugPrint(size.name);
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MainAxisSize
- MainAxisAlignment
- CrossAxisAlignment
- Flex
- Row
- Column
- Expanded
- Flexible
- BoxConstraints

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Compare MainAxisSize.max and MainAxisSize.min in a Row.
2. Compare both values in a Column.
3. Place each Row inside the same bounded parent and compare width.
4. Change MainAxisAlignment while keeping MainAxisSize unchanged.
5. Test MainAxisSize.min with parent minimum constraints.
6. Test MainAxisSize.max inside an unbounded main-axis parent.
7. Compare MainAxisSize with Expanded and Flexible.
8. Iterate over MainAxisSize.values and print each name.

================================================================================
*/
