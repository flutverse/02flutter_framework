import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flex Widget'),
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 70,
                height: 70,
                color: Colors.red,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 70,
                height: 70,
                color: Colors.green,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 70,
                height: 70,
                color: Colors.blue,
                child: const Center(child: Text('Three')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================
1. LEARNING WIDGET FOCUSED EXPLANATION
================================================================

Widget:
  Flex

Category:
  Multi-child Layout Widget

Purpose:
  Flex arranges multiple child widgets along a single axis.

  It can arrange children horizontally or vertically
  depending on the direction property.

  Flex is the base widget used by Row and Column.

Widget Hierarchy:

MaterialApp
 └── Scaffold
      └── Center
           └── Flex
                ├── Container
                ├── Container
                └── Container

Important:

  Row and Column are specialized Flex widgets.

  Row:
    Flex(direction: Axis.horizontal)

  Column:
    Flex(direction: Axis.vertical)

================================================================
2. DIRECTION — HORIZONTAL AND VERTICAL
================================================================

The direction property controls the layout axis.

A. HORIZONTAL DIRECTION

Flex(
  direction: Axis.horizontal,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

Result:
  Children are arranged horizontally.

Equivalent to:
  Row(
    children: [
      Icon(Icons.home),
      Icon(Icons.search),
      Icon(Icons.person),
    ],
  )

B. VERTICAL DIRECTION

Flex(
  direction: Axis.vertical,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

Result:
  Children are arranged vertically.

Equivalent to:
  Column(
    children: [
      Icon(Icons.home),
      Icon(Icons.search),
      Icon(Icons.person),
    ],
  )

================================================================
3. MAIN AXIS AND CROSS AXIS
================================================================

Flex uses two axes.

For Axis.horizontal:

  Main Axis   = Horizontal
  Cross Axis  = Vertical

For Axis.vertical:

  Main Axis   = Vertical
  Cross Axis  = Horizontal

Main Axis:
  The direction in which children are arranged.

Cross Axis:
  The direction perpendicular to the main axis.

================================================================
4. MAIN PROPERTIES
================================================================

1. direction
   - Controls horizontal or vertical arrangement.
   - Axis.horizontal: follows textDirection (LTR or RTL).
   - Axis.vertical: follows verticalDirection.

2. children
   - Holds multiple child widgets.
   - Uses List<Widget>.

3. mainAxisAlignment
   - Controls alignment along the main axis.

4. mainAxisSize
   - Controls how much space Flex occupies along its main axis.

5. crossAxisAlignment
   - Controls alignment along the cross axis.

6. textDirection
   - Controls horizontal text direction.

7. verticalDirection
   - Controls vertical direction.

8. textBaseline
   - Defines the text baseline for baseline alignment.

9. spacing
   - Adds a fixed logical-pixel gap between adjacent children.
   - Available only in Flutter SDK versions that include this parameter;
     check the project's minimum SDK version.

================================================================
5. ALL FLEX PROPERTIES WITH DEFAULT VALUES
================================================================

Flex({
  Key? key,

  required Axis direction,

  MainAxisAlignment mainAxisAlignment =
      MainAxisAlignment.start,

  MainAxisSize mainAxisSize =
      MainAxisSize.max,

  CrossAxisAlignment crossAxisAlignment =
      CrossAxisAlignment.center,

  TextDirection? textDirection,

  VerticalDirection verticalDirection =
      VerticalDirection.down,

  TextBaseline? textBaseline,

  List<Widget> children = const <Widget>[],

  double spacing = 0.0,
})

Property Details:

1. key
   Type: Key?
   Default: null
   Purpose: Identifies the widget.

2. direction
   Type: Axis
   Default: Required
   Purpose: Controls the main-axis direction.

3. mainAxisAlignment
   Type: MainAxisAlignment
   Default: MainAxisAlignment.start
   Purpose: Controls main-axis alignment.

4. mainAxisSize
   Type: MainAxisSize
   Default: MainAxisSize.max
   Purpose: Controls the main-axis size.

5. crossAxisAlignment
   Type: CrossAxisAlignment
   Default: CrossAxisAlignment.center
   Purpose: Controls cross-axis alignment.

6. textDirection
   Type: TextDirection?
   Default: null
   Purpose: Controls horizontal direction.
   If null, direction is inherited from Directionality.

7. verticalDirection
   Type: VerticalDirection
   Default: VerticalDirection.down
   Purpose: Controls vertical direction.

8. textBaseline
   Type: TextBaseline?
   Default: null
   Purpose: Defines the text baseline for baseline alignment.

9. children
   Type: List<Widget>
   Default: const <Widget>[]
   Purpose: Contains child widgets.

10. spacing
    Type: double
    Default: 0.0
    Purpose: Adds a fixed logical-pixel gap between adjacent children.
    SDK: Confirm that the project's Flutter version supports this parameter.

================================================================
6. EXTRA LEARNING — ADDITIONAL PRACTICE
================================================================

A. FLEX WITH AXIS.HORIZONTAL

Flex(
  direction: Axis.horizontal,
  children: [
    Container(width: 80, height: 80, color: Colors.red),
    Container(width: 80, height: 80, color: Colors.green),
    Container(width: 80, height: 80, color: Colors.blue),
  ],
)

Arranges children horizontally.

B. FLEX WITH AXIS.VERTICAL

Flex(
  direction: Axis.vertical,
  children: [
    Container(width: 100, height: 60, color: Colors.red),
    Container(width: 100, height: 60, color: Colors.green),
    Container(width: 100, height: 60, color: Colors.blue),
  ],
)

Arranges children vertically.

C. FLEX WITH MAINAXISALIGNMENT

Flex(
  direction: Axis.horizontal,
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

Distributes free main-axis space between and around children,
when the parent provides extra main-axis space.

D. FLEX WITH CROSSAXISALIGNMENT

Flex(
  direction: Axis.horizontal,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Container(width: 60, height: 60, color: Colors.red),
    Container(width: 60, height: 100, color: Colors.green),
    Container(width: 60, height: 80, color: Colors.blue),
  ],
)

Aligns children along the cross axis.

E. FLEX WITH EXPANDED

Flex(
  direction: Axis.horizontal,
  children: [
    Expanded(
      flex: 1,
      child: Container(height: 80, color: Colors.red),
    ),
    Expanded(
      flex: 2,
      child: Container(height: 80, color: Colors.green),
    ),
  ],
)

Expanded divides available main-axis space
according to flex values.

F. FLEX WITH SPACING

Flex(
  direction: Axis.horizontal,
  spacing: 12,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

Adds 12 logical pixels between adjacent children.

G. FLEX WITH MAINAXISSIZE.MIN

Flex(
  direction: Axis.horizontal,
  mainAxisSize: MainAxisSize.min,
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
)

Flex attempts to use the space required by its children,
subject to the constraints imposed by its parent.

================================================================
7. DIFFERENCE BETWEEN ROW, COLUMN AND FLEX
================================================================

Row:
  - Arranges children horizontally.
  - Direction is fixed to Axis.horizontal.

Column:
  - Arranges children vertically.
  - Direction is fixed to Axis.vertical.

Flex:
  - Arranges children along a selected axis.
  - Direction is controlled by Axis.horizontal
    or Axis.vertical.

Important:
  Row and Column provide convenient APIs for common layouts.

  Flex is useful when the direction needs to be selected
  dynamically.

================================================================
8. IMPORTANT RULES AND COMMON ERRORS
================================================================

1. DIRECTION IS REQUIRED

Correct:

Flex(
  direction: Axis.horizontal,
  children: [
    Text('Hello'),
  ],
)

Incorrect:

Flex(
  children: [
    Text('Hello'),
  ],
)

Reason:
  Flex requires the direction property.

2. FLEX NEEDS AVAILABLE SPACE FOR EXPANDED

Expanded inside Flex needs finite available
main-axis space.

3. OVERFLOW

Flex does not automatically scroll or wrap children.
If non-flex children exceed the available main-axis space,
a RenderFlex overflow can occur.

Possible approaches depend on the cause:

  - Use Expanded or Flexible when children can share a finite,
    bounded main-axis space and can adapt to the allocated size.
  - Use SingleChildScrollView when content should remain at
    its natural size and be scrollable.
  - Use Wrap when children should move to another run.
  - Reduce fixed child sizes or spacing when appropriate.

Expanded/Flexible do not fix every overflow; flex children also
require finite main-axis space.

================================================================
9. RELATED WIDGETS AND CLASSES
================================================================

1. Row
   Horizontal Flex layout.

2. Column
   Vertical Flex layout.

3. Expanded
   Forces child to fill allocated main-axis space.

4. Flexible
   Allows child to use allocated main-axis space.

5. Spacer
   Creates flexible empty space.

6. MainAxisAlignment
   Controls main-axis alignment.

7. CrossAxisAlignment
   Controls cross-axis alignment.

8. MainAxisSize
   Controls main-axis size.

9. FlexFit
   Controls flexible child fitting.

10. Axis
    Defines horizontal or vertical direction.

================================================================
10. LEARNING OBJECTIVES
================================================================

After learning Flex, you should understand:

1. What the Flex widget does.
2. Difference between Row, Column and Flex.
3. How Axis.horizontal works.
4. How Axis.vertical works.
5. Difference between main axis and cross axis.
6. How to control alignment.
7. How to use Expanded inside Flex.
8. How to control spacing.
9. How Flex handles available space.
10. How to identify and solve Flex overflow.

================================================================
*/
