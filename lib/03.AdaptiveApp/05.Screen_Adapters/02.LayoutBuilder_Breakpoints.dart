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
      home: LayoutBuilderBreakpointsExample(),
    );
  }
}

class LayoutBuilderBreakpointsExample extends StatelessWidget {
  const LayoutBuilderBreakpointsExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LayoutBuilder Breakpoints')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth;

          if (width < 600) {
            return buildCompactLayout();
          } else if (width < 840) {
            return buildMediumLayout();
          } else {
            return buildExpandedLayout();
          }
        },
      ),
    );
  }

  Widget buildCompactLayout() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.teal.shade100,
          child: const Text(
            'Compact Layout (< 600 px)',
            style: TextStyle(fontSize: 20),
          ),
        ),
        const Expanded(
          child: Center(
            child: Text(
              'Single Column Content',
              style: TextStyle(fontSize: 22),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildMediumLayout() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.teal.shade200,
          child: const Text(
            'Medium Layout (600–839 px)',
            style: TextStyle(fontSize: 20),
          ),
        ),
        const Expanded(
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: Text('First Column', style: TextStyle(fontSize: 20)),
                ),
              ),
              VerticalDivider(width: 1),
              Expanded(
                child: Center(
                  child: Text('Second Column', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildExpandedLayout() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.teal.shade300,
          child: const Text(
            'Expanded Layout (≥ 840 px)',
            style: TextStyle(fontSize: 20),
          ),
        ),
        const Expanded(
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: Text('First Column', style: TextStyle(fontSize: 20)),
                ),
              ),
              VerticalDivider(width: 1),
              Expanded(
                child: Center(
                  child: Text('Second Column', style: TextStyle(fontSize: 20)),
                ),
              ),
              VerticalDivider(width: 1),
              Expanded(
                child: Center(
                  child: Text('Third Column', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে LayoutBuilder ব্যবহার করে responsive breakpoint তৈরি করা হয়েছে।

Compact:
  Width < 600 pixels
  Layout: Single Column

Medium:
  Width >= 600 এবং < 840 pixels
  Layout: Two Columns

Expanded:
  Width >= 840 pixels
  Layout: Three Columns

Layout Structure:

  MaterialApp
    └── Scaffold
         ├── AppBar
         └── LayoutBuilder
              ├── Compact Layout
              │    └── Column
              │         ├── Header
              │         └── Content
              │
              ├── Medium Layout
              │    └── Column
              │         ├── Header
              │         └── Row
              │              ├── First Column
              │              └── Second Column
              │
              └── Expanded Layout
                   └── Column
                        ├── Header
                        └── Row
                             ├── First Column
                             ├── Second Column
                             └── Third Column

Window resize করলে LayoutBuilder নতুন constraints পায় এবং
উপযুক্ত layout rebuild করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. main()

   Application-এর entry point।

2. MyApp

   Root application widget।

3. LayoutBuilderBreakpointsExample

   Responsive layout-এর মূল widget।

4. Scaffold

   Material page structure তৈরি করে।

5. LayoutBuilder

   Parent-এর constraints অনুযায়ী layout তৈরি করে।

6. builder

   LayoutBuilder-এর callback।
   এখানে BuildContext এবং BoxConstraints পাওয়া যায়।

7. constraints.maxWidth

   Parent-এর maximum available width প্রদান করে।

8. width

   Available width সংরক্ষণ করে।

9. Conditional Statements

   Width অনুযায়ী Compact, Medium অথবা Expanded layout নির্বাচন করে।

10. buildCompactLayout()

    Single-column layout তৈরি করে।

11. buildMediumLayout()

    Two-column layout তৈরি করে।

12. buildExpandedLayout()

    Three-column layout তৈরি করে।

13. Column

    Children-কে vertical direction-এ সাজায়।

14. Row

    Children-কে horizontal direction-এ সাজায়।

15. Expanded

    Row অথবা Column-এর অবশিষ্ট available space ব্যবহার করে।

16. Container

    Header-এর width, padding এবং background color নির্ধারণ করে।

17. VerticalDivider

    পাশাপাশি থাকা column-এর মধ্যে vertical divider তৈরি করে।

18. Center

    Child widget-কে center-এ রাখে।

================================================================================
03. LEARNING TOPIC / LAYOUTBUILDER BREAKPOINTS
================================================================================

LayoutBuilder কী?

LayoutBuilder হলো Flutter-এর একটি widget, যা parent থেকে পাওয়া
BoxConstraints ব্যবহার করে child layout তৈরি করতে সাহায্য করে।

এর প্রধান কাজ:
  - Available width এবং height অনুযায়ী layout পরিবর্তন।
  - Responsive breakpoint implement করা।
  - Different screen sizes-এ widget arrangement পরিবর্তন।
  - Parent constraints অনুযায়ী child widget তৈরি করা।

Breakpoint কী?

Breakpoint হলো নির্দিষ্ট width value, যেখানে UI layout পরিবর্তিত হয়।

উদাহরণ:

  Compact:
    Width < 600

  Medium:
    Width >= 600 এবং < 840

  Expanded:
    Width >= 840

Breakpoint-এর ব্যবহার:

Compact:
  - Single column
  - Compact navigation
  - Limited content arrangement

Medium:
  - Two-column layout
  - NavigationRail
  - More content visibility

Expanded:
  - Three-column বা multi-pane layout
  - Permanent navigation
  - Master-detail arrangement

LayoutBuilder বনাম MediaQuery:

LayoutBuilder:
  - Parent-এর constraints প্রদান করে।
  - Local available space অনুযায়ী layout তৈরি করে।
  - Nested responsive layout-এর জন্য উপযোগী।

MediaQuery:
  - Current view-এর media information প্রদান করে।
  - Screen size, padding, orientation এবং text scaling সম্পর্কে তথ্য দেয়।
  - View-level responsive decision-এর জন্য উপযোগী।

উদাহরণ:

  MediaQuery.sizeOf(context).width

  বর্তমান view-এর logical width প্রদান করে।

  constraints.maxWidth

  LayoutBuilder-এর parent থেকে পাওয়া maximum width প্রদান করে।

গুরুত্বপূর্ণ পার্থক্য:

LayoutBuilder-এর width সবসময় পুরো screen width হবে না।

উদাহরণ:

  Screen width = 1200 px
  Parent Container width = 500 px

  LayoutBuilder constraints.maxWidth = 500 px

এখানে LayoutBuilder Compact layout নির্বাচন করবে।

Nested LayoutBuilder:

একটি LayoutBuilder-এর ভিতরে আরেকটি LayoutBuilder ব্যবহার করা যায়।

Inner LayoutBuilder তার নিজস্ব parent-এর constraints পায়।
তাই outer এবং inner layout-এর width আলাদা হতে পারে।

Responsive Design Decision:

Device type দেখে breakpoint নির্বাচন না করে available space
দেখে layout নির্বাচন করা উচিত।

একই tablet portrait অবস্থায় Compact এবং landscape অবস্থায়
Medium বা Expanded layout ব্যবহার করতে পারে।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. LayoutBuilder

Parent constraints অনুযায়ী child widget তৈরি করে।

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

C. BuildContext

Widget tree-এর বর্তমান অবস্থান নির্দেশ করে।

গুরুত্বপূর্ণ properties:
  - widget
  - mounted

গুরুত্বপূর্ণ methods:
  - findAncestorWidgetOfExactType()
  - findAncestorStateOfType()
  - dependOnInheritedWidgetOfExactType()

================================================================================
05. RELATED API REFERENCE
================================================================================

A. MediaQuery

Current view-এর media information প্রদান করে।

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

B. Row

Children-কে horizontal direction-এ সাজায়।

গুরুত্বপূর্ণ properties:
  - children
  - mainAxisAlignment
  - mainAxisSize
  - crossAxisAlignment
  - spacing

C. Column

Children-কে vertical direction-এ সাজায়।

গুরুত্বপূর্ণ properties:
  - children
  - mainAxisAlignment
  - mainAxisSize
  - crossAxisAlignment
  - spacing

D. Expanded

Flex layout-এর অবশিষ্ট space ব্যবহার করে।

গুরুত্বপূর্ণ properties:
  - flex
  - child

E. Flexible

Flex layout-এর মধ্যে child-এর space flexibility নির্ধারণ করে।

গুরুত্বপূর্ণ properties:
  - flex
  - fit
  - child

F. Container

Padding, alignment, decoration এবং dimensions নির্ধারণ করে।

গুরুত্বপূর্ণ properties:
  - width
  - height
  - padding
  - margin
  - color
  - decoration
  - alignment
  - constraints
  - child

G. OrientationBuilder

Orientation অনুযায়ী layout পরিবর্তন করতে সাহায্য করে।

গুরুত্বপূর্ণ property:
  - builder

H. VerticalDivider

Vertical divider তৈরি করে।

গুরুত্বপূর্ণ properties:
  - width
  - thickness
  - indent
  - endIndent
  - color

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Compact breakpoint 600 থেকে 500 করুন।

2. Medium breakpoint 840 থেকে 900 করুন।

3. Compact layout-এ BottomNavigationBar যোগ করুন।

4. Medium layout-এ NavigationRail যোগ করুন।

5. Expanded layout-এ permanent navigation যোগ করুন।

6. Nested LayoutBuilder ব্যবহার করে পরীক্ষা করুন।

7. MediaQuery.sizeOf(context).width এবং constraints.maxWidth
   তুলনা করুন।

8. Parent Container-এর width পরিবর্তন করে layout পরীক্ষা করুন।

9. Row-এর পরিবর্তে Wrap ব্যবহার করে পরীক্ষা করুন।

10. Expanded-এর পরিবর্তে Flexible ব্যবহার করে পরীক্ষা করুন।

11. Tablet portrait এবং landscape orientation-এ পরীক্ষা করুন।

12. Desktop window ছোট ও বড় করে responsive behavior পর্যবেক্ষণ করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Responsive:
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
  - Container
  - SizedBox
  - Padding
  - Center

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

1. LayoutBuilder ব্যবহার করে available width প্রদর্শন করুন।

2. 600 pixels breakpoint দিয়ে Compact layout তৈরি করুন।

3. 840 pixels breakpoint দিয়ে Expanded layout তৈরি করুন।

4. Compact layout-এ single-column content তৈরি করুন।

5. Medium layout-এ two-column content তৈরি করুন।

6. Expanded layout-এ three-column content তৈরি করুন।

7. Parent Container-এর width পরিবর্তন করে responsive behavior পরীক্ষা করুন।

8. Nested LayoutBuilder তৈরি করুন।

9. LayoutBuilder এবং MediaQuery-এর পার্থক্য লিখুন।

10. একটি responsive dashboard তৈরি করুন।

================================================================================
*/
