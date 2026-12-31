import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const VerticalDividerPracticeApp());

class VerticalDividerPracticeApp extends StatelessWidget {
  const VerticalDividerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('VerticalDivider Practice')),
        body: Center(
          child: SizedBox(
            height: 100,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Left'),
                ),
                VerticalDivider(
                  width: 24,
                  thickness: 2,
                  indent: 8,
                  endIndent: 8,
                  color: Colors.teal,
                  radius: BorderRadius.circular(2),
                ),
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Right'),
                ),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center Row-টিকে page-এর কেন্দ্রে রাখে।
4. SizedBox Row-এর জন্য 100 logical pixels height নির্ধারণ করে।
5. Row-এর প্রথম Text-এর পরে VerticalDivider বসানো হয়েছে।
6. width: 24 divider-এর মোট horizontal layout extent নির্ধারণ করে।
7. thickness: 2 দৃশ্যমান vertical line-এর thickness নির্ধারণ করে।
8. indent ও endIndent line-এর top এবং bottom পাশে ফাঁকা জায়গা রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – VERTICALDIVIDER
================================================================================

📌 VerticalDivider-এর কাজ:
   - Row বা horizontally arranged content-এর মধ্যে vertical separator আঁকে।
   - VerticalDivider একটি StatelessWidget; এর child parameter নেই।
   - এটি সাধারণত Row-এর children-এর মধ্যে ব্যবহার করা হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. width হলো divider-এর মোট horizontal extent।
   2. thickness হলো দৃশ্যমান vertical line-এর thickness।
   3. indent line-এর top side-এ ফাঁকা জায়গা রাখে।
   4. endIndent line-এর bottom side-এ ফাঁকা জায়গা রাখে।
   5. color null হলে DividerThemeData/Theme-এর effective color ব্যবহৃত হয়।
   6. radius দিয়ে line-এর rounded corner নির্ধারণ করা যায়।
   7. VerticalDivider-এর জন্য parent-এর height constraint থাকা জরুরি হতে পারে।

📌 শেখার লক্ষ্য:
   - width ও thickness-এর পার্থক্য বোঝা।
   - indent ও endIndent ব্যবহার করা।
   - Row-এর মধ্যে vertical separator তৈরি করা।
   - Divider ও VerticalDivider-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – VERTICALDIVIDER
================================================================================

VerticalDivider({
  Key? key,
  double? width,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
  BorderRadiusGeometry? radius,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. width
   - Type: double?
   - Default: DividerThemeData.space; তা null হলে 16.0।
   - Divider-এর মোট width extent।

3. thickness
   - Type: double?
   - Default: DividerThemeData.thickness; তা null হলে 0.0।
   - Vertical line-এর thickness।

4. indent
   - Type: double?
   - Default: DividerThemeData.indent; তা null হলে 0.0।
   - Top edge-এর empty space।

5. endIndent
   - Type: double?
   - Default: DividerThemeData.endIndent; তা null হলে 0.0।
   - Bottom edge-এর empty space।

6. color
   - Type: Color?
   - Default: Theme/DividerTheme থেকে effective color।
   - Line-এর রং।

7. radius
   - Type: BorderRadiusGeometry?
   - Default: DividerThemeData.radius; তা null হলে default border radius।
   - Line-এর corner radius।

📌 width, thickness, indent ও endIndent null অথবা non-negative value হতে হবে।

================================================================================
🇧🇩 4.1 DIVIDERTHEMEDATA – RELATED THEME API
================================================================================

DividerThemeData({
  Color? color,
  double? space,
  double? thickness,
  double? indent,
  double? endIndent,
  BorderRadiusGeometry? radius,
})

📌 VerticalDivider-এর ক্ষেত্রে:
   - space: divider-এর width।
   - thickness: vertical line-এর thickness।
   - indent: top inset।
   - endIndent: bottom inset।
   - color: line color।
   - radius: line corner radius।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Divider
   - Horizontal separator আঁকে।

2. DividerTheme
   - Descendant Divider ও VerticalDivider-এর style configure করে।

3. DividerThemeData
   - Divider ও VerticalDivider-এর shared style values ধারণ করে।

4. Row
   - Children-কে horizontal direction-এ সাজায়; VerticalDivider সাধারণত এর মধ্যে থাকে।

5. ListView.separated
   - List item-এর মধ্যে separator widget তৈরি করে।

6. SizedBox
   - VerticalDivider-এর জন্য নির্দিষ্ট height constraint দিতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic VerticalDivider

const VerticalDivider();

📌 B. Custom width and thickness

const VerticalDivider(
  width: 32,
  thickness: 2,
  color: Colors.teal,
);

📌 C. Top and bottom inset

const VerticalDivider(
  indent: 12,
  endIndent: 12,
);

📌 D. VerticalDivider in Row

SizedBox(
  height: 80,
  child: Row(
    children: const [
      Text('First'),
      VerticalDivider(),
      Text('Second'),
    ],
  ),
);

📌 E. Rounded VerticalDivider

VerticalDivider(
  width: 24,
  thickness: 3,
  radius: BorderRadius.circular(4),
  color: Colors.teal,
);

📌 F. Configure DividerTheme

DividerTheme(
  data: const DividerThemeData(
    color: Colors.teal,
    thickness: 2,
    space: 24,
    indent: 8,
    endIndent: 8,
  ),
  child: SizedBox(
    height: 80,
    child: Row(
      children: const [
        Text('A'),
        VerticalDivider(),
        Text('B'),
      ],
    ),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- VerticalDivider
- Divider
- DividerTheme
- DividerThemeData
- Row
- SizedBox
- ListView
- BorderRadiusGeometry

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place a VerticalDivider between two Text widgets in a Row.
2. Change width and thickness separately.
3. Apply indent and endIndent.
4. Set a custom color and radius.
5. Give the parent Row a fixed height and compare behavior.
6. Use DividerThemeData to style multiple VerticalDividers.
7. Compare VerticalDivider with Divider.
8. Use VerticalDivider inside a responsive Row.

================================================================================
*/
