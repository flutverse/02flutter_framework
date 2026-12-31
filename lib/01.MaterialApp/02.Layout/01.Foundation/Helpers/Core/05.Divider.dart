import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DividerPracticeApp());

class DividerPracticeApp extends StatelessWidget {
  const DividerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Divider Practice')),
        body: Center(
          child: Divider(
            height: 24,
            thickness: 2,
            indent: 24,
            endIndent: 24,
            color: Colors.teal,
            radius: BorderRadius.circular(2),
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
3. Center Divider-কে available horizontal space-এর মধ্যে রাখে।
4. height: 24 divider-এর মোট vertical layout extent নির্ধারণ করে।
5. thickness: 2 আঁকা horizontal line-এর thickness নির্ধারণ করে।
6. indent ও endIndent line-এর leading এবং trailing পাশে ফাঁকা জায়গা রাখে।
7. color line-এর রং নির্ধারণ করে।
8. radius line-এর rounded corner নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DIVIDER
================================================================================

📌 Divider-এর কাজ:
   - Content group, ListTile বা section-এর মধ্যে horizontal separator আঁকে।
   - Divider একটি StatelessWidget এবং এর child parameter নেই।
   - Divider-এর মোট height এবং visible line thickness আলাদা বিষয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. height হলো divider-এর মোট vertical extent; line এই extent-এর মাঝখানে থাকে।
   2. thickness হলো দৃশ্যমান horizontal line-এর thickness।
   3. indent leading edge-এ ফাঁকা জায়গা রাখে।
   4. endIndent trailing edge-এ ফাঁকা জায়গা রাখে।
   5. color null হলে DividerThemeData/Theme-এর default color ব্যবহৃত হয়।
   6. radius দিয়ে line-এর rounded corner নির্ধারণ করা যায়।
   7. Divider horizontal; vertical separator-এর জন্য VerticalDivider ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - height ও thickness-এর পার্থক্য বোঝা।
   - indent ও endIndent ব্যবহার করা।
   - DividerThemeData থেকে inherited style বোঝা।
   - Divider ও VerticalDivider-এর ব্যবহার আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DIVIDER
================================================================================

Divider({
  Key? key,
  double? height,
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

2. height
   - Type: double?
   - Default: DividerThemeData.space; তা null হলে 16.0।
   - Divider-এর মোট height extent।

3. thickness
   - Type: double?
   - Default: DividerThemeData.thickness; তা null হলে 0.0।
   - Horizontal line-এর thickness। 0.0 হলে device pixel অনুযায়ী এক pixel line আঁকা হয়।

4. indent
   - Type: double?
   - Default: DividerThemeData.indent; তা null হলে 0.0।
   - Leading edge-এর empty space।

5. endIndent
   - Type: double?
   - Default: DividerThemeData.endIndent; তা null হলে 0.0।
   - Trailing edge-এর empty space।

6. color
   - Type: Color?
   - Default: Theme/DividerTheme থেকে effective color।
   - Line-এর রং।

7. radius
   - Type: BorderRadiusGeometry?
   - Default: DividerThemeData.radius; তা null হলে default border radius।
   - Line-এর corner radius।

📌 height, thickness, indent ও endIndent null অথবা non-negative value হতে হবে।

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

📌 Relevant properties:
   - color: divider line-এর theme color।
   - space: Divider-এর height বা VerticalDivider-এর width।
   - thickness: line thickness।
   - indent: leading/top inset।
   - endIndent: trailing/bottom inset।
   - radius: line corner radius।

📌 DividerTheme ব্যবহার করে descendant Divider ও VerticalDivider-এর style
   এক জায়গা থেকে configure করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. VerticalDivider
   - Vertical separator আঁকে; width, thickness, indent, endIndent, color ও radius
     configure করা যায়।

2. DividerTheme
   - Descendant divider widgets-এর theme সরবরাহ করে।

3. DividerThemeData
   - Divider-এর shared style values ধারণ করে।

4. ListTile.divideTiles()
   - ListTile collection-এর মাঝে divider তৈরি করার helper।

5. PopupMenuDivider
   - PopupMenuItem-গুলোর মধ্যে separator দেখায়।

6. BorderRadiusGeometry
   - Divider-এর rounded corner configuration-এর type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Divider

const Divider();

📌 B. Custom thickness and color

const Divider(
  thickness: 2,
  color: Colors.teal,
);

📌 C. Indented Divider

const Divider(
  indent: 24,
  endIndent: 24,
);

📌 D. Rounded Divider

Divider(
  thickness: 3,
  radius: BorderRadius.circular(4),
  color: Colors.teal,
);

📌 E. Divider inside a Column

Column(
  children: const [
    ListTile(title: Text('First item')),
    Divider(),
    ListTile(title: Text('Second item')),
  ],
);

📌 F. VerticalDivider inside a Row

SizedBox(
  height: 80,
  child: Row(
    children: const [
      Text('Left'),
      VerticalDivider(
        width: 24,
        thickness: 2,
        color: Colors.teal,
      ),
      Text('Right'),
    ],
  ),
);

📌 G. Configure DividerTheme

DividerTheme(
  data: const DividerThemeData(
    color: Colors.teal,
    thickness: 2,
    space: 24,
    indent: 12,
    endIndent: 12,
  ),
  child: const Column(
    children: [
      Divider(),
      Divider(),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Divider
- VerticalDivider
- DividerTheme
- DividerThemeData
- PopupMenuDivider
- ListTile
- ListTile.divideTiles
- BorderRadiusGeometry
- Row
- Column

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display a basic Divider between two Text widgets.
2. Change height and thickness separately.
3. Apply indent and endIndent.
4. Set a custom color and radius.
5. Use DividerThemeData to style multiple Dividers.
6. Display a VerticalDivider between two widgets in a Row.
7. Compare Divider with ListTile.divideTiles().
8. Test Divider inside a Column and a ListView.

================================================================================
*/
