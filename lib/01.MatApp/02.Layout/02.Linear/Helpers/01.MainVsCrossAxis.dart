import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MainVsCrossAxisPracticeApp());
}

class MainVsCrossAxisPracticeApp extends StatelessWidget {
  const MainVsCrossAxisPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MainAxis vs CrossAxis Practice')),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[300],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10), // Vertical space
              Container(height: 80, width: 80, color: Colors.red),
              Divider(height: 10, color: Colors.grey), // Vertical space
              SizedBox(
                height: 120,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(height: 80, width: 80, color: Colors.deepPurple),
                  ],
                ),
              ),
              Divider(height: 10, color: Colors.grey), // Vertical space
              SizedBox(
                height: 120,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 80, width: 80, color: Colors.green),
                  ],
                ),
              ),
              Divider(height: 10, color: Colors.grey), // Vertical space
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MainAxisAlignment & CrossAxisAlignment)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Container ➔ Column ➔ Row ➔ Container

📌 MainAxis/CrossAxis-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Row ও Column-এর Main Axis ও Cross Axis ধারণা বুঝানো।
   - MainAxisAlignment দিয়ে মূল অক্ষে বাচ্চাদের বিন্যাস।
   - CrossAxisAlignment দিয়ে ক্রস অক্ষে বাচ্চাদের বিন্যাস।
   - Row↔Column অক্ষের সম্পর্ক বুঝা: Row-এর main=Horizontal, cross=Vertical; Column-এর main=Vertical, cross=Horizontal。

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - MainAxisAlignment: start, end, center, spaceBetween, spaceAround, spaceEvenly.
   - CrossAxisAlignment: start, end, center, stretch, baseline.
   - Row: mainAxis = Horizontal, crossAxis = Vertical.
   - Column: mainAxis = Vertical, crossAxis = Horizontal.

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Row/Column উভয়েরই main ও cross alignment properties রয়েছে।
   - Row-এ cross baseline ব্যবহার করার জন্য textBaseline required।
   - Column-এ baseline সমর্থিত নয়।
   - stretch crossAxisAlignment-এ child গুলি পুরো cross সাইজ নেয়।

4. Child Relationship:
   - MainAxisAlignment ও CrossAxisAlignment enum type।
   - Row/Column-এর প্যারামিটার হিসেবে ব্যবহার করা হয়।

5. State Management:
   - MainAxisAlignment ও CrossAxisAlignment enum type, নিজের কোনো স্টেট নেই।
   - StatelessWidget-এর ভেতরে ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - MainAxisAlignment.spaceBetween, spaceAround ও spaceEvenly দিয়ে main axis-এর ফাঁক নিয়ন্ত্রণ করা হয়।
   - Column crossAxisAlignment.stretch দিয়ে পুরো প্রস্থ জুড়ে প্রসারিত।
   - Horizontal main axis-এ start/end-এর দিক TextDirection দ্বারা প্রভাবিত হয়; vertical main axis-এ তা VerticalDirection দ্বারা প্রভাবিত হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Row ও Column-এর Main vs Cross Axis ম্যাপিং বুঝতে পারা।
   - MainAxisAlignment ও CrossAxisAlignment-এর সব values শিখা।
   - Main/Cross alignment পরিবর্তন করে ভিজ্যুয়াল পার্থক্য দেখা।

================================================================================
🇧🇩 3. MAINAXISALIGNMENT – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

// MainAxisAlignment (enum)
// Type: MainAxisAlignment
// Default: MainAxisAlignment.start
//
// Values:
//   MainAxisAlignment.start        - Children aligned at the start of the main axis
//   MainAxisAlignment.end          - Children aligned at the end of the main axis
//   MainAxisAlignment.center       - Children aligned at the center of the main axis
//   MainAxisAlignment.spaceBetween - Equal space between children, no space at edges
//   MainAxisAlignment.spaceAround  - Equal space around each child (half space at edges)
//   MainAxisAlignment.spaceEvenly  - Equal space between and around children (full space everywhere)

// Usage in layouts:
// Row(mainAxisAlignment: MainAxisAlignment.center, ...)
// Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, ...)

*/
/*
================================================================================
🇧🇩 4. CROSSAXISALIGNMENT – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// CrossAxisAlignment (enum)
// Type: CrossAxisAlignment
// Default: CrossAxisAlignment.center
//
// Values:
//   CrossAxisAlignment.start   - Children aligned at the start of the cross axis
//   CrossAxisAlignment.end     - Children aligned at the end of the cross axis
//   CrossAxisAlignment.center  - Children aligned at the center of the cross axis
//   CrossAxisAlignment.stretch - Children stretched to fill the cross axis bounds
//   CrossAxisAlignment.baseline- Children aligned by their text baseline (Row + textBaseline only)

// Usage in layouts:
// Row(crossAxisAlignment: CrossAxisAlignment.stretch, ...)
// Column(crossAxisAlignment: CrossAxisAlignment.start, ...)

*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Row vs Column Axes

// Row: Main axis = Horizontal, Cross axis = Vertical
Row(
  mainAxisAlignment: MainAxisAlignment.center,     // horizontal center
  crossAxisAlignment: CrossAxisAlignment.end,      // vertical bottom
  children: [Icon(Icons.home), Icon(Icons.star)],
);

// Column: Main axis = Vertical, Cross axis = Horizontal
Column(
  mainAxisAlignment: MainAxisAlignment.spaceBetween, // vertical spread
  crossAxisAlignment: CrossAxisAlignment.stretch,    // horizontal full width
  children: [Container(color: Colors.red, height: 50)],
);

📌 B. SpaceBetween / spaceAround / spaceEvenly Visual Difference

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Container(width: 50, height: 50, color: Colors.red),
    Container(width: 50, height: 50, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.blue),
  ],
);

// Try spaceAround and spaceEvenly with the same three children.
Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    Container(width: 50, height: 50, color: Colors.red),
    Container(width: 50, height: 50, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.blue),
  ],
);

Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Container(width: 50, height: 50, color: Colors.red),
    Container(width: 50, height: 50, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.blue),
  ],
);

📌 C. baseline alignment in Row

Row(
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: [
    const Text('A', style: TextStyle(fontSize: 30)),
    const Text('B', style: TextStyle(fontSize: 60)),
  ],
);

📌 G. Important Related Widgets:
   - Row
   - Column
   - MainAxisAlignment
   - CrossAxisAlignment
   - MainAxisSize
   - TextBaseline
   - Wrap
   - Flex

📌 H. Practice Tasks:
   1. Create a Row with MainAxisAlignment.center and CrossAxisAlignment.end.
   2. Create a Column with MainAxisAlignment.spaceEvenly.
   3. Compare spaceBetween, spaceAround, spaceEvenly side-by-side in Rows.
   4. Use CrossAxisAlignment.stretch in a Row (full height children).
   5. Use CrossAxisAlignment.stretch in a Column (full width children).
   6. Align different sized Text widgets with baseline alignment.
   7. Swap main/cross behaviors by exchanging Row and Column.

================================================================================
*/