import 'package:flutter/material.dart';

void main() => runApp(const TablePracticeApp());

class TablePracticeApp extends StatelessWidget {
  const TablePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Table Widget Practice')),
        body: const Center(
          child: Table(
            border: TableBorder.all(color: Colors.deepPurple),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: const [
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('A')),
                  Padding(padding: EdgeInsets.all(8), child: Text('B')),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('C')),
                  Padding(padding: EdgeInsets.all(8), child: Text('D')),
                ],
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Table)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Table ]

📌 Table-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - সারি ও কলামের tabular layout তৈরি করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - children: TableRow-এর তালিকা।
   - columnWidths: কলাম প্রস্থ নিয়ন্ত্রণ।
   - defaultColumnWidth: default কলাম প্রস্থ।
   - textDirection: টেক্সট দিক।
   - border: টেবিল বর্ডার।
   - defaultVerticalAlignment: cell-এর vertical alignment।
   - textBaseline: baseline alignment-এর জন্য TextBaseline নির্ধারণ করে;
     defaultVerticalAlignment baseline হলে এটি অবশ্যই দিতে হবে।

================================================================================
🇧🇩 3. TABLE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Table(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any Key object
  key: null,

  // 2. children
  // Type: List<TableRow>
  // Default: const <TableRow>[]
  // Values: Any list of TableRow
  children: const <TableRow>[],

  // 3. columnWidths
  // Type: Map<int, TableColumnWidth>?
  // Default: null
  // Values: {0: FixedColumnWidth(100), ...}
  columnWidths: null,

  // 4. defaultColumnWidth
  // Type: TableColumnWidth
  // Default: const FlexColumnWidth()
  // Values: FixedColumnWidth, FlexColumnWidth, FractionColumnWidth, IntrinsicColumnWidth, MaxColumnWidth, MinColumnWidth
  // FixedColumnWidth নির্দিষ্ট width দেয় এবং তুলনামূলকভাবে কম layout cost।
  // IntrinsicColumnWidth content মেপে width নির্ধারণ করে; এটি ব্যয়বহুল হতে পারে।
  defaultColumnWidth: const FlexColumnWidth(),

  // 5. textDirection
  // Type: TextDirection?
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 6. border
  // Type: TableBorder?
  // Default: null
  // Values: TableBorder.all(), TableBorder.symmetric(), etc.
  border: null,

  // 7. defaultVerticalAlignment
  // Type: TableCellVerticalAlignment
  // Default: TableCellVerticalAlignment.top
  // Values: top, middle, bottom, baseline, fill, intrinsicHeight
  defaultVerticalAlignment: TableCellVerticalAlignment.top,

  // 8. textBaseline
  // Type: TextBaseline?
  // Default: null
  // Values: TextBaseline.alphabetic, TextBaseline.ideographic
  // Required when defaultVerticalAlignment is TableCellVerticalAlignment.baseline.
  textBaseline: null,
);

================================================================================
🇧🇩 4. TABLEROW, TABLECOLUMNWIDTH, TABLEBORDER, TABLECELLVERTICALALIGNMENT – ALL MAIN PROPERTIES
================================================================================

// TableRow
// - key: LocalKey?
// - decoration: Decoration?
// - children: List<Widget> (default: const <Widget>[])
// - TableRow একটি immutable row configuration; এটি নিজে Widget নয়.
// - Table-এর প্রতিটি row-তে একই সংখ্যক child/cell থাকতে হবে এবং row খালি রাখা যাবে না.

// TableColumnWidth (abstract)
// Implementations: FixedColumnWidth, FlexColumnWidth, FractionColumnWidth, IntrinsicColumnWidth, MaxColumnWidth, MinColumnWidth

// TableBorder
// - top, right, bottom, left: BorderSide
// - horizontalInside, verticalInside: BorderSide
// - borderRadius: BorderRadius?
// static all({Color color, double width, BorderStyle style, BorderRadius? borderRadius})

// TableCellVerticalAlignment (enum)
// Values: top, middle, bottom, baseline, fill

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Table with columnWidths
Table(
  columnWidths: const {
    0: FixedColumnWidth(100),
    1: FlexColumnWidth(),
  },
  children: const [
    TableRow(children: [Text('A'), Text('B')]),
    TableRow(children: [Text('C'), Text('D')]),
  ],
);

// Horizontal scrolling table:
// SingleChildScrollView(
//   scrollDirection: Axis.horizontal,
//   child: SizedBox(
//     width: 700,
//     child: Table(
//       defaultColumnWidth: const FixedColumnWidth(140),
//       children: const [
//         TableRow(children: [Text('A'), Text('B'), Text('C'), Text('D'), Text('E')]),
//       ],
//     ),
//   ),
// )

📌 Important Related Widgets:
   - TableRow
   - DataTable
   - GridView

📌 Important Table Rules:
   - প্রতিটি TableRow-তে একই সংখ্যক child থাকতে হবে।
   - কোনো TableRow খালি হতে পারবে না।
   - baseline alignment ব্যবহার করলে textBaseline দিতে হবে।
   - অনেক কলাম থাকলে horizontal SingleChildScrollView এবং উপযুক্ত fixed width ব্যবহার করুন।

📌 H. Practice Tasks:
   1. Create a Table with 3 columns and 3 rows.
   2. Apply TableBorder.all with color.
   3. Use TableCellVerticalAlignment.middle.
   4. Set columnWidths with FixedColumnWidth.
   5. Add decoration to TableRow.

================================================================================
*/
