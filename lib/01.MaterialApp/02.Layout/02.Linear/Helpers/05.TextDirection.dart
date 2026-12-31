import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextDirectionPracticeApp());

class TextDirectionPracticeApp extends StatelessWidget {
  const TextDirectionPracticeApp({super.key});

  Widget _buildRow() {
    return Row(
      children: [
        Container(width: 60, height: 60, color: Colors.teal),
        const SizedBox(width: 10),
        Container(width: 60, height: 60, color: Colors.teal),
        const SizedBox(width: 10),
        Container(width: 60, height: 60, color: Colors.teal),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TextDirection Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Left-to-right'),
              Directionality(
                textDirection: TextDirection.ltr,
                child: _buildRow(),
              ),
              const SizedBox(height: 24),
              const Text('Right-to-left'),
              Directionality(
                textDirection: TextDirection.rtl,
                child: _buildRow(),
              ),
              const SizedBox(height: 24),
              const Text('Explicit direction overrides inherited direction'),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: const [
                    Text('First'),
                    SizedBox(width: 8),
                    Text('Second'),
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
🇧🇩 2. ENUM OVERVIEW – TEXTDIRECTION
================================================================================

📌 TextDirection কী?
   - TextDirection হলো text ও direction-aware layout-এর writing direction
     নির্ধারণের enum।
   - এটি Widget নয়; Text, Row, Directionality এবং অন্যান্য API-তে value হিসেবে
     ব্যবহৃত হয়।

📌 Enum values:
   1. TextDirection.ltr
      - Left-to-right; বাম থেকে ডানে।

   2. TextDirection.rtl
      - Right-to-left; ডান থেকে বামে।

📌 Direction source:
   - Directionality widget subtree-তে inherited TextDirection দেয়।
   - Text ও Row-এর মতো widget explicit textDirection দিলে inherited value
     override হয়।
   - MaterialApp locale অনুযায়ী সাধারণত Directionality সরবরাহ করে।

================================================================================
🇧🇩 3. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; 'ltr' অথবা 'rtl'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<TextDirection>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 4. DIRECTIONAL LAYOUT BEHAVIOR
================================================================================

1. Row
   - TextDirection horizontal main-axis child order এবং start/end behavior প্রভাবিত করে।

2. Column
   - TextDirection cross-axis-এর horizontal start/end behavior প্রভাবিত করে।

3. Text / RichText
   - TextDirection text layout ও bidirectional text behavior প্রভাবিত করে।

4. Directional geometry
   - EdgeInsetsDirectional-এর start/end physical left/right-এ resolve হয়।
   - AlignmentDirectional-এর start/end physical x coordinate-এ resolve হয়।
   - BorderRadiusDirectional-এর start/end corner resolve হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Directionality
   - Subtree-তে inherited TextDirection সরবরাহ করে।

2. Directionality.of(context)
   - বর্তমান BuildContext-এর inherited TextDirection ফেরত দেয়।

3. Directionality.maybeOf(context)
   - Directionality না থাকলে null ফেরত দিতে পারে।

4. Row.textDirection
   - Row-এর horizontal ordering-এর direction নির্ধারণ করে।

5. Text.textDirection
   - Text layout-এর direction নির্ধারণ করে।

6. EdgeInsetsDirectional
   - start/end padding বা margin resolve করে।

7. AlignmentDirectional
   - start/end alignment resolve করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read inherited direction

final direction = Directionality.of(context);

📌 B. Read optional direction

final direction = Directionality.maybeOf(context);

📌 C. Explicit LTR

Directionality(
  textDirection: TextDirection.ltr,
  child: const Text('Left to right'),
);

📌 D. Explicit RTL

Directionality(
  textDirection: TextDirection.rtl,
  child: const Text('Right to left'),
);

📌 E. Override inherited direction

Directionality(
  textDirection: TextDirection.rtl,
  child: Row(
    textDirection: TextDirection.ltr,
    children: const [
      Text('First'),
      Text('Second'),
    ],
  ),
);

📌 F. Directional padding

Padding(
  padding: const EdgeInsetsDirectional.only(start: 20, end: 8),
  child: const Text('Directional content'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextDirection
- Directionality
- Text
- RichText
- Row
- Column
- Flex
- EdgeInsetsDirectional
- AlignmentDirectional
- BorderRadiusDirectional
- Localizations

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display the same Row in LTR and RTL Directionality.
2. Compare inherited direction with Row.textDirection.
3. Use TextDirection in a Text widget.
4. Compare EdgeInsets with EdgeInsetsDirectional.
5. Compare Alignment with AlignmentDirectional.
6. Read the current direction using Directionality.of(context).
7. Test Directionality.maybeOf(context) without a Directionality ancestor.
8. Change locale and observe how app-level directionality is selected.

================================================================================
*/
