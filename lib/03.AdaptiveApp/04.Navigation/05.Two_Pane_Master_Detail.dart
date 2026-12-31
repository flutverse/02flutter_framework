import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TwoPaneMasterDetailExample(),
    );
  }
}

class TwoPaneMasterDetailExample extends StatefulWidget {
  const TwoPaneMasterDetailExample({super.key});

  @override
  State<TwoPaneMasterDetailExample> createState() =>
      _TwoPaneMasterDetailExampleState();
}

class _TwoPaneMasterDetailExampleState
    extends State<TwoPaneMasterDetailExample> {
  int selectedIndex = 0;

  final List<String> items = [
    'Flutter',
    'Dart',
    'Material Design',
    'Cupertino',
    'Responsive UI',
  ];

  final List<String> descriptions = [
    'Flutter is an open-source UI framework for building applications.',
    'Dart is a programming language used to develop Flutter applications.',
    'Material Design is a design system developed by Google.',
    'Cupertino provides iOS-style widgets in Flutter.',
    'Responsive UI adapts its layout to available screen space.',
  ];

  void selectItem(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget buildMasterList() {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          selected: selectedIndex == index,
          leading: const Icon(Icons.article_outlined),
          title: Text(items[index]),
          onTap: () => selectItem(index),
        );
      },
    );
  }

  Widget buildDetailView() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            items[selectedIndex],
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            descriptions[selectedIndex],
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Two Pane Master Detail')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWideScreen = constraints.maxWidth >= 700;

          if (isWideScreen) {
            return Row(
              children: [
                SizedBox(width: 240, child: buildMasterList()),
                const VerticalDivider(width: 1),
                Expanded(child: buildDetailView()),
              ],
            );
          }

          return buildMasterList();
        },
      ),
      floatingActionButton: null,
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে Responsive Two-Pane Master-Detail layout তৈরি করা হয়েছে।

Wide Screen (700 pixels বা বেশি):
  Scaffold
    └── LayoutBuilder
         └── Row
              ├── Master List
              ├── VerticalDivider
              └── Detail View

Narrow Screen (700 pixels-এর কম):
  Scaffold
    └── Master List

Narrow screen-এ কোনো item নির্বাচন করলে selectedIndex পরিবর্তন হয়।
এই basic example-এ detail content wide screen-এ পাশাপাশি প্রদর্শিত হয়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. main()

   Application-এর entry point।

2. MyApp

   Root application widget।

3. TwoPaneMasterDetailExample

   StatefulWidget হিসেবে তৈরি করা হয়েছে, কারণ selected item পরিবর্তিত হয়।

4. selectedIndex

   Master list-এর বর্তমানে নির্বাচিত item-এর index সংরক্ষণ করে।

5. items

   Master list-এর item title সংরক্ষণ করে।

6. descriptions

   প্রতিটি item-এর detail description সংরক্ষণ করে।

7. selectItem()

   Item নির্বাচন করলে setState() ব্যবহার করে selectedIndex পরিবর্তন করে।

8. buildMasterList()

   ListView.builder ব্যবহার করে master list তৈরি করে।

9. ListView.builder

   প্রয়োজন অনুযায়ী list item তৈরি করে।

10. ListTile

    প্রতিটি master item-এর visual row তৈরি করে।

11. selected

    বর্তমানে নির্বাচিত item-এর selected appearance নির্ধারণ করে।

12. onTap

    Item-এ tap করলে callback চালু করে।

13. buildDetailView()

    নির্বাচিত item-এর title এবং description প্রদর্শন করে।

14. LayoutBuilder

    Parent-এর available constraints অনুযায়ী layout নির্বাচন করে।

15. constraints.maxWidth

    Available maximum width প্রদান করে।

16. isWideScreen

    Screen width 700 বা তার বেশি কি না নির্ধারণ করে।

17. Row

    Master list ও detail view পাশাপাশি সাজায়।

18. SizedBox

    Master list-এর width 240 pixels নির্ধারণ করে।

19. VerticalDivider

    Master এবং detail pane-এর মধ্যে vertical divider তৈরি করে।

20. Expanded

    Detail view-কে অবশিষ্ট horizontal space ব্যবহার করতে দেয়।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

Two-Pane Master-Detail কী?

Master-Detail হলো একটি UI design pattern, যেখানে information
দুটি সম্পর্কিত অংশে প্রদর্শিত হয়।

Master Pane:
  - Item list প্রদর্শন করে।
  - User কোন item নির্বাচন করবে তা নির্ধারণ করে।

Detail Pane:
  - নির্বাচিত item-এর বিস্তারিত তথ্য প্রদর্শন করে।
  - Master selection অনুযায়ী content পরিবর্তিত হয়।

উদাহরণ:

Email Application:
  Master → Email List
  Detail → Selected Email

File Manager:
  Master → File List
  Detail → File Information

Settings Application:
  Master → Settings Categories
  Detail → Selected Settings

Responsive Master-Detail:

Screen size অনুযায়ী pane-এর layout পরিবর্তিত হয়।

Narrow Screen:
  - সাধারণত একটি pane প্রদর্শিত হয়।
  - Master থেকে Detail-এ navigation করা হয়।
  - জায়গা সীমিত থাকায় পাশাপাশি দুটি pane রাখা হয় না।

Wide Screen:
  - Master ও Detail পাশাপাশি থাকে।
  - একই screen-এ selection এবং detail দেখা যায়।
  - Desktop ও tablet interface-এর জন্য উপযোগী।

Important:

Two-Pane Master-Detail Flutter-এর কোনো একক built-in widget নয়।
LayoutBuilder, Row, ListView এবং অন্যান্য widget ব্যবহার করে
এই pattern তৈরি করা হয়।

এই উদাহরণটি narrow screen-এ master list প্রদর্শন করে।
সম্পূর্ণ mobile navigation flow তৈরি করতে selected item-এর
detail page-এ route navigation যোগ করা যেতে পারে।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. LayoutBuilder

Parent constraints অনুযায়ী layout তৈরি করে।

Constructor:

LayoutBuilder({
  Key? key,
  required Widget Function(
    BuildContext context,
    BoxConstraints constraints,
  ) builder,
})

গুরুত্বপূর্ণ properties:
  - builder

B. BoxConstraints

Widget-এর minimum এবং maximum dimensions নির্ধারণ করে।

গুরুত্বপূর্ণ properties:
  - minWidth
  - maxWidth
  - minHeight
  - maxHeight
  - biggest
  - smallest
  - hasBoundedWidth
  - hasBoundedHeight
  - hasInfiniteWidth
  - hasInfiniteHeight

গুরুত্বপূর্ণ methods:
  - constrain()
  - constrainWidth()
  - constrainHeight()
  - loosen()
  - deflate()
  - enforce()
  - tighten()

C. ListView.builder

Scrollable list তৈরি করে।

গুরুত্বপূর্ণ properties:
  - itemBuilder
  - itemCount
  - itemExtent
  - prototypeItem
  - padding
  - controller
  - physics
  - shrinkWrap
  - primary
  - reverse
  - scrollDirection

D. ListTile

Material list item তৈরি করে।

গুরুত্বপূর্ণ properties:
  - leading
  - title
  - subtitle
  - trailing
  - isThreeLine
  - dense
  - visualDensity
  - selected
  - selectedColor
  - selectedTileColor
  - onTap
  - onLongPress
  - enabled
  - contentPadding
  - shape
  - tileColor

E. Expanded

Row, Column অথবা Flex-এর available remaining space ব্যবহার করে।

গুরুত্বপূর্ণ properties:
  - flex
  - child

F. VerticalDivider

Vertical divider তৈরি করে।

গুরুত্বপূর্ণ properties:
  - width
  - thickness
  - indent
  - endIndent
  - color

================================================================================
05. RELATED API REFERENCE
================================================================================

A. Row

Children-কে horizontal direction-এ সাজায়।

গুরুত্বপূর্ণ properties:
  - children
  - mainAxisAlignment
  - mainAxisSize
  - crossAxisAlignment
  - textDirection
  - verticalDirection
  - spacing

B. Column

Children-কে vertical direction-এ সাজায়।

গুরুত্বপূর্ণ properties:
  - children
  - mainAxisAlignment
  - mainAxisSize
  - crossAxisAlignment
  - textDirection
  - verticalDirection
  - spacing

C. SizedBox

Width ও height নির্ধারণ করে।

গুরুত্বপূর্ণ properties:
  - width
  - height
  - child

D. Padding

Child-এর চারপাশে padding তৈরি করে।

গুরুত্বপূর্ণ properties:
  - padding
  - child

E. Divider

Horizontal divider তৈরি করে।

গুরুত্বপূর্ণ properties:
  - height
  - thickness
  - indent
  - endIndent
  - color

F. StatefulWidget

State পরিবর্তনযোগ্য widget তৈরি করে।

গুরুত্বপূর্ণ methods:
  - createState()

G. State

StatefulWidget-এর mutable state পরিচালনা করে।

গুরুত্বপূর্ণ properties:
  - context
  - mounted
  - widget

গুরুত্বপূর্ণ methods:
  - setState()
  - initState()
  - dispose()
  - didUpdateWidget()

H. Scaffold

Material application-এর basic page structure তৈরি করে।

গুরুত্বপূর্ণ properties:
  - appBar
  - body
  - drawer
  - floatingActionButton
  - bottomNavigationBar
  - backgroundColor

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Master list-এ আরও item যোগ করুন।

2. প্রতিটি item-এর জন্য আলাদা description তৈরি করুন।

3. Master pane-এর width 240 থেকে 300 করুন।

4. Breakpoint 700 থেকে 800 করুন।

5. Selected ListTile-এর selectedTileColor পরিবর্তন করুন।

6. Master এবং Detail pane-এর মাঝখানে VerticalDivider পরিবর্তন করুন।

7. Detail pane-এ image এবং additional information যোগ করুন।

8. ListView.builder-এর পরিবর্তে ListView ব্যবহার করে পরীক্ষা করুন।

9. Row-এর পরিবর্তে অন্য layout arrangement পরীক্ষা করুন।

10. Narrow screen-এ item নির্বাচন করলে আলাদা detail page-এ
    navigation করার ব্যবস্থা তৈরি করুন।

11. Master pane-এর width responsive করুন।

12. Empty list এবং অনেকগুলো item দিয়ে পরীক্ষা করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Layout:
  - LayoutBuilder
  - BoxConstraints
  - Row
  - Column
  - Expanded
  - Flexible
  - SizedBox
  - Padding
  - Center

List:
  - ListView
  - ListView.builder
  - ListTile
  - ListView.separated
  - ScrollController

Divider:
  - Divider
  - VerticalDivider

Application:
  - MaterialApp
  - Scaffold
  - AppBar

State:
  - StatefulWidget
  - State
  - setState()

Navigation:
  - Navigator
  - MaterialPageRoute

================================================================================
08. PRACTICE TASKS
================================================================================

1. পাঁচটি item নিয়ে Master List তৈরি করুন।

2. প্রতিটি item-এর জন্য আলাদা Detail View তৈরি করুন।

3. ListTile নির্বাচন করলে Detail View পরিবর্তন করুন।

4. LayoutBuilder দিয়ে 700 pixels breakpoint তৈরি করুন।

5. Wide screen-এ Master ও Detail পাশাপাশি প্রদর্শন করুন।

6. Narrow screen-এ শুধু Master List প্রদর্শন করুন।

7. Selected item-এর background color পরিবর্তন করুন।

8. Master pane-এর width 300 pixels করুন।

9. Detail View-তে title, description এবং image যোগ করুন।

10. Narrow screen-এ selected item-এর জন্য পৃথক detail route তৈরি করুন।

================================================================================
*/
