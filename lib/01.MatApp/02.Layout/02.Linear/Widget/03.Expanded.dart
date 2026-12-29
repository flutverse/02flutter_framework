// File: 03.Expanded.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.Expanded Practice'),
        backgroundColor: Colors.teal,
  
      ),
      body: Center(
        child: Row(
          children: <Widget>[
            Expanded(child: Container(height: 80, color: Colors.deepPurple)),
            Expanded(child: Container(height: 80, color: Colors.orange)),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================
1. LEARNING WIDGET FOCUSED EXPLANATION
================================================================

Widget:
  Expanded

Category:
  Parent Data Widget (Flex Layout Widget)

Purpose:
  Expanded forces its child to fill the available space
  along the main axis of a Row, Column, or Flex.

  It is commonly used to divide available space between
  multiple widgets.

Widget Hierarchy:

MaterialApp
 └── Scaffold
      └── Row
           ├── Expanded (flex: 1)
           │    └── Container
           └── Expanded (flex: 1)
                └── Container

Important:
  Expanded must be a descendant of Row, Column, or Flex.

  Expanded cannot be used independently outside a Flex widget.

================================================================
2. HOW EXPANDED WORKS
================================================================

Flex first lays out its non-flex children, then divides the
remaining finite main-axis space among flex children
according to their flex values.

Example:

Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(color: Colors.red),
    ),
    Expanded(
      flex: 2,
      child: Container(color: Colors.green),
    ),
  ],
)

Total flex = 1 + 2 = 3

Red Container:
  Gets 1/3 of available width.

Green Container:
  Gets 2/3 of available width.

Visual Representation:

Available Width = 900 pixels

┌──────────────┬────────────────────────────┐
│              │                            │
│   Flex: 1    │         Flex: 2            │
│   300 px     │         600 px             │
│              │                            │
└──────────────┴────────────────────────────┘

Formula:

Child Space = Available Space × (Child Flex / Total Flex)

Example:

Remaining Space = 900
Child Flex       = 2
Total Flex       = 3

Child Space = 900 × (2 / 3)
            = 600 pixels

================================================================
3. MAIN PROPERTIES
================================================================

1. flex
   - Type: int?
   - Controls how much available space the child receives.
   - Default: 1
   - Higher flex value means more available space.

2. child
   - Type: Widget
   - Contains the widget that Expanded should resize.
   - Required property.

================================================================
4. ALL EXPANDED PROPERTIES WITH DEFAULT VALUES
================================================================

Expanded({
  Key? key,

  int flex = 1,

  required Widget child,
})

Property Details:

1. key
   Type: Key?
   Default: null
   Purpose: Identifies the widget.

2. flex
   Type: int
   Default: 1
   Purpose: Determines the proportion of available
            main-axis space allocated to this child.

3. child
   Type: Widget
   Default: Required
   Purpose: Widget that fills the allocated space.

Important:
  Expanded is equivalent to Flexible with
  FlexFit.tight.

  Expanded does not have mainAxisAlignment,
  crossAxisAlignment, width, or height properties.

================================================================
5. EXPANDED INSIDE ROW
================================================================

Row(
  children: [
    Expanded(
      child: Container(
        height: 100,
        color: Colors.red,
      ),
    ),
    Expanded(
      child: Container(
        height: 100,
        color: Colors.green,
      ),
    ),
  ],
)

Result:
  Both children share the available horizontal space equally.

Main Axis:
  Horizontal

Expanded controls:
  Width

================================================================
6. EXPANDED INSIDE COLUMN
================================================================

Column(
  children: [
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.red,
        child: const Center(child: Text('Top')),
      ),
    ),
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.green,
        child: const Center(child: Text('Bottom')),
      ),
    ),
  ],
)

Result:
  Both children share the available vertical space equally.

Main Axis:
  Vertical

Expanded controls:
  Height

================================================================
7. EXTRA LEARNING — ADDITIONAL PRACTICE
================================================================

A. EXPANDED WITH DIFFERENT FLEX VALUES

Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(height: 80, color: Colors.red),
    ),
    Expanded(
      flex: 3,
      child: Container(height: 80, color: Colors.green),
    ),
  ],
)

Total flex = 4

Red:
  1/4 of available width.

Green:
  3/4 of available width.

B. EXPANDED WITH TEXT

Row(
  children: [
    Expanded(
      child: Text('This is a long text that uses available space'),
    ),
    Icon(Icons.arrow_forward),
  ],
)

The Text receives the remaining horizontal space
and can wrap within its allocated width.

C. EXPANDED WITH IMAGE

Row(
  children: [
    Expanded(
      child: Image.network(
        'https://picsum.photos/500/300',
        height: 150,
        fit: BoxFit.cover,
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      child: Image.network(
        'https://picsum.photos/500/301',
        height: 150,
        fit: BoxFit.cover,
      ),
    ),
  ],
)

Both images share the available width equally,
except for the fixed spacing between them.

D. EXPANDED WITH SPACER

Row(
  children: [
    const Text('Home'),
    const Spacer(),
    const Icon(Icons.person),
  ],
)

Spacer is a convenient way to create flexible empty space.

Spacer uses Expanded internally.

E. EXPANDED INSIDE A CARD

Card(
  child: Row(
    children: [
      const Icon(Icons.person, size: 40),
      Expanded(
        child: ListTile(
          title: const Text('User Name'),
          subtitle: const Text('user@example.com'),
        ),
      ),
      const Icon(Icons.arrow_forward_ios),
    ],
  ),
)

Expanded allows ListTile to use the remaining
horizontal space.

================================================================
8. IMPORTANT RULES AND COMMON ERRORS
================================================================

1. EXPANDED MUST BE INSIDE FLEX

Correct:

Row(
  children: [
    Expanded(
      child: Container(color: Colors.teal),
    ),
  ],
)

Incorrect:

Expanded(
  child: Container(color: Colors.teal),
)

Reason:
  Expanded requires a Flex parent such as Row or Column.

2. AVOID UNBOUNDED MAIN-AXIS SPACE

Expanded generally requires a finite amount of
available main-axis space.

Problem example:

SingleChildScrollView(
  child: Column(
    children: [
      Expanded(
        child: Container(color: Colors.teal),
      ),
    ],
  ),
)

Reason:
  A vertical SingleChildScrollView gives its child
  unbounded height. Expanded uses a tight flex fit and
  cannot fill a finite remainder when no finite height exists.

Solutions:
  1. Use a normal, non-flex child when content should
     determine its own height.
  2. Give the Column a finite height (for example, with
     SizedBox or a bounded parent) if a child must expand.
  3. For a shrink-wrapping Column, Flexible with
     FlexFit.loose may be used with mainAxisSize.min
     when the layout allows it. This is not a general
     replacement for Expanded in every unbounded layout.

3. EXPANDED AND FIXED SIZE

Row(
  children: [
    Container(
      width: 100,
      height: 80,
      color: Colors.red,
    ),
    Expanded(
      child: Container(
        height: 80,
        color: Colors.green,
      ),
    ),
  ],
)

The first Container gets fixed width.
Expanded receives the remaining available width.

================================================================
9. DIFFERENCE BETWEEN EXPANDED AND FLEXIBLE
================================================================

Expanded:
  - Forces its child to fill allocated main-axis space.
  - Uses FlexFit.tight.
  - Child must occupy its allocated space.

Flexible:
  - Allows its child to use allocated space.
  - Uses FlexFit.loose by default.
  - Child does not have to fill all allocated space.

Example:

Expanded(
  child: Container(color: Colors.teal),
)

Flexible(
  child: Container(
    width: 100,
    height: 80,
    color: Colors.orange,
  ),
)

================================================================
10. RELATED WIDGETS AND CLASSES
================================================================

1. Row
   Arranges children horizontally.

2. Column
   Arranges children vertically.

3. Flex
   Base layout widget used by Row and Column.

4. Flexible
   Allows a child to occupy available Flex space.

5. Spacer
   Creates flexible empty space.

6. FlexFit
   Controls how a Flexible child fits its allocated space.
   Values: tight, loose.

7. MainAxisSize
   Controls the size of the Flex widget along its main axis.

8. MainAxisAlignment
   Controls the alignment of Flex children.

9. CrossAxisAlignment
   Controls the alignment of Flex children on the cross axis.

================================================================
11. LEARNING OBJECTIVES
================================================================

After learning Expanded, you should understand:

1. What Expanded does.
2. Why Expanded is used inside Row and Column.
3. How flex values divide available space.
4. How to use Expanded inside Row.
5. How to use Expanded inside Column.
6. How to combine fixed-size and flexible widgets.
7. Difference between Expanded and Flexible.
8. Why Expanded cannot work in unbounded main-axis space.
9. How Spacer uses flexible space.

================================================================
*/