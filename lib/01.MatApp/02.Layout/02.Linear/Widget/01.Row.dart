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
          title: const Text('Row Widget'),
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                color: Colors.red,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 80,
                height: 80,
                color: Colors.green,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 80,
                height: 80,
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
  Row

Category:
  Multi-child Layout Widget

Purpose:
  Row is used to arrange multiple widgets horizontally,
  from left to right (depending on text direction).

Widget Hierarchy:

MaterialApp
 └── Scaffold
      └── Center
           └── Row
                ├── Container
                ├── Container
                └── Container

Main Properties:

1. children
   - Holds multiple widgets.
   - Uses a List<Widget>.
   - Optional named parameter; defaults to an empty List<Widget>.

2. mainAxisAlignment
   - Controls horizontal positioning of children.
   - Row's main axis is horizontal.

3. crossAxisAlignment
   - Controls vertical positioning of children.
   - Row's cross axis is vertical.

4. mainAxisSize
   - Controls how much horizontal space Row occupies.
   - MainAxisSize.max: expands to the maximum width allowed by its parent constraints.
   - MainAxisSize.min: uses the width required by its children, subject to parent constraints.

5. textDirection
   - Controls the horizontal direction.
   - TextDirection.ltr: left to right.
   - TextDirection.rtl: right to left.

6. verticalDirection
   - Controls the vertical direction used for cross-axis
     positioning.

7. spacing
   - Adds a fixed logical-pixel gap between adjacent children.
   - Available only in Flutter SDK versions that include the spacing parameter; check the project's minimum SDK version.

Important:
  Row does not automatically wrap children to another line.
  If its children need more horizontal space than available,
  a RenderFlex overflow can occur.

================================================================
2. MAIN AXIS AND CROSS AXIS
================================================================

For Row:

Main Axis   = Horizontal
Cross Axis  = Vertical

Example:

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
)

mainAxisAlignment:
  Controls horizontal alignment.

crossAxisAlignment:
  Controls vertical alignment.

================================================================
3. MAINAXISALIGNMENT OPTIONS
================================================================

MainAxisAlignment.start
  Places children at the beginning of the main axis.

MainAxisAlignment.end
  Places children at the end of the main axis.

MainAxisAlignment.center
  Places children in the center.

MainAxisAlignment.spaceBetween
  Places equal space between children.
  No extra space at the beginning or end.

MainAxisAlignment.spaceAround
  Places equal space around each child.
  Beginning and ending spaces are half of the
  spaces between children.

MainAxisAlignment.spaceEvenly
  Places equal space between children and at both ends.

Example:

Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

================================================================
4. CROSSAXISALIGNMENT OPTIONS
================================================================

CrossAxisAlignment.start
  Aligns children at the vertical start edge of the Row.
  With VerticalDirection.down (default), this is the top;
  with VerticalDirection.up, this is the bottom.

CrossAxisAlignment.end
  Aligns children at the vertical end edge of the Row.
  With VerticalDirection.down (default), this is the bottom;
  with VerticalDirection.up, this is the top.

CrossAxisAlignment.center
  Aligns children vertically in the center.

CrossAxisAlignment.stretch
  Stretches children to fill the available cross-axis
  height, subject to their constraints.

CrossAxisAlignment.baseline
  Aligns children using their text baseline.
  Requires textBaseline to be specified.

Example:

Row(
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Icon(Icons.star, size: 40),
    Text('Favorite'),
  ],
)

================================================================
5. ALL ROW PROPERTIES WITH DEFAULT VALUES
================================================================

Row({
  Key? key,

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

2. mainAxisAlignment
   Type: MainAxisAlignment
   Default: MainAxisAlignment.start
   Purpose: Horizontal alignment.

3. mainAxisSize
   Type: MainAxisSize
   Default: MainAxisSize.max
   Purpose: Controls Row's horizontal size within its parent constraints.

4. crossAxisAlignment
   Type: CrossAxisAlignment
   Default: CrossAxisAlignment.center
   Purpose: Vertical alignment.

5. textDirection
   Type: TextDirection?
   Default: null
   Purpose: Controls horizontal direction.
   If null, direction is inherited from Directionality.

6. verticalDirection
   Type: VerticalDirection
   Default: VerticalDirection.down
   Purpose: Controls vertical start/end direction for cross-axis alignment.

7. textBaseline
   Type: TextBaseline?
   Default: null
   Purpose: Defines the baseline for baseline alignment.

8. children
   Type: List<Widget>
   Default: const <Widget>[]
   Purpose: Contains child widgets.

9. spacing
   Type: double
   Default: 0.0
   Purpose: Adds a fixed logical-pixel gap between adjacent children.
   SDK: Confirm that the project's Flutter version supports this parameter.

================================================================
6. EXTRA LEARNING — ADDITIONAL PRACTICE
================================================================

A. ROW WITH ICON AND TEXT

Row(
  children: [
    Icon(Icons.email, color: Colors.teal),
    SizedBox(width: 8),
    Text('Email Address'),
  ],
)

B. ROW WITH EXPANDED

Row(
  children: [
    Expanded(
      child: Container(
        height: 60,
        color: Colors.teal,
        child: Center(child: Text('Left')),
      ),
    ),
    Expanded(
      child: Container(
        height: 60,
        color: Colors.orange,
        child: Center(child: Text('Right')),
      ),
    ),
  ],
)

Expanded divides the available horizontal space
among its children according to flex.

C. ROW WITH FLEXIBLE

Row(
  children: [
    Flexible(
      child: Container(
        height: 60,
        color: Colors.teal,
        child: Text('Flexible Widget'),
      ),
    ),
    Container(
      width: 80,
      height: 60,
      color: Colors.orange,
    ),
  ],
)

Flexible allows a child to use available space
without necessarily forcing it to fill all that space.

D. ROW WITH MAINAXISSIZE.MIN

Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
)

Row takes only the space required by its children,
subject to its parent's constraints.

E. ROW WITH SPACING

Row(
  spacing: 12,
  children: [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
)

Adds 12 logical pixels between adjacent children.

F. ROW OVERFLOW EXAMPLE

Row(
  children: [
    Container(width: 200, height: 50, color: Colors.red),
    Container(width: 200, height: 50, color: Colors.green),
    Container(width: 200, height: 50, color: Colors.blue),
  ],
)

If the available width is less than the total required width,
Row may show a yellow-and-black overflow warning.

Possible solutions:

1. Use Expanded.
2. Use Flexible.
3. Use SingleChildScrollView with scrollDirection:
   Axis.horizontal.
4. Use Wrap if children should move to the next line.

================================================================
7. RELATED WIDGETS
================================================================

1. Column
   Arranges children vertically.

2. Wrap
   Arranges children horizontally or vertically and
   moves them to another line when space runs out.

3. Expanded
   Makes a child fill available space along a Flex axis.

4. Flexible
   Allows a child to occupy available Flex space.

5. Spacer
   Creates flexible empty space between children.

6. SizedBox
   Creates fixed width or height spacing.

7. MainAxisAlignment
   Controls main-axis alignment.

8. CrossAxisAlignment
   Controls cross-axis alignment.

================================================================
8. LEARNING OBJECTIVES
================================================================

After learning Row, you should understand:

1. How to arrange widgets horizontally.
2. Difference between main axis and cross axis.
3. How mainAxisAlignment works.
4. How crossAxisAlignment works.
5. Difference between MainAxisSize.max and min.
6. How to use Expanded and Flexible inside Row.
7. How to control spacing between children.
8. How to identify and solve Row overflow.
9. Difference between Row and Wrap.

================================================================
*/
