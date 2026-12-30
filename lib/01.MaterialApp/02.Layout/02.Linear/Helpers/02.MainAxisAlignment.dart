import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MainAxisAlignmentPracticeApp());
}

class MainAxisAlignmentPracticeApp extends StatelessWidget {
  const MainAxisAlignmentPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MainAxisAlignment Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================================================
              // 01. ROW - HORIZONTAL MAIN AXIS
              // ============================================================

              const Text('01. Row - MainAxisAlignment'),

              // Start
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 15),

              // End
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 15),

              // Center
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 15),

              // Space Between
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 15),

              // Space Around
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 15),

              // Space Evenly
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),

              const SizedBox(height: 30),

              // ============================================================
              // 02. COLUMN - VERTICAL MAIN AXIS
              // ============================================================
              const Text('02. Column - MainAxisAlignment'),

              // Start
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // End
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Center
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Space Between
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Space Around
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Space Evenly
              Container(
                height: 250,
                color: Colors.grey.shade300,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(width: 60, height: 40, color: Colors.deepPurple),
                    Container(width: 60, height: 40, color: Colors.orange),
                    Container(width: 60, height: 40, color: Colors.green),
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MainAxisAlignment)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ SingleChildScrollView ➔ Column ➔ Row / Column

📌 MainAxisAlignment-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Flexible layout (Row, Column) এর main axis-এ child গুলির বিন্যাস।
   - Horizontal (Row) এবং Vertical (Column) main axis অনুযায়ী আলাদা আলাদা ব্যবহার।
   - Child-গুলোর মধ্যবর্তী ও বাইরের ফাঁকা জায়গা নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - start: Main axis-এর শুরুতে; দিকটি mainAxisDirection এবং TextDirection/VerticalDirection দ্বারা নির্ধারিত হয়।
   - end: Main axis-এর শেষে; দিকটি mainAxisDirection এবং TextDirection/VerticalDirection দ্বারা নির্ধারিত হয়।
   - center: Main axis-এর মাঝখানে।
   - spaceBetween: দুটি চাইল্ডের মাঝপথে সমান স্পেস, এজে স্পেস নেই।
   - spaceAround: প্রতিটি child-এর দুই পাশে সমান space; দুই প্রান্তে তার অর্ধেক space থাকে।
   - spaceEvenly: child-গুলোর মাঝখানে এবং দুই প্রান্তে সমান space থাকে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Row: Main Axis = Horizontal।
   - Column: Main Axis = Vertical।
   - MainAxisAlignment enum এর মান পরিবর্তন করলে বিন্যাস পরিবর্তন হয়।

4. Child Relationship:
   - MainAxisAlignment Row/Column-এর parameter।
   - এর নিজস্ব কোনো child/children নেই।
   - Flex widget-এও ব্যবহৃত হয়।

5. State Management:
   - MainAxisAlignment একটি enum type।
   - নিজের কোনো স্টেট নেই।
   - StatelessWidget-এর ভেতরে ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - Row-এ MainAxisAlignment.center দিলে চাইল্ডগুলো অনুভূমিকভাবে কেন্দ্রে আসবে।
   - Column-এ MainAxisAlignment.center দিলে চাইল্ডগুলো উল্লম্বভাবে কেন্দ্রে আসবে।
   - Space alignment দৃশ্যমান হতে main axis-এ অতিরিক্ত খালি জায়গা থাকতে হবে।
   - Row-তে সাধারণত সীমাবদ্ধ width এবং Column-এ সীমাবদ্ধ height প্রয়োজন; না হলে Flex তার main axis-এ যতটুকু জায়গা পায় ততটুকুই নেয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - MainAxisAlignment-এর ৬টি enum value শিখা।
   - Row এবং Column-এ একই enum ব্যবহার করলে আলাদা আলাদা ভিজ্যুয়াল ফলাফল বুঝা।
   - MainAxisAlignment.spaceBetween, spaceAround, spaceEvenly পার্থক্য চেনা।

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

// Usage:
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

// Usage:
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