import 'dart:math' as math;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FlowPracticeApp());

class FlowPracticeApp extends StatelessWidget {
  const FlowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Flow Widget Practice')),
        body: Center(
          child: SizedBox(
            width: 300,
            height: 200,
            child: Flow(
              delegate: SimpleFlowDelegate(),
              clipBehavior: Clip.hardEdge,
              children: const [
                Icon(Icons.circle, size: 40, color: Colors.teal),
                Icon(Icons.square, size: 40, color: Colors.teal),
                Icon(Icons.star, size: 40, color: Colors.teal),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SimpleFlowDelegate extends FlowDelegate {
  const SimpleFlowDelegate();

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    return constraints.loosen();
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    for (var index = 0; index < context.childCount; index++) {
      context.paintChild(
        index,
        transform: Matrix4.translationValues(
          index * 70.0,
          index * 40.0,
          0,
        ),
      );
    }
  }

  @override
  bool shouldRelayout(covariant SimpleFlowDelegate oldDelegate) => false;

  @override
  bool shouldRepaint(covariant SimpleFlowDelegate oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. Center-এর মধ্যে SizedBox Flow-এর জন্য bounded 300 × 200 area তৈরি করে।
3. Flow-এর delegate property-তে SimpleFlowDelegate দেওয়া হয়েছে।
4. FlowDelegate.paintChildren() childCount অনুযায়ী প্রতিটি child paint করে।
5. paintChild(index, transform: ...) child-কে Matrix4 translation দিয়ে position করে।
6. clipBehavior: Clip.hardEdge Flow bounds-এর বাইরে child paint হলে clip করে।
7. shouldRepaint() false দেয়, কারণ এই delegate-এর paint configuration পরিবর্তন হয় না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FLOW
================================================================================

📌 Flow-এর কাজ:
   - FlowDelegate-এর মাধ্যমে multi-child widget-কে custom layout ও paint position দেয়।
   - Child-দের layout এবং paint আলাদা ধাপে নিয়ন্ত্রণ করা যায়।
   - Paint phase-এ transformation matrix দিয়ে child সরানো যায়; শুধু transform
     বদলালে child-দের নতুন করে layout করা প্রয়োজন হয় না।

📌 Widget type:
   - Flow একটি MultiChildRenderObjectWidget।
   - delegate required।
   - children হলো child widgets-এর list।

📌 Layout ও Paint:
   1. getSize() Flow container-এর size নির্ধারণ করে।
   2. getConstraintsForChild() প্রতিটি child-এর layout constraints নির্ধারণ করে।
   3. paintChildren() paint phase-এ child position/transform করে।
   4. shouldRelayout() delegate বদলালে layout পুনরায় প্রয়োজন কি না জানায়।
   5. shouldRepaint() delegate বদলালে repaint প্রয়োজন কি না জানায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Flow-এর delegate required।
   2. clipBehavior default Clip.hardEdge।
   3. Flow-এর size bounded constraints-এর উপর নির্ভর করে।
   4. Flow নিজে automatic row/column wrapping করে না।
   5. Flow constructor children-কে RepaintBoundary দিয়ে wrap করে; Flow.unwrapped
      এই wrapper দেয় না।
   6. AnimationController বা অন্য Listenable-কে FlowDelegate-এর repaint parameter
      দিলে animation frame-এ widget rebuild ছাড়াই repaint trigger করা যায়।
   7. Complex custom layout-এর জন্য Flow ব্যবহার করো; সাধারণ layout-এর জন্য Row,
      Column, Wrap বা CustomMultiChildLayout সহজ হতে পারে।

📌 শেখার লক্ষ্য:
   - FlowDelegate তৈরি করা।
   - Child layout constraints নিয়ন্ত্রণ করা।
   - paintChild() দিয়ে child transform করা।
   - shouldRelayout ও shouldRepaint-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLOW
================================================================================

Flow({
  Key? key,
  required FlowDelegate delegate,
  List<Widget> children = const <Widget>[],
  Clip clipBehavior = Clip.hardEdge,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. delegate
   - Type: FlowDelegate
   - Required: Yes
   - Flow-এর size, child constraints ও paint positioning নিয়ন্ত্রণ করে।

3. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Flow-এর child widgets-এর list।

4. clipBehavior
   - Type: Clip
   - Default: Clip.hardEdge
   - Flow bounds-এর বাইরে child paint হলে clipping behavior নির্ধারণ করে।

📌 Named Constructor:

Flow.unwrapped({
  Key? key,
  required FlowDelegate delegate,
  List<Widget> children = const <Widget>[],
  Clip clipBehavior = Clip.hardEdge,
})

   - Default Flow constructor-এর মতো layout তৈরি করে।
   - Child-গুলোকে আলাদা RepaintBoundary দিয়ে wrap করে না।
   - Child trivial to paint বা নিজস্ব RepaintBoundary থাকলে উপযোগী হতে পারে।

================================================================================
🇧🇩 4.1 FLOWDELEGATE – CONSTRUCTOR AND METHODS
================================================================================

const FlowDelegate({Listenable? repaint})

📌 Constructor Parameter:

1. repaint
   - Type: Listenable?
   - Default: null
   - Listenable notify করলে Flow repaint হয়; সাধারণত animation-এর জন্য ব্যবহৃত হয়।
   - Repaint-এর জন্য widget rebuild বাধ্যতামূলক করে না।

📌 Methods:

1. getSize(BoxConstraints constraints) → Size
   - Flow container-এর size নির্ধারণ করে।
   - Default implementation constraints.biggest ফেরত দেয়।

2. getConstraintsForChild(int i, BoxConstraints constraints) → BoxConstraints
   - Child-এর layout constraints নির্ধারণ করে।
   - Default implementation incoming constraints ফেরত দেয়।

3. paintChildren(FlowPaintingContext context) → void
   - প্রতিটি child কীভাবে paint হবে তা নির্ধারণ করে।
   - Custom delegate-এ override করতে হয়।

4. shouldRelayout(covariant FlowDelegate oldDelegate) → bool
   - নতুন delegate layout configuration বদলেছে কি না জানায়।
   - Default implementation false।

5. shouldRepaint(covariant FlowDelegate oldDelegate) → bool
   - নতুন delegate-এর paint output বদলেছে কি না জানায়।
   - Abstract method; custom delegate-এ অবশ্যই override করতে হয়।

================================================================================
🇧🇩 4.2 FLOWPAINTINGCONTEXT – PROPERTIES AND METHODS
================================================================================

📌 Properties:

1. size → Size
   - Flow container-এর size।

2. childCount → int
   - Flow-এর children সংখ্যা।

📌 Methods:

1. getChildSize(int i) → Size?
   - নির্দিষ্ট child-এর layout size ফেরত দেয়।

2. paintChild(
     int i, {
       Matrix4? transform,
       double opacity = 1.0,
     }
   ) → void
   - Child-কে optional transform ও opacity দিয়ে paint করে।
   - transform null হলে child নিজস্ব অবস্থানে paint হয় (identity transform)।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FlowDelegate
   - Flow-এর layout ও painting behavior নির্ধারণ করে।

2. FlowPaintingContext
   - FlowDelegate-এর paintChildren callback-এ child ও size information দেয়।

3. Matrix4
   - Translation, rotation ও scale transformation তৈরি করে।

4. AnimationController
   - Animation-driven Flow repaint trigger করতে পারে।

5. Listenable
   - repaint callback-এর notification source।

6. CustomMultiChildLayout
   - CustomMultiChildLayoutDelegate দিয়ে child layout ও position নির্ধারণ করে।

7. Wrap
   - Automatic run/wrapping layout তৈরি করে।

8. Stack
   - Overlapping child layout তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Horizontal Flow

class HorizontalFlowDelegate extends FlowDelegate {
  const HorizontalFlowDelegate();

  @override
  void paintChildren(FlowPaintingContext context) {
    for (var i = 0; i < context.childCount; i++) {
      context.paintChild(
        i,
        transform: Matrix4.translationValues(i * 50.0, 0, 0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant HorizontalFlowDelegate oldDelegate) => false;
}

📌 B. Vertical Flow

class VerticalFlowDelegate extends FlowDelegate {
  const VerticalFlowDelegate();

  @override
  void paintChildren(FlowPaintingContext context) {
    for (var i = 0; i < context.childCount; i++) {
      context.paintChild(
        i,
        transform: Matrix4.translationValues(0, i * 50.0, 0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant VerticalFlowDelegate oldDelegate) => false;
}

📌 C. Circular Flow

class CircularFlowDelegate extends FlowDelegate {
  const CircularFlowDelegate();

  @override
  void paintChildren(FlowPaintingContext context) {
    final center = context.size.center(Offset.zero);
    const radius = 70.0;

    for (var i = 0; i < context.childCount; i++) {
      final angle = (i * 2 * 3.141592653589793) / context.childCount;
      final childSize = context.getChildSize(i) ?? Size.zero;
      final offset = Offset(
        center.dx + radius * math.cos(angle) - childSize.width / 2,
        center.dy + radius * math.sin(angle) - childSize.height / 2,
      );

      context.paintChild(
        i,
        transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CircularFlowDelegate oldDelegate) => false;
}

📌 Note:
   - CircularFlowDelegate ব্যবহার করতে file-এর import section-এ
     dart:math as math import যোগ করতে হবে।

📌 D. Animation-driven repaint

class AnimatedFlowDelegate extends FlowDelegate {
  AnimatedFlowDelegate(Listenable repaint) : super(repaint: repaint);

  @override
  void paintChildren(FlowPaintingContext context) {
    // Read the current animation value and paint children accordingly.
  }

  @override
  bool shouldRepaint(covariant AnimatedFlowDelegate oldDelegate) => false;
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Flow
- FlowDelegate
- FlowPaintingContext
- RenderFlow
- Matrix4
- Listenable
- AnimationController
- CustomMultiChildLayout
- CustomMultiChildLayoutDelegate
- Wrap
- Stack

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Flow with three children.
2. Arrange children horizontally using Matrix4.translationValues().
3. Arrange children vertically.
4. Create a circular Flow layout.
5. Override getSize() and return a custom size.
6. Override getConstraintsForChild() to give children custom constraints.
7. Use shouldRelayout() when layout configuration changes.
8. Use shouldRepaint() when paint configuration changes.
9. Connect AnimationController to FlowDelegate.repaint.
10. Compare Flow with Wrap, Stack and CustomMultiChildLayout.

================================================================================
*/
