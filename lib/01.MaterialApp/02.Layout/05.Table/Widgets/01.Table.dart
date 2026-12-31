import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TablePracticeApp());

class TablePracticeApp extends StatelessWidget {
  const TablePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Table Widget Practice')),
        body: Center(
          child: Table(
            border: TableBorder.all(color: Colors.deepPurple),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const {
              0: FixedColumnWidth(120),
              1: FlexColumnWidth(),
            },
            children: const [
              TableRow(
                decoration: BoxDecoration(color: Colors.deepPurple),
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Name', style: TextStyle(color: Colors.white)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Department', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('A')),
                  Padding(padding: EdgeInsets.all(8), child: Text('Laboratory')),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('B')),
                  Padding(padding: EdgeInsets.all(8), child: Text('Radiology')),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. Center Table-কে available body width-এর মধ্যে রাখে।
3. TableBorder.all() চারপাশে এবং cell-এর মাঝে border আঁকে।
4. defaultVerticalAlignment.middle প্রতিটি cell-এর child-কে vertical center-এ রাখে।
5. columnWidths map-এ প্রথম column-এর width 120 logical pixels fixed করা হয়েছে।
6. দ্বিতীয় column FlexColumnWidth() দিয়ে remaining table width নেয়।
7. প্রতিটি TableRow একটি row এবং তার children list প্রতিটি cell নির্দেশ করে।
8. প্রথম TableRow-এর decoration দিয়ে header row-এর background color দেওয়া হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TABLE
================================================================================

📌 Table-এর কাজ:
   - Row ও column-ভিত্তিক tabular layout তৈরি করে।
   - প্রতিটি TableRow-এর children একটি row-এর cell নির্ধারণ করে।
   - একই column-এর cell-গুলো একই column width share করে।

📌 Widget type:
   - Table একটি MultiChildRenderObjectWidget।
   - TableRow একটি Widget নয়; এটি Table-এর row configuration object।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Table-এর children list-এ TableRow দিতে হয়।
   2. প্রতিটি TableRow-তে একই সংখ্যক cell থাকতে হবে।
   3. TableRow খালি হতে পারে না।
   4. columnWidths map দিয়ে নির্দিষ্ট column-এর width override করা যায়।
   5. defaultColumnWidth-এর default FlexColumnWidth()।
   6. defaultVerticalAlignment-এর default TableCellVerticalAlignment.top।
   7. baseline alignment ব্যবহার করলে textBaseline দিতে হবে।
   8. IntrinsicColumnWidth content measure করে; বড় table-এ layout cost বাড়তে পারে।
   9. Table নিজে scrollable নয়; প্রয়োজন হলে SingleChildScrollView ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Table ও TableRow-এর সম্পর্ক বোঝা।
   - Column width নিয়ন্ত্রণ করা।
   - Cell vertical alignment নির্ধারণ করা।
   - TableBorder ও row decoration ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TABLE
================================================================================

Table({
  Key? key,
  List<TableColumnWidth>? columnWidths,
  TableColumnWidth defaultColumnWidth = const FlexColumnWidth(),
  TextDirection? textDirection,
  TableBorder? border,
  TableCellVerticalAlignment defaultVerticalAlignment =
      TableCellVerticalAlignment.top,
  TextBaseline? textBaseline,
  List<TableRow> children = const <TableRow>[],
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. columnWidths
   - Type: Map<int, TableColumnWidth>?
   - Default: null
   - Column index অনুযায়ী width strategy নির্ধারণ করে।

3. defaultColumnWidth
   - Type: TableColumnWidth
   - Default: const FlexColumnWidth()
   - Explicit columnWidths না থাকলে column width নির্ধারণ করে।

4. textDirection
   - Type: TextDirection?
   - Default: null
   - Column order ও direction-aware layout নির্ধারণ করে; null হলে Directionality থেকে নেয়।

5. border
   - Type: TableBorder?
   - Default: null
   - Table ও cell border নির্ধারণ করে।

6. defaultVerticalAlignment
   - Type: TableCellVerticalAlignment
   - Default: TableCellVerticalAlignment.top
   - Cell-এর child vertical alignment নির্ধারণ করে।

7. textBaseline
   - Type: TextBaseline?
   - Default: null
   - defaultVerticalAlignment বা TableRow cell alignment baseline হলে প্রয়োজন।

8. children
   - Type: List<TableRow>
   - Default: const <TableRow>[]
   - Table-এর rows-এর list।

================================================================================
🇧🇩 4.1 TABLEROW – CONSTRUCTOR AND PROPERTIES
================================================================================

TableRow({
  LocalKey? key,
  Decoration? decoration,
  List<Widget> children = const <Widget>[],
})

📌 Properties:

1. key → LocalKey?
   - Row identity নির্ধারণ করে।

2. decoration → Decoration?
   - পুরো row-এর background বা decoration নির্ধারণ করে।

3. children → List<Widget>
   - Row-এর cell widgets।
   - সব TableRow-তে children count সমান হতে হবে।
   - Empty list ব্যবহার করা যাবে না।

================================================================================
🇧🇩 4.2 TABLECOLUMNWIDTH – ABSTRACT CLASS AND IMPLEMENTATIONS
================================================================================

📌 TableColumnWidth
   - Table-এর column width calculation-এর abstract strategy class।

📌 Implementations:

1. FixedColumnWidth(double value)
   - নির্দিষ্ট logical-pixel width।

2. FlexColumnWidth([double value = 1.0])
   - Remaining available width flex factor অনুযায়ী ভাগ করে।

3. FractionColumnWidth(double value)
   - Table-এর available width-এর fraction অনুযায়ী width নির্ধারণ করে।

4. IntrinsicColumnWidth({double? flex})
   - Cell content-এর intrinsic width measure করে।
   - বড় table-এ ব্যয়বহুল হতে পারে।

5. MaxColumnWidth(TableColumnWidth a, TableColumnWidth b)
   - দুই strategy-এর মধ্যে বড় width নেয়।

6. MinColumnWidth(TableColumnWidth a, TableColumnWidth b)
   - দুই strategy-এর মধ্যে ছোট width নেয়।

================================================================================
🇧🇩 4.3 TABLEBORDER – CONSTRUCTOR AND PROPERTIES
================================================================================

TableBorder({
  BorderSide top = BorderSide.none,
  BorderSide right = BorderSide.none,
  BorderSide bottom = BorderSide.none,
  BorderSide left = BorderSide.none,
  BorderSide horizontalInside = BorderSide.none,
  BorderSide verticalInside = BorderSide.none,
  BorderRadius? borderRadius,
})

📌 Properties:
   - top, right, bottom, left: বাইরের edge border।
   - horizontalInside: Row-এর মাঝের horizontal border।
   - verticalInside: Column-এর মাঝের vertical border।
   - borderRadius: Outer table border-এর corner radius।

📌 Named Constructors:
   - TableBorder.all(...)
   - TableBorder.symmetric(...)
   - TableBorder(...) custom side values।

================================================================================
🇧🇩 4.4 TABLECELLVERTICALALIGNMENT – ENUM VALUES
================================================================================

1. TableCellVerticalAlignment.top
   - Cell-এর top-এ align করে; default।

2. TableCellVerticalAlignment.middle
   - Cell-এর vertical center-এ align করে।

3. TableCellVerticalAlignment.bottom
   - Cell-এর bottom-এ align করে।

4. TableCellVerticalAlignment.baseline
   - Text baseline অনুযায়ী align করে; textBaseline প্রয়োজন।

5. TableCellVerticalAlignment.fill
   - Child-কে cell-এর available height পূরণ করতে দেয়।

6. TableCellVerticalAlignment.intrinsicHeight
   - Cell-এর intrinsic height অনুযায়ী row height নির্ধারণে অংশ নেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. DataTable
   - Material-style data table তৈরি করে; header, row ও sorting support করে।

2. TableRow
   - Table-এর row configuration।

3. TableColumnWidth
   - Column width calculation strategy।

4. SingleChildScrollView
   - Table-এর content scrollable করতে পারে।

5. DataRow / DataCell
   - DataTable-এর row ও cell configuration।

6. GridView
   - Regular grid layout-এর জন্য ব্যবহার হয়।

7. TableBorder
   - Table border ও inside divider নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed and flexible columns

Table(
  columnWidths: const {
    0: FixedColumnWidth(100),
    1: FlexColumnWidth(2),
    2: FlexColumnWidth(1),
  },
  children: const [
    TableRow(
      children: [
        Text('ID'),
        Text('Name'),
        Text('Role'),
      ],
    ),
  ],
);

📌 B. Table with row decoration

Table(
  children: [
    TableRow(
      decoration: const BoxDecoration(color: Colors.teal),
      children: const [
        Padding(padding: EdgeInsets.all(8), child: Text('Header')),
        Padding(padding: EdgeInsets.all(8), child: Text('Value')),
      ],
    ),
  ],
);

📌 C. Baseline alignment

Table(
  defaultVerticalAlignment: TableCellVerticalAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: const [
    TableRow(
      children: [
        Text('Small', style: TextStyle(fontSize: 14)),
        Text('Large', style: TextStyle(fontSize: 30)),
      ],
    ),
  ],
);

📌 D. Horizontally scrollable table

SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: SizedBox(
    width: 700,
    child: Table(
      defaultColumnWidth: const FixedColumnWidth(140),
      children: const [
        TableRow(
          children: [
            Text('A'),
            Text('B'),
            Text('C'),
            Text('D'),
            Text('E'),
          ],
        ),
      ],
    ),
  ),
);

📌 E. Border only between rows

Table(
  border: const TableBorder(
    horizontalInside: BorderSide(color: Colors.grey),
  ),
  children: const [
    TableRow(children: [Text('A'), Text('B')]),
    TableRow(children: [Text('C'), Text('D')]),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Table
- TableRow
- TableColumnWidth
- FixedColumnWidth
- FlexColumnWidth
- FractionColumnWidth
- IntrinsicColumnWidth
- MaxColumnWidth
- MinColumnWidth
- TableBorder
- TableCellVerticalAlignment
- DataTable
- DataRow
- DataCell
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Table with three columns and three rows.
2. Apply TableBorder.all().
3. Use FixedColumnWidth and FlexColumnWidth together.
4. Apply decoration to a TableRow.
5. Compare top, middle, bottom and fill cell alignment.
6. Use baseline alignment with textBaseline.
7. Create a horizontally scrollable table.
8. Compare Table with DataTable and GridView.
9. Test IntrinsicColumnWidth with a table containing long text.
10. Create a table with alternating row background colors.

================================================================================
*/
