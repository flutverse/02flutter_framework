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
        body: Center(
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
   - Table-এর একটি row-তে সমান cell সাজানো।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - children: row-এর cell Widget তালিকা।
   - decoration: row-এর background decoration।
   - key: Widget key।
   - onEnter/onExit: pointer enter/exit callback।

================================================================================
🇧🇩 3. TABLEROW – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

TableRow(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any Key object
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
  children: const <Widget>[],

  // 4. onEnter
  // Type: PointerEnterEventListener?
  // Default: null
  // Values: (event) { ... }
  onEnter: null,

  // 5. onExit
  // Type: PointerExitEventListener?
  // Default: null
  // Values: (event) { ... }
  onExit: null,
);

================================================================================
🇧🇩 4. TABLE & TABLECOLUMNWIDTH – ALL MAIN PROPERTIES
================================================================================

// Table
// - children: List<TableRow>
// - columnWidths: Map<int, TableColumnWidth>?
// - defaultColumnWidth: TableColumnWidth (default FlexColumnWidth(1.0))
// - textDirection: TextDirection?
// - border: TableBorder?
// - defaultVerticalAlignment: TableCellVerticalAlignment (default top)
// - textBaseline: TextBaseline?

// TableColumnWidth (abstract)
// Implementations: FixedColumnWidth, FlexColumnWidth, FractionColumnWidth, IntrinsicColumnWidth, MaxColumnWidth, MinColumnWidth

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. TableRow with decoration
TableRow(
  decoration: BoxDecoration(color: Colors.grey.shade200),
  children: const [Text('A'), Text('B')],
);

📌 Important Related Widgets:
   - Table
   - TableCell
   - DataTable

📌 H. Practice Tasks:
   1. Create a TableRow with 3 cells.
   2. Add background decoration to a row.
   3. Use onEnter/onExit for hover effects.
   4. Combine multiple TableRows in a Table.

================================================================================
*/
