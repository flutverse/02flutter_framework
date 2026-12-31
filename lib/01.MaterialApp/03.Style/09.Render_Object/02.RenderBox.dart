import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RenderBoxPracticeApp());

class RenderBoxPracticeApp extends StatelessWidget {
  const RenderBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RenderBox Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Custom RenderBox'),
              const SizedBox(height: 16),
              const ColoredBoxRenderWidget(
                color: Colors.teal,
                width: 220,
                height: 100,
              ),
              const SizedBox(height: 16),
              const ColoredBoxRenderWidget(
                color: Colors.teal,
                width: 140,
                height: 70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ColoredBoxRenderWidget extends LeafRenderObjectWidget {
  const ColoredBoxRenderWidget({
    super.key,
    required this.color,
    required this.width,
    required this.height,
  });

  final Color color;
  final double width;
  final double height;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderColoredBox(
      color: color,
      width: width,
      height: height,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderColoredBox renderObject,
  ) {
    renderObject
      ..color = color
      ..width = width
      ..height = height;
  }
}

class RenderColoredBox extends RenderBox {
  RenderColoredBox({
    required Color color,
    required double width,
    required double height,
  })  : _color = color,
        _width = width,
        _height = height;

  Color _color;
  double _width;
  double _height;

  Color get color => _color;

  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  double get width => _width;

  set width(double value) {
    if (_width == value) return;
    _width = value;
    markNeedsLayout();
  }

  double get height => _height;

  set height(double value) {
    if (_height == value) return;
    _height = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    size = constraints.constrain(Size(_width, _height));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final paint = Paint()..color = _color;
    context.canvas.drawRect(offset & size, paint);
  }

  @override
  bool hitTestSelf(Offset position) => true;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ColoredBoxRenderWidget হলো LeafRenderObjectWidget; এটি child ছাড়াই RenderObject তৈরি করে।
2. createRenderObject() RenderColoredBox instance তৈরি করে।
3. updateRenderObject() Widget configuration বদলালে existing RenderObject update করে।
4. RenderColoredBox extends RenderBox।
5. performLayout() constraints অনুযায়ী final size নির্ধারণ করে।
6. paint() Canvas-এ rectangle আঁকে।
7. color change হলে markNeedsPaint() call হয়।
8. width/height change হলে markNeedsLayout() call হয়।
9. hitTestSelf() box-এর ভিতরে pointer hit গ্রহণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – RENDERBOX
================================================================================

📌 RenderBox কী?
   - RenderObject-এর subclass, যা box layout protocol implement করে।
   - BoxConstraints গ্রহণ করে এবং Size নির্ধারণ করে।
   - Flutter-এর অধিকাংশ visual widget RenderBox-based rendering ব্যবহার করে।

📌 Box layout protocol:
   1. Parent child-কে BoxConstraints দেয়।
   2. Child constraints-এর মধ্যে নিজের Size নির্ধারণ করে।
   3. Parent child-এর position নির্ধারণ করে।
   4. Paint phase-এ RenderBox visual output আঁকে।

📌 Important concepts:
   - constraints: Parent-এর দেওয়া min/max width/height।
   - size: performLayout()-এ নির্ধারিত final Size।
   - parentData: Parent layout-এর জন্য child-specific data।
   - hitTest: Pointer position box বা child-এর মধ্যে পড়েছে কি না নির্ধারণ।
   - paint: Canvas-এ visual output draw করা।

📌 শেখার লক্ষ্য:
   - BoxConstraints ও Size বোঝা।
   - performLayout() implement করা।
   - paint() implement করা।
   - markNeedsLayout ও markNeedsPaint-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RENDERBOX
================================================================================

📌 RenderBox:
   - Abstract RenderObject subclass।
   - নিজে instantiate করা যায় না; custom subclass তৈরি করতে হয়।

📌 Important properties:

1. constraints → BoxConstraints
   - Parent-এর দেওয়া constraints।

2. size → Size
   - performLayout() থেকে নির্ধারিত final box size।

3. hasSize → bool
   - RenderBox-এর valid size আছে কি না।

4. parentData → ParentData?
   - Parent RenderObject-এর child-specific layout metadata।

5. semanticBounds → Rect
   - Accessibility semantics-এর bounds।

6. paintBounds → Rect
   - Painting-এর জন্য bounding rectangle।

7. sizedByParent → bool
   - Parent constraints থেকেই size নির্ধারিত হয় কি না।

================================================================================
🇧🇩 4.1 RENDERBOX – IMPORTANT ABSTRACT/OVERRIDE METHODS
================================================================================

1. performLayout() → void
   - Constraints অনুযায়ী size নির্ধারণ ও child layout করে।
   - Custom RenderBox-এর মূল layout method।

2. paint(PaintingContext context, Offset offset) → void
   - Canvas-এ visual content paint করে।

3. hitTest(
     BoxHitTestResult result, {
       required Offset position,
     }
   ) → bool
   - Box-এর মধ্যে pointer hit হয়েছে কি না পরীক্ষা করে।

4. hitTestSelf(Offset position) → bool
   - Pointer নিজস্ব box surface-এ hit করলে true ফেরত দেয়।

5. hitTestChildren(
     BoxHitTestResult result, {
       required Offset position,
     }
   ) → bool
   - Child RenderBox-গুলোর hit test করে।

6. computeDryLayout(BoxConstraints constraints) → Size
   - Actual layout না করে সম্ভাব্য size গণনা করে; subclass override করতে পারে।

7. computeMinIntrinsicWidth(double height) → double
   - নির্দিষ্ট height-এ minimum intrinsic width।

8. computeMaxIntrinsicWidth(double height) → double
   - নির্দিষ্ট height-এ maximum intrinsic width।

9. computeMinIntrinsicHeight(double width) → double
   - নির্দিষ্ট width-এ minimum intrinsic height।

10. computeMaxIntrinsicHeight(double width) → double
    - নির্দিষ্ট width-এ maximum intrinsic height।

================================================================================
🇧🇩 4.2 RENDERBOX – GEOMETRY AND CONVERSION METHODS
================================================================================

1. localToGlobal(Offset point, {RenderObject? ancestor}) → Offset
   - Local coordinate-কে global coordinate-এ convert করে।

2. globalToLocal(Offset point, {RenderObject? ancestor}) → Offset
   - Global coordinate-কে local coordinate-এ convert করে।

3. getDistanceToBaseline(TextBaseline baseline, {bool onlyReal = false}) → double?
   - নির্দিষ্ট text baseline-এর distance ফেরত দেয়।

4. getDryLayout(BoxConstraints constraints) → Size
   - Dry layout result ফেরত দেয়।

5. layout(
     Constraints constraints, {
       bool parentUsesSize = false,
     }
   ) → void
   - RenderObject layout করে।
   - RenderBox-এর ক্ষেত্রে BoxConstraints ব্যবহার হয়।

📌 Custom RenderBox-এ property পরিবর্তনের সময় প্রয়োজন অনুযায়ী:
   - markNeedsLayout()
   - markNeedsPaint()
   - markNeedsSemanticsUpdate()

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObject
   - RenderBox-এর base class।

2. BoxConstraints
   - Box layout-এর min/max width/height constraints।

3. Size
   - Width ও height ধারণ করে।

4. Offset
   - Position/translation vector।

5. ParentData
   - Parent layout metadata।

6. PaintingContext
   - RenderBox paint operations coordinate করে।

7. Canvas
   - Drawing surface।

8. LeafRenderObjectWidget
   - Child-less RenderObjectWidget।

9. SingleChildRenderObjectWidget
   - Single child RenderObjectWidget।

10. MultiChildRenderObjectWidget
    - Multiple child RenderObjectWidget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Respect parent constraints

@override
void performLayout() {
  size = constraints.constrain(
    const Size(200, 100),
  );
}

📌 B. Layout invalidation

set width(double value) {
  if (_width == value) return;
  _width = value;
  markNeedsLayout();
}

📌 C. Paint invalidation

set color(Color value) {
  if (_color == value) return;
  _color = value;
  markNeedsPaint();
}

📌 D. Draw a circle

@override
void paint(PaintingContext context, Offset offset) {
  final paint = Paint()..color = _color;
  context.canvas.drawCircle(
    offset + size.center(Offset.zero),
    size.shortestSide / 2,
    paint,
  );
}

📌 E. Custom RenderBox guidelines:
   - performLayout() অবশ্যই valid size নির্ধারণ করবে।
   - Parent constraints respect করতে হবে।
   - Layout-affecting property বদলালে markNeedsLayout()।
   - Paint-only property বদলালে markNeedsPaint()।
   - Child থাকলে adopt/drop child ও parentData lifecycle সঠিকভাবে manage করতে হবে।
   - RenderObject dispose/attach/detach lifecycle framework-এর contract অনুযায়ী রাখতে হবে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RenderBox
- RenderObject
- BoxConstraints
- Size
- Offset
- ParentData
- PaintingContext
- Canvas
- BoxHitTestResult
- LeafRenderObjectWidget
- SingleChildRenderObjectWidget
- MultiChildRenderObjectWidget
- RenderProxyBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the custom RenderBox example.
2. Change width and height.
3. Change color and observe paint-only update.
4. Add a constraint-limited parent and observe final size.
5. Draw a circle instead of a rectangle.
6. Implement computeDryLayout().
7. Implement a custom hitTestSelf().
8. Compare markNeedsLayout() and markNeedsPaint().
9. Build a RenderBox with one child using a single-child RenderObjectWidget.
10. Inspect the custom RenderBox in Flutter DevTools.

================================================================================
*/
