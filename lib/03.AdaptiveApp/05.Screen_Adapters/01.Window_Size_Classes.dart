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
      home: WindowSizeClassesExample(),
    );
  }
}

class WindowSizeClassesExample extends StatelessWidget {
  const WindowSizeClassesExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Window Size Classes')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double windowWidth = constraints.maxWidth;

          final String sizeClass;
          final int columns;

          if (windowWidth < 600) {
            sizeClass = 'Compact';
            columns = 1;
          } else if (windowWidth < 840) {
            sizeClass = 'Medium';
            columns = 2;
          } else {
            sizeClass = 'Expanded';
            columns = 3;
          }

          final List<String> items = [
            'Home',
            'Study',
            'Career',
            'Resources',
            'Tools',
            'Settings',
          ];

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Window Size Class: $sizeClass',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Available Width: ${windowWidth.toStringAsFixed(0)} px',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      for (final item in items)
                        Card(
                          child: Center(
                            child: Text(
                              item,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে window width অনুযায়ী তিনটি Window Size Class নির্ধারণ করা হয়েছে।

Compact:
  Width < 600
  Grid columns: 1

Medium:
  Width >= 600 এবং < 840
  Grid columns: 2

Expanded:
  Width >= 840
  Grid columns: 3

Layout Structure:

  MaterialApp
    └── Scaffold
         ├── AppBar
         └── LayoutBuilder
              └── Padding
                   └── Column
                        ├── Window Size Class
                        ├── Available Width
                        └── GridView

Screen resize করলে layout automatically পরিবর্তিত হবে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. main()

   Application-এর entry point।

2. MyApp

   Root application widget।

3. MaterialApp

   Material application environment তৈরি করে।

4. Scaffold

   Application page-এর basic structure তৈরি করে।

5. LayoutBuilder

   Parent-এর available constraints অনুযায়ী layout তৈরি করে।

6. constraints.maxWidth

   LayoutBuilder-এর parent থেকে পাওয়া maximum available width প্রদান করে।

7. windowWidth

   Available width সংরক্ষণ করে।

8. sizeClass

   Width অনুযায়ী Compact, Medium অথবা Expanded নির্ধারণ করে।

9. columns

   GridView-এর column সংখ্যা নির্ধারণ করে।

10. Conditional Statements

    if এবং else if ব্যবহার করে width breakpoint পরীক্ষা করে।

11. Padding

    Content-এর চারপাশে spacing তৈরি করে।

12. Column

    Child widgets-কে vertical direction-এ সাজায়।

13. Expanded

    Column-এর অবশিষ্ট available space ব্যবহার করে।

14. GridView.count

    নির্দিষ্ট column সংখ্যায় grid তৈরি করে।

15. crossAxisCount

    Grid-এর column সংখ্যা নির্ধারণ করে।

16. Card

    প্রতিটি item-এর Material card তৈরি করে।

17. Center

    Card-এর content center-এ রাখে।

================================================================================
03. LEARNING TOPIC / WINDOW SIZE CLASSES EXPLANATION
================================================================================

Window Size Classes কী?

Window Size Classes হলো responsive design-এর একটি concept,
যেখানে application-এর available window width অনুযায়ী layout
এবং navigation pattern নির্ধারণ করা হয়।

এটি Flutter-এর কোনো Widget, Enum বা built-in class নয়।

এর উদ্দেশ্য:
  - বিভিন্ন screen width-এ উপযুক্ত layout তৈরি করা।
  - Available space অনুযায়ী navigation পরিবর্তন করা।
  - Content-এর column সংখ্যা পরিবর্তন করা।
  - Small এবং large window-এ ব্যবহারযোগ্য UI নিশ্চিত করা।

তিনটি Width Classes:

A. Compact

   Width: 600 pixels-এর কম।

   সাধারণ ব্যবহার:
   - Mobile layout
   - Single-column content
   - Bottom navigation
   - Compact navigation

B. Medium

   Width: 600 থেকে 839 pixels।

   সাধারণ ব্যবহার:
   - Tablet layout
   - Two-column content
   - NavigationRail
   - More content visibility

C. Expanded

   Width: 840 pixels বা বেশি।

   সাধারণ ব্যবহার:
   - Large tablet
   - Desktop window
   - Multi-column content
   - Permanent navigation
   - Master-detail layout

Breakpoint Table:

  Compact:
    0 – 599 px

  Medium:
    600 – 839 px

  Expanded:
    840 px এবং তার বেশি

Window Width বনাম Device Type:

Window Size Class নির্ধারণের সময় device name নয়,
available window width গুরুত্বপূর্ণ।

উদাহরণ:

  Mobile:
    সাধারণত Compact

  Tablet:
    Compact অথবা Medium অথবা Expanded

  Desktop:
    Window ছোট করলে Compact বা Medium-ও হতে পারে।

অর্থাৎ Tablet হলেই Medium এবং Desktop হলেই Expanded হবে,
এমন কোনো নিয়ম নেই।

Responsive Design Decision:

  Compact:
    Single-column layout

  Medium:
    Two-column layout

  Expanded:
    Three-column অথবা multi-pane layout

গুরুত্বপূর্ণ বিষয়:

এই উদাহরণের breakpoint 600 এবং 840 হলো একটি প্রচলিত
responsive design convention।

Android Window Size Classes-এর official specification-এ
width এবং height-এর পাশাপাশি window configuration-এর
অন্যান্য বিষয়ও বিবেচিত হতে পারে।

================================================================================
04. MAIN API REFERENCE
================================================================================

Window Size Classes-এর জন্য Flutter-এ আলাদা built-in
WindowSizeClass widget নেই।

এই concept বাস্তবায়নে সাধারণত নিচের APIs ব্যবহার করা হয়।

A. LayoutBuilder

Parent constraints অনুযায়ী responsive layout তৈরি করে।

Constructor:

LayoutBuilder({
  Key? key,
  required Widget Function(
    BuildContext context,
    BoxConstraints constraints,
  ) builder,
})

গুরুত্বপূর্ণ property:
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

C. MediaQuery

Application-এর current media environment সম্পর্কে তথ্য দেয়।

গুরুত্বপূর্ণ properties:
  - size
  - padding
  - viewInsets
  - devicePixelRatio
  - orientation
  - textScaler
  - platformBrightness

গুরুত্বপূর্ণ methods:
  - MediaQuery.of()
  - MediaQuery.sizeOf()
  - MediaQuery.paddingOf()
  - MediaQuery.viewInsetsOf()
  - MediaQuery.orientationOf()

D. GridView.count

নির্দিষ্ট column সংখ্যায় grid তৈরি করে।

গুরুত্বপূর্ণ properties:
  - crossAxisCount
  - children
  - mainAxisSpacing
  - crossAxisSpacing
  - childAspectRatio
  - padding
  - scrollDirection
  - physics
  - shrinkWrap

================================================================================
05. RELATED API REFERENCE
================================================================================

A. Breakpoint

Responsive layout পরিবর্তনের জন্য নির্ধারিত width value।

এই উদাহরণে:
  - 600 pixels
  - 840 pixels

B. BuildContext

Widget tree-এর বর্তমান অবস্থান নির্দেশ করে।

গুরুত্বপূর্ণ methods:
  - findAncestorWidgetOfExactType()
  - findAncestorStateOfType()
  - dependOnInheritedWidgetOfExactType()

C. Padding

Child-এর চারপাশে spacing তৈরি করে।

গুরুত্বপূর্ণ properties:
  - padding
  - child

D. Column

Children-কে vertical direction-এ সাজায়।

গুরুত্বপূর্ণ properties:
  - children
  - mainAxisAlignment
  - mainAxisSize
  - crossAxisAlignment
  - spacing

E. Expanded

Row, Column অথবা Flex-এর available remaining space ব্যবহার করে।

গুরুত্বপূর্ণ properties:
  - flex
  - child

F. GridView

Scrollable grid layout তৈরি করে।

গুরুত্বপূর্ণ properties:
  - gridDelegate
  - children
  - itemBuilder
  - itemCount
  - padding
  - controller
  - physics
  - shrinkWrap

G. Card

Material card surface তৈরি করে।

গুরুত্বপূর্ণ properties:
  - color
  - elevation
  - shape
  - margin
  - child
  - clipBehavior

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Compact breakpoint 600 থেকে 500 করুন।

2. Medium breakpoint 840 থেকে 900 করুন।

3. Compact layout-এ single-column GridView তৈরি করুন।

4. Medium layout-এ দুইটি column তৈরি করুন।

5. Expanded layout-এ চারটি column তৈরি করুন।

6. Expanded layout-এ NavigationRail যোগ করুন।

7. Compact layout-এ BottomNavigationBar যোগ করুন।

8. MediaQuery.sizeOf(context) এবং LayoutBuilder-এর
   constraints.maxWidth তুলনা করুন।

9. Desktop window ছোট এবং বড় করে পরীক্ষা করুন।

10. Tablet landscape ও portrait mode-এ পরীক্ষা করুন।

11. Long text এবং বড় content দিয়ে overflow পরীক্ষা করুন।

12. Available width অনুযায়ী master-detail layout তৈরি করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Responsive Layout:
  - LayoutBuilder
  - BoxConstraints
  - MediaQuery
  - OrientationBuilder

Layout:
  - Row
  - Column
  - Expanded
  - Flexible
  - Wrap
  - Padding
  - SizedBox
  - Center

Grid:
  - GridView
  - SliverGrid
  - SliverGridDelegateWithFixedCrossAxisCount
  - SliverGridDelegateWithMaxCrossAxisExtent

Navigation:
  - NavigationBar
  - NavigationRail
  - NavigationDrawer

Application:
  - MaterialApp
  - Scaffold

================================================================================
08. PRACTICE TASKS
================================================================================

1. Compact, Medium এবং Expanded width class শনাক্ত করুন।

2. 600 pixels breakpoint ব্যবহার করে Compact layout তৈরি করুন।

3. 840 pixels breakpoint ব্যবহার করে Expanded layout তৈরি করুন।

4. Compact layout-এ একটি column প্রদর্শন করুন।

5. Medium layout-এ দুটি column প্রদর্শন করুন।

6. Expanded layout-এ তিনটি column প্রদর্শন করুন।

7. প্রতিটি layout-এ আলাদা navigation pattern ব্যবহার করুন।

8. LayoutBuilder দিয়ে available width প্রদর্শন করুন।

9. Desktop window resize করে layout পরিবর্তন পর্যবেক্ষণ করুন।

10. একই tablet-এ window size পরিবর্তন করে বিভিন্ন layout পরীক্ষা করুন।

================================================================================
*/
