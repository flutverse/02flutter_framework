import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MarginPracticeApp());

class MarginPracticeApp extends StatelessWidget {
  const MarginPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Container Margin Practice')),
        body: Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            color: Colors.teal.shade100,
            child: const Text('Margin'),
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
3. Center Container-কে available space-এর কেন্দ্রে রাখে।
4. Container-এর margin property-তে EdgeInsets.all(24) দেওয়া হয়েছে।
5. Margin Container-এর decorated area-এর বাইরে 24 logical pixels space রাখে।
6. color Container-এর decoration/background color নির্ধারণ করে।
7. Text হলো Container-এর child; এটি margin-এর বাইরে নয়, Container-এর ভেতরে থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MARGIN
================================================================================

📌 Margin কী?
   - Margin হলো কোনো widget-এর বাইরের ফাঁকা জায়গা।
   - Flutter-এ Margin নামে আলাদা কোনো Widget বা class নেই।
   - Container-এর margin property অথবা অন্য layout widget-এর মাধ্যমে বাইরের
     spacing তৈরি করা হয়।

📌 Margin ও Padding-এর পার্থক্য:
   - Margin: decorated box-এর বাইরে space তৈরি করে।
   - Padding: child এবং তার surrounding content/decoration-এর মধ্যে space তৈরি করে।
   - Container-এ margin ও padding একসঙ্গে ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বিষয়:
   1. Container.margin-এর type হলো EdgeInsetsGeometry?।
   2. margin-এর default value null।
   3. EdgeInsets.all(16) চারদিকে সমান margin দেয়।
   4. EdgeInsets.symmetric(horizontal: 16, vertical: 8) horizontal ও vertical
      spacing আলাদাভাবে নির্ধারণ করে।
   5. EdgeInsets.only(...) দিয়ে নির্দিষ্ট side-এ spacing দেওয়া যায়।
   6. EdgeInsetsDirectional text direction অনুযায়ী start/end spacing নির্ধারণ করে।
   7. Margin নিজে child, state বা interaction পরিচালনা করে না।

📌 শেখার লক্ষ্য:
   - Container.margin-এর কাজ বোঝা।
   - EdgeInsets-এর বিভিন্ন constructor ব্যবহার করা।
   - Margin ও Padding-এর পার্থক্য চিহ্নিত করা।
   - Layout constraints-এর সঙ্গে margin-এর সম্পর্ক পর্যবেক্ষণ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CONTAINER.MARGIN
================================================================================

Container({
  EdgeInsetsGeometry? margin,
  ...
})

📌 margin
   - Type: EdgeInsetsGeometry?
   - Default: null
   - Purpose: Container-এর decorated area-এর বাইরে empty space নির্ধারণ করে।
   - Accepted values: EdgeInsets, EdgeInsetsDirectional অথবা অন্য
     EdgeInsetsGeometry implementation।

📌 Margin configuration examples:

// All sides
margin: const EdgeInsets.all(16),

// Horizontal and vertical
margin: const EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 8,
),

// Individual sides
margin: const EdgeInsets.only(
  left: 12,
  top: 8,
  right: 12,
  bottom: 16,
),

// Direction-aware spacing
margin: const EdgeInsetsDirectional.only(
  start: 16,
  end: 8,
  top: 12,
),

================================================================================
🇧🇩 4.1 EDGEINSETS – RELEVANT CONSTRUCTORS
================================================================================

1. EdgeInsets.all(double value)
   - চারদিকে একই spacing নির্ধারণ করে।

2. EdgeInsets.fromLTRB(double left, double top, double right, double bottom)
   - চারটি side আলাদাভাবে নির্ধারণ করে।

3. EdgeInsets.only({left, top, right, bottom})
   - নির্দিষ্ট side-গুলোর spacing নির্ধারণ করে।

4. EdgeInsets.symmetric({horizontal, vertical})
   - Horizontal এবং vertical spacing নির্ধারণ করে।

5. EdgeInsets.zero
   - সব side-এর spacing শূন্য করে।

6. EdgeInsetsDirectional.only({start, top, end, bottom})
   - TextDirection অনুযায়ী start/end spacing নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Container
   - margin property-এর মাধ্যমে decorated area-এর বাইরে spacing তৈরি করে।

2. Padding
   - Child-এর চারপাশে ভিতরের spacing তৈরি করার dedicated widget।

3. EdgeInsets
   - Physical left, top, right এবং bottom spacing নির্ধারণ করে।

4. EdgeInsetsDirectional
   - Direction-aware start এবং end spacing নির্ধারণ করে।

5. EdgeInsetsGeometry
   - EdgeInsets ও EdgeInsetsDirectional-এর common base type।

6. SizedBox
   - নির্দিষ্ট width/height বা widget-এর মাঝে fixed gap তৈরি করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Equal margin

Container(
  margin: const EdgeInsets.all(20),
  color: Colors.teal.shade100,
  child: const Text('Equal margin'),
);

📌 B. Horizontal and vertical margin

Container(
  margin: const EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 12,
  ),
  color: Colors.teal.shade100,
  child: const Text('Symmetric margin'),
);

📌 C. Individual side margin

Container(
  margin: const EdgeInsets.only(
    left: 20,
    top: 10,
    right: 30,
    bottom: 16,
  ),
  color: Colors.teal.shade100,
  child: const Text('Only margin'),
);

📌 D. Compare margin and padding

Container(
  margin: const EdgeInsets.all(20),
  padding: const EdgeInsets.all(12),
  color: Colors.teal.shade100,
  child: const Text('Margin outside, padding inside'),
);

📌 E. Use Padding widget

Padding(
  padding: const EdgeInsets.all(20),
  child: Container(
    color: Colors.teal.shade100,
    child: const Text('Padding widget'),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Container
- EdgeInsets
- EdgeInsetsDirectional
- EdgeInsetsGeometry
- Padding
- SizedBox
- Center
- BoxConstraints

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Set equal margin on all four sides of a Container.
2. Use EdgeInsets.symmetric() for horizontal and vertical margin.
3. Use EdgeInsets.only() to set different values on each side.
4. Compare EdgeInsets with EdgeInsetsDirectional.
5. Apply margin and padding to the same Container.
6. Replace Container.margin with a Padding widget and compare the layout.
7. Place two Containers in a Column and use margin to create space between them.

================================================================================
*/
