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
          title: const Text('Column Widget'),
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 60,
                color: Colors.red,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 100,
                height: 60,
                color: Colors.green,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 100,
                height: 60,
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
  Column

Category:
  Multi-child Layout Widget (Flex Widget)

Purpose:
  Column is used to arrange multiple widgets vertically,
  from top to bottom.

Widget Hierarchy:

MaterialApp
 └── Scaffold
      └── Center
           └── Column
                ├── Container
                ├── Container
                └── Container

Main Properties:

1. children
   - Holds multiple child widgets.
   - Uses List<Widget>.
   - Optional named parameter; defaults to an empty List<Widget>.

2. mainAxisAlignment
   - Controls vertical positioning of children.
   - Column's main axis is vertical.

3. crossAxisAlignment
   - Controls horizontal positioning of children.
   - Column's cross axis is horizontal.

4. mainAxisSize
   - Controls how much vertical space Column occupies.
   - MainAxisSize.max: expands to the maximum height allowed by its parent constraints.
   - MainAxisSize.min: uses the height required by its children, subject to parent constraints.

5. textDirection
   - Controls horizontal direction for cross-axis alignment.
   - TextDirection.ltr: left to right.
   - TextDirection.rtl: right to left.

6. verticalDirection
   - Controls the vertical direction of the Column.
   - VerticalDirection.down: top to bottom.
   - VerticalDirection.up: bottom to top.

7. spacing
   - Adds a fixed logical-pixel gap between adjacent children.
   - Available only in Flutter SDK versions that include the spacing parameter; check the project's minimum SDK version.

Important:
  Column does not automatically scroll or wrap children.
  If children require more vertical space than available,
  a RenderFlex overflow can occur.

================================================================
2. MAIN AXIS AND CROSS AXIS
================================================================

For Column:

Main Axis   = Vertical
Cross Axis  = Horizontal

Example:

Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
)

mainAxisAlignment:
  Controls vertical alignment.

crossAxisAlignment:
  Controls horizontal alignment.

================================================================
3. MAINAXISALIGNMENT OPTIONS
================================================================

MainAxisAlignment.start
  Places children at the beginning of the main axis.
  Normally, at the top.

MainAxisAlignment.end
  Places children at the end of the main axis.
  Normally, at the bottom.

MainAxisAlignment.center
  Places children in the vertical center.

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

Column(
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
  Aligns children at the start of the horizontal axis.
  With TextDirection.ltr, this is normally the left side;
  with TextDirection.rtl, this is normally the right side.

CrossAxisAlignment.end
  Aligns children at the end of the horizontal axis.
  With TextDirection.ltr, this is normally the right side;
  with TextDirection.rtl, this is normally the left side.

CrossAxisAlignment.center
  Aligns children horizontally in the center.

CrossAxisAlignment.stretch
  Stretches children to fill the available cross-axis width,
  subject to their constraints.

CrossAxisAlignment.baseline
  Baseline alignment is for horizontal Flex layouts such as Row.
  It is not supported for Column's vertical main-axis direction.
  Use Row with textBaseline when aligning text baselines.

Example:

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Name'),
    Text('Email'),
    Text('Address'),
  ],
)

================================================================
5. ALL COLUMN PROPERTIES WITH DEFAULT VALUES
================================================================

Column({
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
   Purpose: Controls vertical alignment.

3. mainAxisSize
   Type: MainAxisSize
   Default: MainAxisSize.max
   Purpose: Controls Column's vertical size within its parent constraints.

4. crossAxisAlignment
   Type: CrossAxisAlignment
   Default: CrossAxisAlignment.center
   Purpose: Controls horizontal alignment.

5. textDirection
   Type: TextDirection?
   Default: null
   Purpose: Controls horizontal direction.
   If null, direction is inherited from Directionality.

6. verticalDirection
   Type: VerticalDirection
   Default: VerticalDirection.down
   Purpose: Controls vertical direction.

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

A. COLUMN WITH ICON AND TEXT

Column(
  children: [
    Icon(Icons.person, color: Colors.teal, size: 40),
    SizedBox(height: 8),
    Text('User Profile'),
  ],
)

B. COLUMN WITH EXPANDED

Column(
  children: [
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.teal,
        child: Center(child: Text('Top')),
      ),
    ),
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.orange,
        child: Center(child: Text('Bottom')),
      ),
    ),
  ],
)

Expanded divides the available vertical space
among its children according to flex.

C. COLUMN WITH FLEXIBLE

Column(
  children: [
    Flexible(
      child: Container(
        width: double.infinity,
        height: 100,
        color: Colors.teal,
        child: Text('Flexible Widget'),
      ),
    ),
    Container(
      width: double.infinity,
      height: 80,
      color: Colors.orange,
    ),
  ],
)

Flexible allows a child to use available Flex space
without necessarily forcing it to fill all that space.

D. COLUMN WITH MAINAXISSIZE.MIN

Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
)

Column takes only the space required by its children,
subject to its parent's constraints.

E. COLUMN WITH SPACING

Column(
  spacing: 12,
  children: [
    Text('First'),
    Text('Second'),
    Text('Third'),
  ],
)

Adds 12 logical pixels between adjacent children.

F. COLUMN OVERFLOW EXAMPLE

Column(
  children: [
    Container(height: 300, color: Colors.red),
    Container(height: 300, color: Colors.green),
    Container(height: 300, color: Colors.blue),
  ],
)

If the available height is less than the total required
height, Column may show a yellow-and-black overflow warning.

Possible solutions:

1. Use Expanded.
2. Use Flexible.
3. Use SingleChildScrollView.
4. Use ListView for a scrollable list of children.

G. COLUMN WITH SINGLECHILDSCROLLVIEW

SingleChildScrollView(
  child: Column(
    children: [
      Container(height: 300, color: Colors.red),
      Container(height: 300, color: Colors.green),
      Container(height: 300, color: Colors.blue),
    ],
  ),
)

Allows the Column content to scroll vertically
when it exceeds the available height.

================================================================
7. RELATED WIDGETS
================================================================

1. Row
   Arranges children horizontally.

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

7. SingleChildScrollView
   Makes a single child scrollable.

8. ListView
   Displays a scrollable list of widgets.

9. MainAxisAlignment
   Controls main-axis alignment.

10. CrossAxisAlignment
    Controls cross-axis alignment.

================================================================
8. DIFFERENCE BETWEEN ROW AND COLUMN
================================================================

Row:
  Main Axis  = Horizontal
  Cross Axis = Vertical
  Children   = Left to Right (LTR)

Column:
  Main Axis  = Vertical
  Cross Axis = Horizontal
  Children   = Top to Bottom

================================================================
9. LEARNING OBJECTIVES
================================================================

After learning Column, you should understand:

1. How to arrange widgets vertically.
2. Difference between main axis and cross axis.
3. How mainAxisAlignment works.
4. How crossAxisAlignment works.
5. Difference between MainAxisSize.max and min.
6. How to use Expanded and Flexible inside Column.
7. How to control spacing between children.
8. How to identify and solve Column overflow.
9. How to make Column scrollable.
10. Difference between Row and Column.

================================================================
*/
