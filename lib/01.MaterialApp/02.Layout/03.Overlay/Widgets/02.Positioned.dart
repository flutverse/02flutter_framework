import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PositionedPracticeApp());

class PositionedPracticeApp extends StatelessWidget {
  const PositionedPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Positioned Widget Practice')),
        body: Center(
          child: Stack(
            children: [
              Container(
                width: 240,
                height: 180,
                color: Colors.teal.shade100,
              ),
              const Positioned(
                top: 16,
                right: 16,
                child: Icon(Icons.star, color: Colors.teal, size: 36),
              ),
              const Positioned(
                left: 16,
                bottom: 16,
                child: Text('Bottom left'),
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

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. Center Stack-কে body-এর মধ্যে রাখে।
3. প্রথম Container Stack-এর size নির্ধারণ করে।
4. প্রথম Positioned child-কে top: 16 ও right: 16 দিয়ে position করে।
5. দ্বিতীয় Positioned child-কে left: 16 ও bottom: 16 দিয়ে position করে।
6. Positioned children Stack alignment অনুসরণ করে না; তাদের নিজস্ব edge values
   অনুযায়ী layout হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – POSITIONED
================================================================================

📌 Positioned-এর কাজ:
   - Stack-এর মধ্যে child-এর exact position ও size নির্ধারণ করে।
   - top, right, bottom, left, width ও height ব্যবহার করে child position করে।
   - Positioned হলো ParentDataWidget<StackParentData>; এটি Stack-এর render object-এ
     parent data সরবরাহ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Positioned-এর child required।
   2. Positioned অবশ্যই Stack-এর child হতে হবে।
   3. Positioned নিজে RenderObject তৈরি করে না।
   4. Positioned নিজস্ব mutable state রাখে না।
   5. Negative top/left/right/bottom values অনুমোদিত; child Stack boundary-এর বাইরে
      যেতে পারে।
   6. width ও height non-negative হতে হবে।
   7. Horizontal axis-এ left/right/width-এর মধ্যে দুইটি value child-এর horizontal
      position ও size নির্ধারণে যথেষ্ট।
   8. Vertical axis-এ top/bottom/height-এর মধ্যে দুইটি value child-এর vertical
      position ও size নির্ধারণে যথেষ্ট।
   9. কোনো axis-এ edge/size নির্ধারণ না করলে Stack.alignment সেই axis-এ position করে।
   10. Positioned-কে অন্য RenderObjectWidget দিয়ে wrap করলে ParentData error হতে পারে।

📌 শেখার লক্ষ্য:
   - Stack child-এর position নির্ধারণ করা।
   - Edge values ও width/height ব্যবহার করা।
   - Positioned এবং non-positioned child-এর পার্থক্য বোঝা।
   - ParentDataWidget-এর কাজ বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – POSITIONED
================================================================================

Positioned({
  Key? key,
  double? left,
  double? top,
  double? right,
  double? bottom,
  double? width,
  double? height,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. left
   - Type: double?
   - Default: null
   - Stack-এর left edge থেকে child-এর left offset।

3. top
   - Type: double?
   - Default: null
   - Stack-এর top edge থেকে child-এর top offset।

4. right
   - Type: double?
   - Default: null
   - Stack-এর right edge থেকে child-এর right offset।

5. bottom
   - Type: double?
   - Default: null
   - Stack-এর bottom edge থেকে child-এর bottom offset।

6. width
   - Type: double?
   - Default: null
   - Child-এর width constraint।

7. height
   - Type: double?
   - Default: null
   - Child-এর height constraint।

8. child
   - Type: Widget
   - Required: Yes
   - যে widget Stack-এর মধ্যে position হবে।

📌 Named Constructors:

1. Positioned.fill({
     Key? key,
     double? left = 0.0,
     double? top = 0.0,
     double? right = 0.0,
     double? bottom = 0.0,
     required Widget child,
   })
   - Stack-এর চার edge থেকে inset দিয়ে child-কে fill করে।

2. Positioned.fromRect({
     Key? key,
     required Rect rect,
     required Widget child,
   })
   - Rect-এর left, top, width ও height থেকে position তৈরি করে।

3. Positioned.fromRelativeRect({
     Key? key,
     required RelativeRect rect,
     required Widget child,
   })
   - RelativeRect থেকে edge offsets নির্ধারণ করে।

4. Positioned.directional({
     Key? key,
     required TextDirection textDirection,
     double? start,
     double? top,
     double? end,
     double? bottom,
     double? width,
     double? height,
     required Widget child,
   })
   - start/end ব্যবহার করে direction-aware positioning করে।

================================================================================
🇧🇩 4.1 STACKPARENTDATA – RELATED PARENT DATA
================================================================================

📌 StackParentData-এর relevant fields:
   - left, top, right, bottom
   - width, height
   - isPositioned
   - offset

📌 Positioned এই parent data Stack-এর RenderStack-কে দেয়; সাধারণ application code-এ
   StackParentData সরাসরি পরিবর্তন করার প্রয়োজন হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Stack
   - Positioned child-এর parent layout widget।

2. PositionedDirectional
   - start/end ব্যবহার করে direction-aware positioning করে।

3. Align
   - Stack-এর non-positioned child বা অন্য single child position করে।

4. AlignmentGeometry
   - Stack alignment-এর value type।

5. Rect
   - Positioned.fromRect() এর rectangular bounds ধারণ করে।

6. RelativeRect
   - Positioned.fromRelativeRect() এর edge offsets ধারণ করে।

7. StackParentData
   - RenderStack-এর child position data ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Position top-left

Positioned(
  top: 16,
  left: 16,
  child: Container(width: 50, height: 50, color: Colors.teal),
);

📌 B. Position bottom-right

Positioned(
  bottom: 16,
  right: 16,
  child: const Icon(Icons.star),
);

📌 C. Fill Stack with inset

Positioned.fill(
  left: 12,
  top: 12,
  right: 12,
  bottom: 12,
  child: Container(color: Colors.teal),
);

📌 D. Use Rect

Positioned.fromRect(
  rect: const Rect.fromLTWH(20, 20, 100, 80),
  child: Container(color: Colors.teal),
);

📌 E. Use RelativeRect

Positioned.fromRelativeRect(
  rect: const RelativeRect.fromLTRB(20, 20, 20, 20),
  child: Container(color: Colors.teal),
);

📌 F. Directional positioning

Positioned.directional(
  textDirection: Directionality.of(context),
  start: 16,
  top: 16,
  child: const Icon(Icons.star),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Positioned
- PositionedDirectional
- Stack
- StackParentData
- Align
- AlignmentGeometry
- Rect
- RelativeRect
- Directionality
- TextDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Position an Icon at the top-right of a Stack.
2. Position a Text at the bottom-left.
3. Use all four edge parameters to stretch a child.
4. Set width and height with top and left.
5. Use Positioned.fill with insets.
6. Use Positioned.fromRect().
7. Use Positioned.fromRelativeRect().
8. Use Positioned.directional() in LTR and RTL.
9. Move a child outside the Stack with negative offsets.
10. Compare Positioned with Stack.alignment.

================================================================================
*/
