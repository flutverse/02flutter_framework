import 'package:flutter/material.dart';

void main() => runApp(const TableRowPracticeApp());

class TableRowPracticeApp extends StatelessWidget {
  const TableRowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TableRow Widget Practice')),
        body: const Center(
          child: Table(
            border: TableBorder.all(color: Colors.deepPurple),
            children: const [
              TableRow(
                decoration: BoxDecoration(color: Color.fromARGB(255, 87, 61, 126)),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('Header 1')),
                  Padding(padding: EdgeInsets.all(8), child: Text('Header 2')),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('Cell A')),
                  Padding(padding: EdgeInsets.all(8), child: Text('Cell B')),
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TableRow)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Table ➔ [ 🎯 TableRow ]

📌 TableRow-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Table-এর জন্য একটি horizontal row configuration তৈরি করে; row-এর প্রতিটি
     child একটি cell হিসেবে কাজ করে। TableRow নিজে Widget নয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - key: row-কে শনাক্ত করার LocalKey।
   - decoration: row-এর background decoration।
   - children: row-এর cell Widget তালিকা; default const empty list।
   - onEnter এবং onExit TableRow-এর property নয়।

================================================================================
🇧🇩 3. TABLEROW – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

TableRow(
  // 1. key
  // Type: LocalKey?
  // Default: null
  // Values: LocalKey object
  key: null,

  // 2. decoration
  // Type: Decoration?
  // Default: null
  // Values: BoxDecoration(), ShapeDecoration(), etc.
  decoration: null,

  // 3. children
  // Type: List<Widget>
  // Default: const <Widget>[]
  // Values: Any list of Widget
  // Table-এর মধ্যে ব্যবহার করলে row খালি রাখা যাবে না।
  // সব TableRow-তে সমান সংখ্যক child থাকতে হবে।
  children: const <Widget>[],
);

================================================================================
🇧🇩 4. TABLE & TABLECOLUMNWIDTH – ALL MAIN PROPERTIES
================================================================================

// Table
// - children: List<TableRow>
// - columnWidths: Map<int, TableColumnWidth>?
// - defaultColumnWidth: TableColumnWidth (default const FlexColumnWidth())
// - textDirection: TextDirection?
// - border: TableBorder?
// - defaultVerticalAlignment: TableCellVerticalAlignment (default top)
// - textBaseline: TextBaseline? (required for baseline alignment)
// - Every TableRow must contain the same number of children.

// TableColumnWidth (abstract)
// Implementations: FixedColumnWidth, FlexColumnWidth, FractionColumnWidth, IntrinsicColumnWidth, MaxColumnWidth, MinColumnWidth

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. TableRow with decoration
Table(
  children: const [
    TableRow(
      decoration: BoxDecoration(color: Color(0xFFEEEEEE)),
      children: [Text('A'), Text('B')],
    ),
    TableRow(
      children: [Text('C'), Text('D')],
    ),
  ],
);

📌 Important Related Widgets:
   - Table
   - TableCell
   - DataTable

📌 H. Practice Tasks:
   1. Create a Table with a TableRow containing 3 cells.
   2. Add background decoration to a row.
   3. Keep the same number of cells in every row.
   4. Combine multiple TableRows in a Table.

================================================================================
*/
