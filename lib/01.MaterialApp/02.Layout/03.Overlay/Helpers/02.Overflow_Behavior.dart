import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const StackOverflowApp());

class StackOverflowApp extends StatelessWidget {
  const StackOverflowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Overflow Practice')),
        body: Center(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Container(width: 200, height: 150, color: Colors.teal),
              const Positioned(
                top: -30,
                right: -30,
                child: Icon(Icons.star, size: 70, color: Colors.teal),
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
3. প্রথম Container Stack-এর 200 × 150 size নির্ধারণ করে।
4. Positioned child-কে top ও right থেকে negative offset-এ বসায়।
5. clipBehavior: Clip.hardEdge Stack-এর boundary-এর বাইরে child-এর geometry
   clip করে।
6. Icon-এর Stack boundary-এর বাইরে থাকা অংশ দেখা যায় না।

================================================================================
🇧🇩 3. LEARNING TOPIC – STACK OVERFLOW AND CLIPPING
================================================================================

📌 Stack overflow:
   - Positioned বা transformed child Stack-এর bounds-এর বাইরে যেতে পারে।
   - Stack.clipBehavior নির্ধারণ করে child geometry-এর overflow clip হবে কি না।

📌 Important:
   1. Stack.clipBehavior default Clip.hardEdge।
   2. Clip.none হলে Stack নিজে overflow clip করে না।
   3. Clip.hardEdge sharp edge-এ clip করে।
   4. Clip.antiAlias smooth edge-এ clip করে।
   5. Clip.antiAliasWithSaveLayer offscreen save layer ব্যবহার করে; rendering cost
      বেশি হতে পারে।
   6. Stack-এর clipBehavior child-এর সব paint effect clip করে না; যেমন shadow বা
      কিছু transform paint effect Stack-এর bounds ছাড়াতে পারে।
   7. Clip.none Stack-এর clipping বন্ধ করে; ancestor widget তবুও content clip করতে পারে।

📌 শেখার লক্ষ্য:
   - Stack overflow বোঝা।
   - Clip enum values ব্যবহার করা।
   - Positioned child-এর overflow নিয়ন্ত্রণ করা।
   - Clipping ও painting-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – STACK.CLIPBEHAVIOR
================================================================================

Stack({
  Clip clipBehavior = Clip.hardEdge,
  ...
})

📌 clipBehavior
   - Type: Clip
   - Default: Clip.hardEdge
   - Stack child-এর geometry bounds ছাড়ালে clipping behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 CLIP – ENUM VALUES
================================================================================

1. Clip.none
   - Stack নিজে child overflow clip করে না।

2. Clip.hardEdge
   - Anti-aliasing ছাড়া sharp edge-এ clip করে।
   - Stack-এর default value।

3. Clip.antiAlias
   - Anti-aliasing ব্যবহার করে smooth edge-এ clip করে।

4. Clip.antiAliasWithSaveLayer
   - Anti-aliased clipping-এর আগে offscreen save layer তৈরি করে।
   - Performance cost বেশি; প্রয়োজন ছাড়া ব্যবহার করো না।

📌 Dart enum properties:
   - name: enum value-এর নাম।
   - index: declaration order অনুযায়ী index।
   - values: সব Clip value-এর list।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Positioned
   - Stack-এর child-কে top/right/bottom/left বা width/height দিয়ে position করে।

2. Transform
   - Child-এর paint transform করে; Stack-এর clipping behavior-এর সঙ্গে সম্পর্কিত।

3. ClipRect
   - Rectangular region-এ child clip করে।

4. ClipRRect
   - Rounded rectangle shape-এ child clip করে।

5. ClipPath
   - Custom path অনুযায়ী child clip করে।

6. Stack
   - Multiple child overlap করে; clipBehavior property গ্রহণ করে।

7. CustomClipper
   - ClipPath-এর custom clipping path তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Allow overflow

Stack(
  clipBehavior: Clip.none,
  children: [
    Container(width: 200, height: 150, color: Colors.teal),
    const Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

📌 B. Hard-edge clipping

Stack(
  clipBehavior: Clip.hardEdge,
  children: [
    Container(width: 200, height: 150, color: Colors.teal),
    const Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

📌 C. Rounded clipping

ClipRRect(
  borderRadius: BorderRadius.circular(16),
  child: Stack(
    children: [
      Container(width: 200, height: 150, color: Colors.teal),
      const Positioned(
        top: -20,
        right: -20,
        child: Icon(Icons.star, size: 60),
      ),
    ],
  ),
);

📌 D. Notification badge outside avatar

Stack(
  clipBehavior: Clip.none,
  children: [
    const CircleAvatar(child: Icon(Icons.person)),
    const Positioned(
      top: -4,
      right: -4,
      child: CircleAvatar(radius: 6, backgroundColor: Colors.teal),
    ),
  ],
);

📌 E. Compare Clip values

for (final behavior in Clip.values) {
  debugPrint(behavior.name);
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Stack
- Clip
- Positioned
- Transform
- ClipRect
- ClipRRect
- ClipPath
- CustomClipper
- CircleAvatar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Test all four Clip values on a Stack.
2. Move an Icon outside the Stack boundary.
3. Use Clip.none to show child overflow.
4. Use Clip.hardEdge to hide child overflow.
5. Create a notification badge outside a CircleAvatar.
6. Compare Clip.hardEdge and Clip.antiAlias.
7. Compare Stack clipping with ClipRect.
8. Observe whether shadows are clipped in the same way as child geometry.

================================================================================
*/
