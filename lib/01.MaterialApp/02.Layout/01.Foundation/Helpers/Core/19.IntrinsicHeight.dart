import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const IntrinsicHeightPracticeApp());

class IntrinsicHeightPracticeApp extends StatelessWidget {
  const IntrinsicHeightPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('IntrinsicHeight Practice')),
        body: Center(
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.teal.shade100,
                    padding: const EdgeInsets.all(12),
                    child: const Text(
                      'This is a longer text that determines the row height.',
                    ),
                  ),
                ),
                const VerticalDivider(
                  width: 24,
                  thickness: 2,
                  color: Colors.teal,
                ),
                Expanded(
                  child: Container(
                    color: Colors.teal.shade100,
                    padding: const EdgeInsets.all(12),
                    child: const Text('Short text'),
                  ),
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
3. Center IntrinsicHeight widget-কে body-এর মধ্যে রাখে।
4. IntrinsicHeight Row-এর maximum intrinsic height নির্ধারণে সাহায্য করে।
5. Row-এর crossAxisAlignment.stretch সব child-কে Row-এর calculated height
   অনুযায়ী stretch করে।
6. দুইটি Expanded child সমান horizontal space নেয়।
7. VerticalDivider Row-এর পূর্ণ calculated height জুড়ে separator আঁকে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INTRINSICHEIGHT
================================================================================

📌 IntrinsicHeight-এর কাজ:
   - Child-কে তার maximum intrinsic height অনুযায়ী layout করতে সাহায্য করে।
   - Row-এর children-এর height সমান করতে কাজে লাগে, যখন child content-এর
     intrinsic height অনুযায়ী Row-এর height নির্ধারণ করতে হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. IntrinsicHeight একটি SingleChildRenderObjectWidget।
   2. child optional।
   3. এটি child-এর maximum intrinsic height জানতে intrinsic layout pass করে।
   4. Child-এর normal layout-এর আগে অতিরিক্ত layout work হতে পারে।
   5. Worst case-এ layout complexity O(N²) পর্যন্ত হতে পারে।
   6. Lazy viewport বা বড় scrolling list-এর প্রতিটি item-এ অকারণে ব্যবহার করা উচিত নয়।
   7. সম্ভব হলে CrossAxisAlignment.stretch, fixed constraints বা অন্য simpler
      layout solution ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Intrinsic height কী তা বোঝা।
   - Row-এর children-এর height align করা।
   - IntrinsicHeight-এর performance cost বোঝা।
   - IntrinsicHeight ও IntrinsicWidth-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INTRINSICHEIGHT
================================================================================

IntrinsicHeight({
  Key? key,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. child
   - Type: Widget?
   - Default: null
   - যে widget-কে maximum intrinsic height অনুযায়ী layout করা হবে।

================================================================================
🇧🇩 4.1 INTRINSIC DIMENSION – RELATED CONCEPTS
================================================================================

1. getMaxIntrinsicHeight(double width)
   - নির্দিষ্ট width-এ child-এর maximum intrinsic height জানতে ব্যবহৃত হয়।

2. getMinIntrinsicHeight(double width)
   - নির্দিষ্ট width-এ child-এর minimum intrinsic height জানতে ব্যবহৃত হয়।

3. getMaxIntrinsicWidth(double height)
   - নির্দিষ্ট height-এ child-এর maximum intrinsic width জানতে ব্যবহৃত হয়।

4. getMinIntrinsicWidth(double height)
   - নির্দিষ্ট height-এ child-এর minimum intrinsic width জানতে ব্যবহৃত হয়।

📌 এগুলো RenderBox intrinsic dimension API; সাধারণ application code-এ
   সরাসরি call করার প্রয়োজন সাধারণত হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IntrinsicWidth
   - Child-কে তার maximum intrinsic width অনুযায়ী layout করতে সাহায্য করে।

2. Row
   - Children-কে horizontal direction-এ সাজায়।

3. Column
   - Children-কে vertical direction-এ সাজায়।

4. CrossAxisAlignment.stretch
   - Flex child-দের cross axis-এ stretch করে।

5. VerticalDivider
   - Row-এর children-এর মধ্যে vertical separator আঁকে।

6. LayoutBuilder
   - Parent constraints অনুযায়ী layout তৈরি করতে সাহায্য করে।

7. RenderIntrinsicHeight
   - IntrinsicHeight-এর underlying render object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Equal-height Row children

IntrinsicHeight(
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(child: Container(color: Colors.teal)),
      const VerticalDivider(),
      Expanded(child: Container(color: Colors.teal)),
    ],
  ),
);

📌 B. Compare without IntrinsicHeight

Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Expanded(child: Text('A longer text that wraps to multiple lines.')),
    VerticalDivider(),
    Expanded(child: Text('Short text')),
  ],
);

📌 C. IntrinsicWidth

IntrinsicWidth(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text('Short'),
      Text('A longer text'),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IntrinsicHeight
- RenderIntrinsicHeight
- IntrinsicWidth
- RenderIntrinsicWidth
- RenderBox
- Row
- Column
- CrossAxisAlignment
- VerticalDivider
- LayoutBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place two different-height children inside a Row.
2. Add IntrinsicHeight and compare the child heights.
3. Use CrossAxisAlignment.stretch.
4. Remove IntrinsicHeight and observe the result.
5. Add VerticalDivider between the children.
6. Compare IntrinsicHeight with IntrinsicWidth.
7. Replace IntrinsicHeight with a simpler fixed constraint where possible.
8. Consider the performance cost before using it in a long scrolling list.

================================================================================
*/
