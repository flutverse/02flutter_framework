import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TableRowPracticeApp());

class TableRowPracticeApp extends StatelessWidget {
  const TableRowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TableRow Practice')),
        body: Center(
          child: Table(
            border: TableBorder.all(color: Colors.teal),
            children: const [
              TableRow(
                decoration: BoxDecoration(color: Colors.teal),
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Header 1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Header 2',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Cell A'),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Cell B'),
                  ),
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
🇧🇩 2. CLASS OVERVIEW – TABLEROW
================================================================================

📌 TableRow কী?
   - TableRow হলো Table-এর একটি horizontal row configuration।
   - এটি Widget নয়; Table-এর children list-এ row configuration হিসেবে ব্যবহৃত হয়।
   - TableRow-এর প্রতিটি child একটি cell-এর content হিসেবে কাজ করে।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. একই Table-এর সব TableRow-তে সমান সংখ্যক child থাকতে হবে।
   2. TableRow-এর children list empty হতে পারবে না।
   3. TableRow-এর children যেকোনো Widget হতে পারে।
   4. Table cell-এর vertical alignment আলাদাভাবে নিয়ন্ত্রণ করতে TableCell ব্যবহার
      করা যায়।
   5. decoration পুরো row-এর background decoration নির্ধারণ করে।
   6. key হলো LocalKey; Table rebuild হলে row identity ধরে রাখতে সাহায্য করে।

================================================================================
🇧🇩 3. CONSTRUCTOR
================================================================================

const TableRow({
  LocalKey? key,
  Decoration? decoration,
  List<Widget> children = const <Widget>[],
})

📌 Constructor Parameters:

1. key
   - Type: LocalKey?
   - Default: null
   - Table-এর মধ্যে row identity নির্ধারণ করে।

2. decoration
   - Type: Decoration?
   - Default: null
   - পুরো row-এর background বা decoration নির্ধারণ করে।

3. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Row-এর cell content widgets-এর list।
   - Table-এর মধ্যে ব্যবহার করলে empty list দেওয়া যাবে না।

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. key → LocalKey?
   - Row-এর identity।

2. decoration → Decoration?
   - Row-এর background decoration।

3. children → List<Widget>
   - Row-এর cell content widgets।

📌 TableRow-এর নিজস্ব custom method বা mutable state নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Table
   - TableRow configuration-গুলোকে rows হিসেবে render করে।

2. TableCell
   - Table-এর একটি cell-এর vertical alignment override করে।

3. TableCellVerticalAlignment
   - Cell-এর top, middle, bottom, baseline বা fill alignment নির্ধারণ করে।

4. TableBorder
   - Table-এর outer ও inner border নির্ধারণ করে।

5. Decoration / BoxDecoration
   - TableRow-এর background decoration তৈরি করে।

6. TableColumnWidth
   - Table-এর column width strategy নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. TableRow with background decoration

Table(
  children: const [
    TableRow(
      decoration: BoxDecoration(color: Color(0xFFEEEEEE)),
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Text('A'),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Text('B'),
        ),
      ],
    ),
    TableRow(
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Text('C'),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Text('D'),
        ),
      ],
    ),
  ],
);

📌 B. TableCell with custom vertical alignment

Table(
  children: const [
    TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text('Centered cell'),
        ),
        Text('Default cell'),
      ],
    ),
  ],
);

📌 C. Stable row keys

Table(
  children: [
    TableRow(
      key: const ValueKey('header-row'),
      children: const [
        Text('Name'),
        Text('Value'),
      ],
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TableRow
- Table
- TableCell
- TableCellVerticalAlignment
- TableBorder
- TableColumnWidth
- Decoration
- BoxDecoration
- LocalKey
- ValueKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a TableRow with two cells.
2. Add a background BoxDecoration.
3. Give every row the same number of children.
4. Use Padding inside each cell.
5. Use TableCell to change vertical alignment.
6. Add a ValueKey to a TableRow.
7. Combine multiple TableRow objects inside Table.
8. Compare TableRow with DataRow used by DataTable.

================================================================================
*/
