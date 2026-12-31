import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DirectionalityPracticeApp());

class DirectionalityPracticeApp extends StatelessWidget {
  const DirectionalityPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Directionality Practice')),
        body: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
              color: Colors.teal.shade100,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('First'),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                  SizedBox(width: 8),
                  Text('Second'),
                ],
              ),
            ),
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
2. Scaffold একটি Material page structure তৈরি করে।
3. Center Directionality widget-কে body-এর কেন্দ্রে রাখে।
4. Directionality textDirection: TextDirection.rtl দিয়ে subtree-এর direction
   right-to-left নির্ধারণ করে।
5. Row, Text এবং directional padding inherited TextDirection অনুযায়ী layout
   behavior নির্ধারণ করে।
6. EdgeInsetsDirectional-এর start/end left/right-এর বদলে direction অনুযায়ী
   resolve হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DIRECTIONALITY
================================================================================

📌 Directionality-এর কাজ:
   - Subtree-এর TextDirection নির্ধারণ করে।
   - Text layout, Row-এর horizontal ordering এবং directional geometry resolve
     করতে ব্যবহৃত হয়।
   - MaterialApp সাধারণত locale অনুযায়ী app-এর জন্য Directionality সরবরাহ করে;
     তাই পুরো app-এ আলাদা Directionality wrapper সাধারণত দরকার হয় না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Directionality একটি InheritedWidget।
   2. textDirection ও child দুটিই required।
   3. TextDirection.ltr হলো left-to-right।
   4. TextDirection.rtl হলো right-to-left।
   5. Directionality.of(context) নিকটতম Directionality-এর value দেয়।
   6. Directionality.maybeOf(context) না থাকলে null ফেরত দিতে পারে।
   7. TextDirection পরিবর্তিত হলে dependent widgets rebuild হতে পারে।

📌 Direction-aware APIs:
   - EdgeInsetsDirectional: start/end padding।
   - AlignmentDirectional: start/end alignment।
   - BorderRadiusDirectional: start/end corner radius।
   - Row: TextDirection অনুযায়ী horizontal ordering নির্ধারণ করতে পারে।
   - Text: TextDirection অনুযায়ী text layout করে।

📌 শেখার লক্ষ্য:
   - LTR ও RTL direction বোঝা।
   - Directionality.of(context) ব্যবহার করা।
   - Directional ও non-directional geometry-এর পার্থক্য বোঝা।
   - App-level এবং local Directionality-এর ব্যবহার বুঝতে পারা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DIRECTIONALITY
================================================================================

Directionality({
  Key? key,
  required TextDirection textDirection,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. textDirection
   - Type: TextDirection
   - Required: Yes
   - Subtree-এর text direction নির্ধারণ করে।

3. child
   - Type: Widget
   - Required: Yes
   - যে subtree-তে directionality value সরবরাহ করা হবে।

📌 Static Methods:

1. Directionality.of(BuildContext context)
   - নিকটতম Directionality-এর TextDirection ফেরত দেয়।
   - Ancestor Directionality না থাকলে assertion error হতে পারে।

2. Directionality.maybeOf(BuildContext context)
   - নিকটতম Directionality-এর TextDirection ফেরত দেয়; না থাকলে null।

================================================================================
🇧🇩 4.1 TEXTDIRECTION – ENUM VALUES
================================================================================

1. TextDirection.ltr
   - Left-to-right।

2. TextDirection.rtl
   - Right-to-left।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. EdgeInsetsDirectional
   - TextDirection অনুযায়ী start ও end padding resolve করে।

2. AlignmentDirectional
   - TextDirection অনুযায়ী start/end alignment resolve করে।

3. BorderRadiusDirectional
   - Direction অনুযায়ী start/end corner radius resolve করে।

4. Directionality.of(context)
   - Current subtree-এর TextDirection জানায়।

5. Localizations
   - Locale অনুযায়ী localization ও directionality configuration সরবরাহ করে।

6. MaterialApp
   - App locale অনুযায়ী Directionality ancestor সরবরাহ করে।

7. Row / Text
   - TextDirection অনুযায়ী layout ও text rendering behavior নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Left-to-right subtree

Directionality(
  textDirection: TextDirection.ltr,
  child: const Text('Left to right'),
);

📌 B. Right-to-left subtree

Directionality(
  textDirection: TextDirection.rtl,
  child: const Text('Right to left'),
);

📌 C. Read current direction

final direction = Directionality.of(context);

📌 D. Read optional direction

final direction = Directionality.maybeOf(context);

📌 E. Directional padding

Padding(
  padding: const EdgeInsetsDirectional.only(
    start: 20,
    end: 8,
  ),
  child: const Text('Directional padding'),
);

📌 F. Directional alignment

Align(
  alignment: AlignmentDirectional.centerEnd,
  child: const Text('End aligned'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Directionality
- TextDirection
- InheritedWidget
- BuildContext
- Localizations
- MaterialApp
- EdgeInsetsDirectional
- AlignmentDirectional
- BorderRadiusDirectional
- Row
- Text

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display a Row inside TextDirection.ltr.
2. Change the same Row to TextDirection.rtl.
3. Compare EdgeInsets with EdgeInsetsDirectional.
4. Compare Alignment with AlignmentDirectional.
5. Use Directionality.of(context) to read the current direction.
6. Use Directionality.maybeOf(context) when the ancestor may not exist.
7. Place a local Directionality inside MaterialApp.
8. Observe how Row and Text respond to direction changes.

================================================================================
*/
