import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const StackAlignApp());

class StackAlignApp extends StatelessWidget {
  const StackAlignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Alignment Practice')),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              const SizedBox(
                width: 250,
                height: 200,
                child: ColoredBox(color: Colors.teal),
              ),
              Icon(Icons.star, color: Colors.teal.shade900, size: 50),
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
3. Stack-এর প্রথম child teal background এবং এটি Stack-এর size নির্ধারণে সাহায্য করে।
4. দ্বিতীয় child হলো dark-teal Icon।
5. alignment: Alignment.center non-positioned children-কে Stack-এর center-এ রাখে।
6. এখানে কোনো Positioned child নেই; তাই সব children Stack alignment অনুসরণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – STACK ALIGNMENT
================================================================================

📌 Stack alignment-এর কাজ:
   - Stack-এর non-positioned children-কে নির্দিষ্ট জায়গায় position করে।
   - alignment-এর type AlignmentGeometry; তাই Alignment ও AlignmentDirectional
     দুটিই ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Stack-এর default alignment AlignmentDirectional.topStart।
   2. alignment শুধু non-positioned children-এর জন্য প্রযোজ্য।
   3. Positioned children top, right, bottom, left, width ও height অনুযায়ী position হয়।
   4. Alignment custom x/y coordinate গ্রহণ করে।
   5. AlignmentDirectional TextDirection অনুযায়ী start/end resolve করে।
   6. Stack-এর size সাধারণত non-positioned children-এর layout থেকে নির্ধারিত হয়;
      positioned children Stack-এর size নির্ধারণ করে না।
   7. Alignment coordinate -1.0 থেকে +1.0-এর বাইরেও হতে পারে; এতে child Stack
      bounds-এর বাইরে position হতে পারে।

📌 শেখার লক্ষ্য:
   - Non-positioned child align করা।
   - Alignment ও AlignmentDirectional ব্যবহার করা।
   - Custom coordinate বোঝা।
   - Stack alignment ও Positioned-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – STACK.ALIGNMENT
================================================================================

Stack({
  AlignmentGeometry alignment = AlignmentDirectional.topStart,
  TextDirection? textDirection,
  ...
})

📌 alignment
   - Type: AlignmentGeometry
   - Default: AlignmentDirectional.topStart
   - Non-positioned children-এর alignment নির্ধারণ করে।

📌 textDirection
   - Type: TextDirection?
   - Default: null
   - AlignmentDirectional resolve করার direction।
   - null হলে ambient Directionality থেকে নেয়।

================================================================================
🇧🇩 4.1 ALIGNMENT – PRESET VALUES AND COORDINATES
================================================================================

📌 Preset values:

1. Alignment.topLeft       → (-1, -1)
2. Alignment.topCenter     → ( 0, -1)
3. Alignment.topRight      → ( 1, -1)
4. Alignment.centerLeft    → (-1,  0)
5. Alignment.center        → ( 0,  0)
6. Alignment.centerRight   → ( 1,  0)
7. Alignment.bottomLeft    → (-1,  1)
8. Alignment.bottomCenter  → ( 0,  1)
9. Alignment.bottomRight   → ( 1,  1)

📌 Custom Alignment(x, y):
   - x = -1 left, 0 center, +1 right।
   - y = -1 top, 0 center, +1 bottom।
   - Value range-এর বাইরে গেলে child Stack bounds-এর বাইরে যেতে পারে।

📌 Directional examples:
   - AlignmentDirectional.topStart
   - AlignmentDirectional.centerEnd
   - AlignmentDirectional.bottomStart

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Positioned
   - Stack-এর child-কে top/right/bottom/left বা width/height দিয়ে position করে।

2. Positioned.fill
   - Stack-এর available area পুরো fill করে।

3. PositionedDirectional
   - start/end ব্যবহার করে direction-aware position নির্ধারণ করে।

4. Align
   - Single child-কে available area-এর মধ্যে position করে।

5. AlignmentGeometry
   - Alignment ও AlignmentDirectional-এর common base type।

6. StackFit
   - Non-positioned children-এর constraints কীভাবে দেওয়া হবে তা নিয়ন্ত্রণ করে।

7. Directionality
   - Ambient TextDirection সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Top-left alignment

Stack(
  alignment: Alignment.topLeft,
  children: [
    Container(width: 250, height: 200, color: Colors.teal),
    const Icon(Icons.star),
  ],
);

📌 B. Bottom-right alignment

Stack(
  alignment: Alignment.bottomRight,
  children: [
    Container(width: 250, height: 200, color: Colors.teal),
    const Icon(Icons.star),
  ],
);

📌 C. Custom alignment

Stack(
  alignment: const Alignment(0.5, -0.5),
  children: [
    Container(width: 250, height: 200, color: Colors.teal),
    const Icon(Icons.star),
  ],
);

📌 D. Directional alignment

Directionality(
  textDirection: TextDirection.rtl,
  child: Stack(
    alignment: AlignmentDirectional.topStart,
    children: [
      Container(width: 250, height: 200, color: Colors.teal),
      const Icon(Icons.star),
    ],
  ),
);

📌 E. Positioned child ignores Stack alignment

Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 250, height: 200, color: Colors.teal),
    const Positioned(
      top: 8,
      right: 8,
      child: Icon(Icons.close),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Stack
- AlignmentGeometry
- Alignment
- AlignmentDirectional
- Positioned
- Positioned.fill
- PositionedDirectional
- Align
- StackFit
- Directionality
- TextDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Apply all nine standard Alignment values to a Stack.
2. Position an Icon at the top-right using alignment.
3. Position a Text widget at the bottom-center.
4. Experiment with custom x and y coordinates.
5. Compare Alignment and AlignmentDirectional in LTR and RTL.
6. Add a Positioned child and observe that Stack alignment does not position it.
7. Compare Stack alignment with Align.
8. Use PositionedDirectional for a start/end position.

================================================================================
*/
