import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const CrossAxisAlignmentPracticeApp());
}

class CrossAxisAlignmentPracticeApp extends StatelessWidget {
  const CrossAxisAlignmentPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CrossAxisAlignment Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================================================
              // 01. ROW - CROSS AXIS (VERTICAL)
              // ============================================================

              const Text('01. Row - CrossAxisAlignment.start'),

              Container(
                height: 120,
                color: Colors.grey.shade300,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(width: 60, height: 60, color: Colors.deepPurple),
                    Container(width: 60, height: 90, color: Colors.orange),
                    Container(width: 60, height: 70, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // End
              const Text('02. Row - CrossAxisAlignment.end'),

              Container(
                height: 120,
                color: Colors.grey.shade300,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(width: 60, height: 60, color: Colors.deepPurple),
                    Container(width: 60, height: 90, color: Colors.orange),
                    Container(width: 60, height: 70, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Center
              const Text('03. Row - CrossAxisAlignment.center'),

              Container(
                height: 120,
                color: Colors.grey.shade300,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(width: 60, height: 60, color: Colors.deepPurple),
                    Container(width: 60, height: 90, color: Colors.orange),
                    Container(width: 60, height: 70, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Stretch
              const Text('04. Row - CrossAxisAlignment.stretch'),

              Container(
                height: 120,
                color: Colors.grey.shade300,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(width: 60, color: Colors.deepPurple),
                    Container(width: 60, color: Colors.orange),
                    Container(width: 60, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Baseline
              const Text('05. Row - CrossAxisAlignment.baseline'),

              Container(
                height: 120,
                color: Colors.grey.shade300,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: const [
                    Text('A', style: TextStyle(fontSize: 30)),
                    Text('B', style: TextStyle(fontSize: 60)),
                    Text('C', style: TextStyle(fontSize: 40)),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ============================================================
              // 02. COLUMN - CROSS AXIS (HORIZONTAL)
              // ============================================================
              const Text('06. Column - CrossAxisAlignment.start'),

              Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey.shade300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 100, height: 40, color: Colors.orange),
                    Container(width: 80, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // End
              const Text('07. Column - CrossAxisAlignment.end'),

              Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey.shade300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 100, height: 40, color: Colors.orange),
                    Container(width: 80, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Center
              const Text('08. Column - CrossAxisAlignment.center'),

              Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey.shade300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 100, height: 40, color: Colors.orange),
                    Container(width: 80, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Stretch
              const Text('09. Column - CrossAxisAlignment.stretch'),

              Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey.shade300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(height: 40, color: Colors.deepPurple),
                    Container(height: 40, color: Colors.orange),
                    Container(height: 40, color: Colors.green),
                  ],
                ),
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CrossAxisAlignment)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ SingleChildScrollView ➔ Column ➔ Row / Column

📌 CrossAxisAlignment-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Flexible layout (Row, Column) এর cross axis-এ child গুলির বিন্যাস।
   - Row-এ Cross Axis = Vertical (Top/Bottom/Center/Stretch/Baseline).
   - Column-এ Cross Axis = Horizontal (Left/Right/Center/Stretch).
   - baseline শুধু Row-এ কাজ করে এবং textBaseline required।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - start: Cross axis-এর শুরুতে। Column-এর horizontal cross axis-এ এটি TextDirection অনুযায়ী left/right হয়।
   - end: Cross axis-এর শেষে। Column-এর horizontal cross axis-এ এটি TextDirection অনুযায়ী right/left হয়।
   - center: Cross axis-এর মাঝখানে।
   - stretch: Flex-এর cross-axis constraints অনুযায়ী child-কে প্রসারিত করে (Row=available height, Column=available width); parent-এর constraints সীমা নির্ধারণ করে।
   - baseline: Text baseline অনুযায়ী align (Row only, textBaseline required).

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Row: Main Axis = Horizontal, Cross Axis = Vertical.
   - Column: Main Axis = Vertical, Cross Axis = Horizontal.
   - stretch-এ child-এর width/height না দিয়ে দিলে পুরো cross সাইজ নেয়।
   - Column-এর main axis vertical হওয়ায় baseline alignment সেখানে ব্যবহার করা যায় না; এটি horizontal Flex layout-এর জন্য।

4. Child Relationship:
   - CrossAxisAlignment Row/Column-এর parameter।
   - এর নিজস্ব কোনো child/children নেই।
   - Flex widget-এও ব্যবহৃত হয়।

5. State Management:
   - CrossAxisAlignment একটি enum type।
   - নিজের কোনো স্টেট নেই।
   - StatelessWidget-এর ভেতরে ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - Row-এর vertical cross axis-এ start সাধারণত top এবং end bottom; VerticalDirection উল্টালে এই দিকও বদলায়।
   - Column-এর horizontal cross axis-এ start/end TextDirection অনুসরণ করে; RTL-এ start ডানে এবং end বামে।
   - baseline alignment শুধু horizontal Flex layout-এ ব্যবহারযোগ্য; textBaseline অবশ্যই দিতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - CrossAxisAlignment-এর ৫টি enum value শিখা।
   - Row এবং Column-এ একই enum ব্যবহার করলে আলাদা আলাদা ভিজ্যুয়াল ফলাফল বুঝা।
   - Stretch এবং baseline alignment কীভাবে কাজ করে সেটি জানা।

================================================================================
🇧🇩 3. CROSSAXISALIGNMENT – ALL PROPERTIES WITH DEFAULT VALUES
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
//   CrossAxisAlignment.baseline- Children aligned by text baseline (horizontal Flex + textBaseline)

// Usage:
// Row(crossAxisAlignment: CrossAxisAlignment.stretch, ...)
// Column(crossAxisAlignment: CrossAxisAlignment.start, ...)

*/
/*
================================================================================
🇧🇩 4. MAINAXISALIGNMENT – ALL MAIN PROPERTIES WITH DEFAULT VALUES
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

// Usage:
// Row(mainAxisAlignment: MainAxisAlignment.center, ...)
// Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, ...)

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