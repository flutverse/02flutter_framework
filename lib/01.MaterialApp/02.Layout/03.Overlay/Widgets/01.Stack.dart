import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const StackPracticeApp());

class StackPracticeApp extends StatelessWidget {
  const StackPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Widget Practice')),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            fit: StackFit.loose,
            clipBehavior: Clip.hardEdge,
            children: [
              Container(
                width: 250,
                height: 250,
                color: Colors.teal.shade200,
              ),
              Container(
                width: 170,
                height: 170,
                color: Colors.teal.shade400,
              ),
              Container(
                width: 90,
                height: 90,
                color: Colors.teal.shade700,
              ),
              const Icon(Icons.star, color: Colors.white, size: 36),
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
3. Stack-এর children list-এ চারটি non-positioned child রয়েছে।
4. alignment: Alignment.center সব non-positioned child-কে center-এ রাখে।
5. প্রথম child নিচে paint হয়; পরের children তার উপরে paint হয়।
6. StackFit.loose non-positioned children-কে loosened constraints দেয়।
7. Clip.hardEdge Stack bounds-এর বাইরে child geometry clip করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – STACK
================================================================================

📌 Stack-এর কাজ:
   - একাধিক child-কে একই area-তে overlap করে সাজায়।
   - Children list-এর প্রথম child সবচেয়ে নিচে paint হয়; পরের child তার উপরে paint হয়।
   - Positioned ও PositionedDirectional দিয়ে child-এর exact position নির্ধারণ করা যায়।

📌 Widget type:
   - Stack একটি MultiChildRenderObjectWidget।
   - এটি children: List<Widget> গ্রহণ করে।
   - Stack নিজে mutable state পরিচালনা করে না; child-এর state child widget-এর নিজস্ব
     implementation দ্বারা পরিচালিত হয়।

📌 Size behavior:
   - Stack-এর size সাধারণত non-positioned children-এর layout থেকে নির্ধারিত হয়।
   - Positioned children Stack-এর size নির্ধারণ করে না।
   - Non-positioned child না থাকলে parent constraints Stack-এর size নির্ধারণে গুরুত্বপূর্ণ।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. alignment default AlignmentDirectional.topStart।
   2. textDirection default null; null হলে ambient Directionality ব্যবহার হয়।
   3. fit default StackFit.loose।
   4. clipBehavior default Clip.hardEdge।
   5. Positioned child alignment property অনুসরণ করে না।
   6. Stack নিজে scroll বা wrap করে না।
   7. Positioned অবশ্যই Stack-এর descendant হতে হবে; সাধারণত direct child হিসেবে রাখো।

📌 শেখার লক্ষ্য:
   - Overlapping layout তৈরি করা।
   - alignment ও fit ব্যবহার করা।
   - Positioned child position করা।
   - Paint order ও clipping behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – STACK
================================================================================

Stack({
  Key? key,
  AlignmentGeometry alignment = AlignmentDirectional.topStart,
  TextDirection? textDirection,
  StackFit fit = StackFit.loose,
  Clip clipBehavior = Clip.hardEdge,
  List<Widget> children = const <Widget>[],
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. alignment
   - Type: AlignmentGeometry
   - Default: AlignmentDirectional.topStart
   - Non-positioned children-এর alignment নির্ধারণ করে।

3. textDirection
   - Type: TextDirection?
   - Default: null
   - AlignmentDirectional resolve করার direction।
   - null হলে ambient Directionality থেকে নেয়।

4. fit
   - Type: StackFit
   - Default: StackFit.loose
   - Non-positioned children কী constraints পাবে তা নির্ধারণ করে।

5. clipBehavior
   - Type: Clip
   - Default: Clip.hardEdge
   - Stack boundary ছাড়ানো child geometry clip করবে কি না নির্ধারণ করে।

6. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Stack-এর child widgets-এর list।

================================================================================
🇧🇩 4.1 STACKFIT – ENUM VALUES
================================================================================

1. StackFit.loose
   - Incoming constraints loosen করে non-positioned children-কে দেয়।
   - Default value।

2. StackFit.expand
   - Non-positioned children-কে tight constraints দেয়; তারা available Stack size fill করে।

3. StackFit.passthrough
   - Incoming constraints non-positioned children-এর কাছে unchanged pass করে।

================================================================================
🇧🇩 4.2 CLIP – ENUM VALUES
================================================================================

1. Clip.none
   - Stack নিজে child geometry clip করে না।

2. Clip.hardEdge
   - Sharp edge clipping; Stack-এর default।

3. Clip.antiAlias
   - Smooth edge clipping।

4. Clip.antiAliasWithSaveLayer
   - Offscreen save layer-সহ anti-aliased clipping; performance cost বেশি।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Positioned
   - top/right/bottom/left/width/height দিয়ে Stack child position করে।

2. Positioned.fill
   - Stack-এর available area পুরো fill করে।

3. PositionedDirectional
   - start/end ব্যবহার করে direction-aware positioning করে।

4. Alignment / AlignmentDirectional
   - Non-positioned children-এর alignment value নির্ধারণ করে।

5. Align
   - একটি child-কে available area-এর মধ্যে position করে।

6. StackFit
   - Non-positioned children-এর constraints নির্ধারণ করে।

7. Clip
   - Child overflow clipping behavior নির্ধারণ করে।

8. Directionality
   - Ambient TextDirection সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Stack with center alignment

Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 200, height: 200, color: Colors.teal),
    Container(width: 100, height: 100, color: Colors.teal),
  ],
);

📌 B. StackFit.expand

Stack(
  fit: StackFit.expand,
  children: [
    Container(color: Colors.teal),
    Container(color: Colors.teal),
  ],
);

📌 C. StackFit.passthrough

Stack(
  fit: StackFit.passthrough,
  children: [
    const SizedBox(width: 200, height: 150),
    const Icon(Icons.star),
  ],
);

📌 D. Stack with Positioned

Stack(
  children: [
    Container(width: 250, height: 200, color: Colors.teal),
    const Positioned(
      top: 12,
      right: 12,
      child: Icon(Icons.close),
    ),
  ],
);

📌 E. Stack with directional alignment

Directionality(
  textDirection: TextDirection.rtl,
  child: Stack(
    alignment: AlignmentDirectional.topStart,
    children: [
      Container(width: 200, height: 150, color: Colors.teal),
      const Icon(Icons.star),
    ],
  ),
);

📌 F. Stack with overflow

Stack(
  clipBehavior: Clip.none,
  children: [
    Container(width: 200, height: 150, color: Colors.teal),
    const Positioned(
      top: -20,
      right: -20,
      child: Icon(Icons.notifications, size: 48),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Stack
- StackFit
- Positioned
- Positioned.fill
- PositionedDirectional
- AlignmentGeometry
- Alignment
- AlignmentDirectional
- Clip
- Directionality
- TextDirection
- Align

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Stack with three overlapping colored Containers.
2. Apply all common alignment values.
3. Compare StackFit.loose, expand and passthrough.
4. Place an Icon at each corner using Positioned.
5. Compare Positioned and non-positioned children.
6. Test Clip.none and Clip.hardEdge.
7. Create a notification badge outside a CircleAvatar.
8. Use AlignmentDirectional in both LTR and RTL.
9. Observe which child is painted on top.
10. Build a card with image, title and overlay action button.

================================================================================
*/
