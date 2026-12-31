import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LeafRenderObjectWidgetPracticeApp());

class LeafRenderObjectWidgetPracticeApp extends StatelessWidget {
  const LeafRenderObjectWidgetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('LeafRenderObjectWidget')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleRenderWidget(
                color: Colors.teal,
                diameter: 120,
              ),
              SizedBox(height: 24),
              CircleRenderWidget(
                color: Colors.teal,
                diameter: 72,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CircleRenderWidget extends LeafRenderObjectWidget {
  const CircleRenderWidget({
    super.key,
    required this.color,
    required this.diameter,
  });

  final Color color;
  final double diameter;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderCircle(
      color: color,
      diameter: diameter,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderCircle renderObject,
  ) {
    renderObject
      ..color = color
      ..diameter = diameter;
  }
}

class RenderCircle extends RenderBox {
  RenderCircle({
    required Color color,
    required double diameter,
  })  : _color = color,
        _diameter = diameter;

  Color _color;
  double _diameter;

  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  set diameter(double value) {
    if (_diameter == value) return;
    _diameter = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    size = constraints.constrain(
      Size.square(_diameter),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final paint = Paint()..color = _color;
    context.canvas.drawCircle(
      offset + size.center(Offset.zero),
      size.shortestSide / 2,
      paint,
    );
  }

  @override
  bool hitTestSelf(Offset position) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    return (position - center).distance <= radius;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CircleRenderWidget হলো LeafRenderObjectWidget-এর subclass।
2. LeafRenderObjectWidget child property নেয় না।
3. createRenderObject() RenderCircle তৈরি করে।
4. RenderCircle extends RenderBox; এটি নিজের layout ও painting পরিচালনা করে।
5. performLayout() diameter অনুযায়ী square size নির্ধারণ করে।
6. paint() box-এর center-এ circle আঁকে।
7. hitTestSelf() circular boundary-এর মধ্যে pointer hit গ্রহণ করে।
8. Color বদলালে markNeedsPaint(), diameter বদলালে markNeedsLayout() call হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – LEAFRENDEROBJECTWIDGET
================================================================================

📌 LeafRenderObjectWidget কী?
   - RenderObjectWidget-এর child-less subclass।
   - এমন RenderObject তৈরি করে, যার Widget tree-তে child widget নেই।
   - RenderObject নিজের layout, paint ও hit-test behavior পরিচালনা করে।

📌 Typical structure:
   LeafRenderObjectWidget
       └── LeafRenderObjectElement
              └── RenderObject (নিজস্ব child নেই)

📌 SingleChildRenderObjectWidget-এর সঙ্গে পার্থক্য:
   - LeafRenderObjectWidget: child property নেই।
   - SingleChildRenderObjectWidget: optional একটি child property আছে।
   - MultiChildRenderObjectWidget: children list আছে।

📌 Common examples:
   - Custom leaf RenderObject widgets।
   - RawImage-এর মতো framework leaf render widget; প্রতিটি widget-এর superclass API docs
     থেকে যাচাই করো।

📌 শেখার লক্ষ্য:
   - Leaf widget-এর child-less nature বোঝা।
   - createRenderObject/updateRenderObject implement করা।
   - নিজের RenderBox layout/paint/hit test implement করা।
   - Leaf/SingleChild/MultiChild hierarchy তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LEAFRENDEROBJECTWIDGET
================================================================================

📌 Abstract constructor:

const LeafRenderObjectWidget({
  Key? key,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

📌 Inherited lifecycle methods from RenderObjectWidget:

1. createElement() → LeafRenderObjectElement
   - Leaf RenderObjectWidget-এর Element তৈরি করে; LeafRenderObjectWidget-এ implemented।

2. createRenderObject(BuildContext context) → RenderObject (protected)
   - Child-less RenderObject তৈরি করে; subclass-কে implement করতে হয়।

3. updateRenderObject(
     BuildContext context,
     covariant RenderObject renderObject,
   ) → void (protected)
   - Existing RenderObject-এর configuration update করার hook; base implementation empty।

4. didUnmountRenderObject(covariant RenderObject renderObject) → void (protected)
   - Element unmount হলে optional cleanup hook; default implementation empty।

📌 LeafRenderObjectWidget-এ child/children parameter নেই।

================================================================================
🇧🇩 4.1 LEAFRENDEROBJECTELEMENT – ROLE
================================================================================

1. LeafRenderObjectElement
   - LeafRenderObjectWidget-এর Element implementation।
   - RenderObject create/attach/update lifecycle manage করে।
   - Child Element manage করে না।

2. createRenderObject()
   - Widget-এর RenderObject তৈরি করে।

3. updateRenderObject()
   - Widget configuration বদলালে existing RenderObject update করে।

================================================================================
🇧🇩 4.2 IMPLEMENTATION GUIDELINES
================================================================================

1. Child-less design
   - Widget constructor-এ child/children field রাখবে না।

2. RenderObject type
   - Box layout দরকার হলে RenderBox subclass।
   - Sliver layout দরকার হলে RenderSliver subclass।

3. Layout invalidation
   - Size/constraints-affecting property বদলালে markNeedsLayout()।

4. Paint invalidation
   - শুধু color/visual property বদলালে markNeedsPaint()।

5. Hit testing
   - Interactive surface হলে hitTestSelf() বা hitTestChildren() সঠিকভাবে implement করো।

6. Semantics
   - Accessibility information দরকার হলে RenderObject semantics API implement/configure করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObjectWidget
   - RenderObject তৈরি/আপডেট করার abstract base class।

2. LeafRenderObjectElement
   - LeafRenderObjectWidget-এর Element।

3. RenderObject
   - Rendering tree node-এর base class।

4. RenderBox
   - Box layout protocol।

5. RenderSliver
   - Sliver layout protocol।

6. SingleChildRenderObjectWidget
   - Single child render widget।

7. MultiChildRenderObjectWidget
   - Multiple children render widget।

8. BoxConstraints
   - RenderBox layout constraints।

9. PaintingContext
   - RenderObject painting operations coordinate করে।

10. Canvas
    - Drawing surface।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Draw another shape
   - RenderCircle-এর paint() method-এ drawRect(), drawRRect() বা drawPath() ব্যবহার করো।

📌 B. Change geometry
   - diameter setter-এর মাধ্যমে markNeedsLayout() behavior observe করো।

📌 C. Change visual style
   - color setter-এর মাধ্যমে markNeedsPaint() behavior observe করো।

📌 D. Hit testing
   - Circle-এর বাইরে ও ভিতরে pointer tap করে hitTestSelf() result compare করো।

📌 E. Semantics
   - Custom leaf control-এ semantic label ও role সরবরাহ করার উপযুক্ত RenderObject API শেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- LeafRenderObjectWidget
- LeafRenderObjectElement
- RenderObjectWidget
- RenderObject
- RenderBox
- RenderSliver
- BoxConstraints
- PaintingContext
- Canvas
- SingleChildRenderObjectWidget
- MultiChildRenderObjectWidget
- RenderProxyBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the custom circle example.
2. Change the color and diameter.
3. Replace circle painting with rectangle painting.
4. Implement a rounded rectangle leaf render widget.
5. Implement hitTestSelf() for a different shape.
6. Add a paint-only property.
7. Add a layout-affecting property.
8. Compare LeafRenderObjectWidget with SingleChildRenderObjectWidget.
9. Compare LeafRenderObjectWidget with MultiChildRenderObjectWidget.
10. Explain why a leaf RenderObject has no child RenderObject.

================================================================================
*/
