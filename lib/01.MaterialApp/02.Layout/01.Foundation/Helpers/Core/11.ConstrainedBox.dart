import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ConstrainedBoxPracticeApp());

class ConstrainedBoxPracticeApp extends StatelessWidget {
  const ConstrainedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ConstrainedBox Practice')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 120,
              maxWidth: 240,
              minHeight: 80,
              maxHeight: 160,
            ),
            child: Container(
              color: Colors.teal,
              child: const Text('Constraints'),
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
3. Center child-কে available space-এর মধ্যে রাখে এবং loose constraints দেয়।
4. ConstrainedBox-এর constraints property-তে BoxConstraints দেওয়া হয়েছে।
5. minWidth ও minHeight child-এর minimum size নির্ধারণ করে।
6. maxWidth ও maxHeight child-এর maximum size নির্ধারণ করে।
7. Container এই effective constraints মেনে নিজের size নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CONSTRAINEDBOX
================================================================================

📌 ConstrainedBox-এর কাজ:
   - Child-এর উপর additional BoxConstraints প্রয়োগ করে।
   - Parent থেকে পাওয়া constraints-এর সঙ্গে নিজের constraints combine করে।
   - Parent-এর constraints অতিক্রম করে child-কে arbitrary size দিতে পারে না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. ConstrainedBox একটি SingleChildRenderObjectWidget।
   2. constraints parameter required।
   3. child optional।
   4. Effective constraints হলো parent constraints এবং ConstrainedBox-এর
      constraints-এর সমন্বয়।
   5. minWidth <= maxWidth এবং minHeight <= maxHeight হতে হবে।
   6. Tight constraints নির্দিষ্ট dimension বাধ্যতামূলক করে।
   7. Loose constraints child-কে minimum zero পর্যন্ত ছোট হওয়ার সুযোগ দেয়।

📌 শেখার লক্ষ্য:
   - Minimum ও maximum constraints প্রয়োগ করা।
   - Parent constraints কীভাবে child-এর size সীমিত করে তা বোঝা।
   - BoxConstraints-এর named constructors ব্যবহার করা।
   - ConstrainedBox ও SizedBox-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CONSTRAINEDBOX
================================================================================

ConstrainedBox({
  Key? key,
  required BoxConstraints constraints,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. constraints
   - Type: BoxConstraints
   - Required: Yes
   - Child-এর জন্য additional minimum ও maximum width/height constraints দেয়।

3. child
   - Type: Widget?
   - Default: null
   - যে widget-এর উপর constraints প্রয়োগ করা হবে।

================================================================================
🇧🇩 4.1 BOXCONSTRAINTS – RELEVANT PROPERTIES AND CONSTRUCTORS
================================================================================

📌 Properties:
   - minWidth: minimum width।
   - maxWidth: maximum width।
   - minHeight: minimum height।
   - maxHeight: maximum height।
   - biggest: constraints-এর maximum Size।
   - smallest: constraints-এর minimum Size।
   - isTight: width ও height উভয় axis tight কি না।
   - hasBoundedWidth: maxWidth finite কি না।
   - hasBoundedHeight: maxHeight finite কি না।
   - isNormalized: min values max values-এর বেশি নয় কি না।

📌 Common Constructors:

1. BoxConstraints(...)
   - Minimum ও maximum width/height নির্ধারণ করে।

2. BoxConstraints.tight(Size size)
   - নির্দিষ্ট Size-এ tight constraints তৈরি করে।

3. BoxConstraints.tightFor({width, height})
   - নির্দিষ্ট width/height tight করে; বাকি axis unconstrained থাকে।

4. BoxConstraints.tightForFinite({width, height})
   - Finite dimension tight করে; infinity হলে tight করে না।

5. BoxConstraints.loose(Size size)
   - Maximum size নির্ধারণ করে; minimum width ও height zero।

6. BoxConstraints.expand({width, height})
   - নির্দিষ্ট বা সর্বোচ্চ available dimension-এ expand করে।

7. BoxConstraints()
   - Default unconstrained BoxConstraints তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SizedBox
   - নির্দিষ্ট width ও height-এর tight constraints তৈরি করার সহজ widget।

2. UnconstrainedBox
   - নির্দিষ্ট axis-এ parent constraints child-এর কাছে loosen বা remove করে।

3. LimitedBox
   - Unbounded constraints-এর ক্ষেত্রে maximum dimension সীমিত করতে পারে।

4. FractionallySizedBox
   - Parent constraints-এর fraction অনুযায়ী child size নির্ধারণ করে।

5. LayoutBuilder
   - Parent-এর BoxConstraints পড়তে ও layout অনুযায়ী সিদ্ধান্ত নিতে সাহায্য করে।

6. RenderConstrainedBox
   - ConstrainedBox-এর underlying render object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Minimum and maximum size

ConstrainedBox(
  constraints: const BoxConstraints(
    minWidth: 100,
    maxWidth: 240,
    minHeight: 60,
    maxHeight: 140,
  ),
  child: const ColoredBox(color: Colors.teal),
);

📌 B. Tight constraints

ConstrainedBox(
  constraints: const BoxConstraints.tightFor(
    width: 160,
    height: 80,
  ),
  child: const ColoredBox(color: Colors.teal),
);

📌 C. Loose constraints

ConstrainedBox(
  constraints: const BoxConstraints.loose(
    Size(240, 120),
  ),
  child: const Text('Loose constraints'),
);

📌 D. Expand constraints

ConstrainedBox(
  constraints: const BoxConstraints.expand(
    width: 200,
    height: 100,
  ),
  child: const ColoredBox(color: Colors.teal),
);

📌 E. Read constraints with LayoutBuilder

LayoutBuilder(
  builder: (context, constraints) {
    return Text(
      'Max width: ${constraints.maxWidth}',
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ConstrainedBox
- BoxConstraints
- RenderConstrainedBox
- SizedBox
- UnconstrainedBox
- LimitedBox
- FractionallySizedBox
- LayoutBuilder
- Size

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Set only minWidth and observe the child size.
2. Set minWidth and maxWidth together.
3. Apply minHeight and maxHeight.
4. Use BoxConstraints.tightFor() to create a fixed-size child.
5. Compare BoxConstraints.tight() with BoxConstraints.loose().
6. Use BoxConstraints.expand() inside a bounded parent.
7. Compare ConstrainedBox with SizedBox.
8. Use LayoutBuilder to print the incoming constraints.
9. Test how ConstrainedBox behaves under tight and unbounded parent constraints.

================================================================================
*/
