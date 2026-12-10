import 'package:flutter/material.dart';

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
          child: Flow(
            delegate: SimpleFlowDelegate(),
            children: const [
              Icon(Icons.circle, size: 40),
              Icon(Icons.square, size: 40),
              Icon(Icons.star, size: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class SimpleFlowDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    for (int i = 0; i < context.childCount; i++) {
      context.paintChild(i, transform: Matrix4.translationValues(i * 50.0, i * 30.0, 0));
    }
  }

  @override
  bool shouldRepaint(covariant FlowDelegate oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Flow)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Flow ]

📌 Flow-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Custom layout algorithm দিয়ে child-গুলো সাজানো (FlowDelegate ব্যবহার করে)।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - delegate: FlowDelegate, layout ও paint নিয়ন্ত্রণ করে।
   - children: প্রদর্শনের Widget তালিকা।
   - clipBehavior: overflow clipping আচরণ।

================================================================================
🇧🇩 3. FLOW – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Flow(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any Key object
  key: null,

  // 2. delegate
  // Type: FlowDelegate
  // Default: (required)
  // Values: Custom FlowDelegate subclass
  delegate: SimpleFlowDelegate(),

  // 3. children
  // Type: List<Widget>
  // Default: const <Widget>[]
  // Values: Any list of Widget
  children: const <Widget>[],

  // 4. clipBehavior
  // Type: Clip
  // Default: Clip.hardEdge
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.hardEdge,
);

================================================================================
🇧🇩 4. FLOWDELEGATE, FLOWPARENTDATA, FLOWMATRIXPARENTDATA – ALL MAIN PROPERTIES
================================================================================

// FlowDelegate (abstract)
// - getSize(BoxConstraints constraints): Size
// - getConstraintsForChild(int i, BoxConstraints constraints): BoxConstraints
// - getPositionForChild(int i, Size size): Matrix4
// - paintChildren(FlowPaintingContext context): void
// - shouldRepaint(covariant FlowDelegate oldDelegate): bool
// - shouldRelayout(covariant FlowDelegate oldDelegate): bool

// FlowPaintingContext
// - childCount: int
// - getChildSize(int i): Size?
// - paintChild(int i, {Matrix4 transform, double opacity}): void

// FlowParentData extends ParentData
// - transform: Matrix4?

// FlowMatrixParentData extends FlowParentData

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Simple Flow delegate painting children with offset
class MyDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    for (int i = 0; i < context.childCount; i++) {
      context.paintChild(i, transform: Matrix4.translationValues(i * 40.0, 0, 0));
    }
  }
  @override
  bool shouldRepaint(covariant FlowDelegate oldDelegate) => false;
}

📌 Important Related Widgets:
   - Wrap
   - CustomMultiChildLayout
   - Stack

📌 H. Practice Tasks:
   1. Create a Flow that arranges children in a circle.
   2. Animate Flow children using AnimationController.
   3. Override getConstraintsForChild to size children.
   4. Use shouldRepaint to control repaints.

================================================================================
*/
