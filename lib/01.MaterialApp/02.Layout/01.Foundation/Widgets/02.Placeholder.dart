import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PlaceholderPracticeApp());

class PlaceholderPracticeApp extends StatelessWidget {
  const PlaceholderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Placeholder Practice')),
        body: Center(
          child: SingleChildScrollView(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Placeholder(
                color: Colors.teal,
                strokeWidth: 2,
                fallbackWidth: 240,
                fallbackHeight: 140,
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
3. Center Placeholder-কে page-এর কেন্দ্রে রাখে।
4. Nested SingleChildScrollView-এর vertical ও horizontal scroll direction
   Placeholder-এর জন্য সংশ্লিষ্ট axis-এ unbounded constraints তৈরি করে।
5. Placeholder fallbackWidth: 240 ও fallbackHeight: 140 ব্যবহার করে unbounded
   dimension-এ নিজের fallback size নির্ধারণ করে।
6. color placeholder outline-এর রং নির্ধারণ করে।
7. strokeWidth placeholder-এর line thickness নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PLACEHOLDER
================================================================================

📌 Placeholder-এর কাজ:
   - অসম্পূর্ণ UI-এর জায়গা বোঝাতে development-time box আঁকে।
   - এটি সাধারণ loading spinner, image placeholder বা TextField hint নয়।
   - Placeholder সাধারণত production UI-এর final content হিসেবে ব্যবহার করা হয় না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Placeholder একটি StatelessWidget।
   2. color-এর default Color(0xFF455A64)।
   3. strokeWidth-এর default 2.0।
   4. fallbackWidth ও fallbackHeight-এর default 400.0।
   5. Parent constraints bounded হলে Placeholder available space অনুযায়ী size নেয়।
   6. সংশ্লিষ্ট axis unbounded হলে fallbackWidth/fallbackHeight ব্যবহার হয়।
   7. child optional; child থাকলে Placeholder-এর drawing-এর উপর child render হয়।
   8. Placeholder-এর painter diagonal/cross lines দিয়ে unfinished area বোঝায়।
   9. hashCode inherited Object property হিসেবে widget-এর hash code দেয়।

📌 শেখার লক্ষ্য:
   - Development placeholder তৈরি করা।
   - fallbackWidth ও fallbackHeight-এর কাজ বোঝা।
   - Bounded ও unbounded constraints-এর পার্থক্য বোঝা।
   - Placeholder এবং loading placeholder-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PLACEHOLDER
================================================================================

Placeholder({
  Key? key,
  Color color = const Color(0xFF455A64),
  double strokeWidth = 2.0,
  double fallbackWidth = 400.0,
  double fallbackHeight = 400.0,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. color
   - Type: Color
   - Default: Color(0xFF455A64) — Blue Grey 700।
   - Placeholder-এর lines আঁকার color।

3. strokeWidth
   - Type: double
   - Default: 2.0
   - Placeholder-এর line thickness।

4. fallbackWidth
   - Type: double
   - Default: 400.0
   - Horizontal constraints unbounded হলে fallback width।

5. fallbackHeight
   - Type: double
   - Default: 400.0
   - Vertical constraints unbounded হলে fallback height।

6. child
   - Type: Widget?
   - Default: null
   - Placeholder drawing-এর উপর render হওয়া optional child।

📌 Inherited property:
   - hashCode → int: Widget object-এর hash code দেয়।

================================================================================
🇧🇩 4.1 PLACEHOLDER LAYOUT – RELATED IMPLEMENTATION
================================================================================

📌 Placeholder internally:
   - LimitedBox ব্যবহার করে fallbackWidth ও fallbackHeight limit করে।
   - CustomPaint ব্যবহার করে placeholder lines আঁকে।
   - Size.infinite paint size দিয়ে available constraints পূরণ করতে পারে।

📌 Bounded constraints:
   - Parent maxWidth/maxHeight finite হলে fallback value সেই axis-এ ব্যবহার হয় না।

📌 Unbounded constraints:
   - Parent-এর সংশ্লিষ্ট max constraint infinity হলে fallback value কার্যকর হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. LimitedBox
   - Unbounded constraints-এর ক্ষেত্রে maximum width/height সীমিত করে।

2. CustomPaint
   - CustomPainter দিয়ে custom graphics আঁকে।

3. CustomPainter
   - Placeholder-এর diagonal/cross line-এর মতো custom drawing তৈরি করে।

4. UnconstrainedBox
   - Parent constraints child-এর কাছে loosen বা remove করতে পারে।

5. SizedBox
   - Fixed width/height placeholder তৈরি করতে পারে।

6. CircularProgressIndicator
   - Actual loading state বোঝাতে ব্যবহার হয়; Placeholder-এর বিকল্প নয়।

7. Skeleton/loading UI
   - Data loading-এর সময় content-এর visual representation দেখায়; Placeholder
     widget-এর intended development purpose থেকে আলাদা।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Placeholder

const Placeholder();

📌 B. Custom color and stroke

const Placeholder(
  color: Colors.teal,
  strokeWidth: 3,
);

📌 C. Fallback size in unbounded constraints

const UnconstrainedBox(
  child: Placeholder(
    fallbackWidth: 240,
    fallbackHeight: 140,
  ),
);

📌 D. Placeholder with child

Placeholder(
  color: Colors.teal,
  child: const Center(
    child: Text('Future content'),
  ),
);

📌 E. Bounded size

const SizedBox(
  width: 240,
  height: 140,
  child: Placeholder(),
);

📌 F. Loading indicator instead of development placeholder

const Center(
  child: CircularProgressIndicator(),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Placeholder
- LimitedBox
- CustomPaint
- CustomPainter
- UnconstrainedBox
- SizedBox
- CircularProgressIndicator
- LinearProgressIndicator
- Axis

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display a basic Placeholder.
2. Change color and strokeWidth.
3. Change fallbackWidth and fallbackHeight.
4. Compare Placeholder inside bounded and unbounded parents.
5. Add a child over the placeholder drawing.
6. Compare Placeholder with SizedBox.
7. Compare development Placeholder with CircularProgressIndicator.
8. Create a page wireframe using several Placeholder widgets.

================================================================================
*/
