import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SingleChildRenderObjectWidgetPracticeApp());

class SingleChildRenderObjectWidgetPracticeApp extends StatelessWidget {
  const SingleChildRenderObjectWidgetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SingleChildRenderObjectWidget')),
        body: const Center(
          child: BorderBoxWidget(
            color: Colors.teal,
            borderWidth: 3,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Single child render widget'),
            ),
          ),
        ),
      ),
    );
  }
}

class BorderBoxWidget extends SingleChildRenderObjectWidget {
  const BorderBoxWidget({
    super.key,
    required this.color,
    this.borderWidth = 2,
    super.child,
  });

  final Color color;
  final double borderWidth;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderBorderBox(
      color: color,
      borderWidth: borderWidth,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderBorderBox renderObject,
  ) {
    renderObject
      ..color = color
      ..borderWidth = borderWidth;
  }
}

class RenderBorderBox extends RenderProxyBox {
  RenderBorderBox({
    required Color color,
    required double borderWidth,
  })  : _color = color,
        _borderWidth = borderWidth;

  Color _color;
  double _borderWidth;

  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  set borderWidth(double value) {
    if (_borderWidth == value) return;
    _borderWidth = value;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);

    if (_borderWidth <= 0) return;

    final rect = (offset & size).deflate(_borderWidth / 2);
    final paint = Paint()
      ..color = _color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _borderWidth;

    context.canvas.drawRect(rect, paint);
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. BorderBoxWidget হলো SingleChildRenderObjectWidget-এর subclass।
2. super.child একটি child widget গ্রহণ করে।
3. createRenderObject() RenderBorderBox তৈরি করে।
4. RenderBorderBox extends RenderProxyBox; এটি একটি child RenderBox wrap করে।
5. paint() প্রথমে super.paint() দিয়ে child paint করে।
6. এরপর child-এর size অনুযায়ী border draw করে।
7. Color বা borderWidth change হলে updateRenderObject() setter call করে।
8. Border appearance বদলায়, কিন্তু child layout size বদলায় না; তাই markNeedsPaint() যথেষ্ট।

================================================================================
🇧🇩 3. LEARNING TOPIC – SINGLECHILDRENDEROBJECTWIDGET
================================================================================

📌 SingleChildRenderObjectWidget কী?
   - RenderObjectWidget-এর subclass, যা ঠিক একটি child widget গ্রহণ করে।
   - Child-এর RenderObject-কে wrap/modify করা বা child-এর layout/paint behavior augment
     করার জন্য ব্যবহার হয়।
   - এটি নিজে RenderObject নয়; createRenderObject() দিয়ে RenderObject তৈরি করে।

📌 Typical relationship:
   SingleChildRenderObjectWidget
       ├── child: Widget
       └── createRenderObject()
                └── RenderObject (সাধারণত RenderBox subclass)

📌 Common framework widgets:
   - Padding
   - Align
   - SizedBox
   - ConstrainedBox
   - DecoratedBox
   - Transform
   - ClipRRect

📌 শেখার লক্ষ্য:
   - Single child widget wrapper তৈরি করা।
   - RenderProxyBox subclass ব্যবহার করা।
   - createRenderObject/updateRenderObject lifecycle বোঝা।
   - Layout-affecting ও paint-only property আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SINGLECHILDRENDEROBJECTWIDGET
================================================================================

📌 Abstract constructor:

const SingleChildRenderObjectWidget({
  Key? key,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. child → Widget?
   - একমাত্র child widget।
   - null হলে child অনুপস্থিত।

📌 Inherited lifecycle methods from RenderObjectWidget:

1. createElement() → SingleChildRenderObjectElement
   - Single-child RenderObjectElement তৈরি করে; base class-এ implemented।

2. createRenderObject(BuildContext context) → RenderObject (protected)
   - প্রথমবার RenderObject তৈরি করে; subclass-কে implement করতে হয়।

3. updateRenderObject(
     BuildContext context,
     covariant RenderObject renderObject,
   ) → void (protected)
   - Existing RenderObject update করার hook; base implementation empty, subclass override করে।

4. didUnmountRenderObject(covariant RenderObject renderObject) → void (protected)
   - Unmount-এর পর optional cleanup hook; default implementation empty।

================================================================================
🇧🇩 4.1 SINGLECHILDRENDEROBJECTWIDGET – RELATED SUBCLASSES
================================================================================

1. RenderProxyBox
   - Single child RenderBox proxy base class।
   - Child layout/paint behavior wrap বা extend করতে সুবিধা দেয়।

2. RenderShiftedBox
   - Child-কে offset/position করে এমন RenderBox base class।

3. RenderConstrainedBox
   - Child-এর constraints modify করে।

4. RenderPadding
   - Child-এর চারপাশে padding layout করে।

5. RenderDecoratedBox
   - Child-এর background/foreground decoration paint করে।

================================================================================
🇧🇩 4.2 IMPLEMENTATION GUIDELINES
================================================================================

1. Constructor
   - Widget configuration fields final রাখো।
   - child super.child দিয়ে parent class-এ পাঠাও।

2. createRenderObject()
   - Configuration দিয়ে RenderObject create করো।

3. updateRenderObject()
   - Existing RenderObject-এর properties update করো।
   - অকারণে নতুন RenderObject create করো না।

4. RenderProxyBox
   - Child layout/paint pass-through করতে super implementation ব্যবহার করো।

5. Invalidation:
   - Size/constraints/child layout বদলালে markNeedsLayout()।
   - শুধু color/paint বদলালে markNeedsPaint()।
   - Accessibility information বদলালে markNeedsSemanticsUpdate()।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObjectWidget
   - RenderObject তৈরি/আপডেট করার abstract Widget base class।

2. RenderProxyBox
   - Single-child RenderBox proxy।

3. RenderShiftedBox
   - Child positioning-এর RenderBox base।

4. RenderBox
   - Box layout protocol।

5. RenderObject
   - Rendering tree node-এর base class।

6. RenderObjectElement
   - Widget ও RenderObject lifecycle connect করে।

7. ParentData
   - Parent layout-এর child-specific data।

8. LeafRenderObjectWidget
   - Child-less RenderObjectWidget।

9. MultiChildRenderObjectWidget
   - Multiple child RenderObjectWidget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Modify child constraints
   - RenderConstrainedBox-এর মতো RenderProxyBox subclass তৈরি করো।
   - performLayout() বা constraints transform করে child layout করো।

📌 B. Modify child position
   - RenderShiftedBox subclass তৈরি করো।
   - Child layout শেষে parentData.offset set করো।

📌 C. Paint behind child
   - RenderProxyBox.paint() override করে super.paint()-এর আগে background আঁকো।

📌 D. Paint over child
   - super.paint() call করার পরে foreground border/overlay আঁকো।

📌 E. Single-child rule
   - SingleChildRenderObjectWidget একটিমাত্র child নেয়।
   - Multiple child দরকার হলে MultiChildRenderObjectWidget ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SingleChildRenderObjectWidget
- RenderObjectWidget
- RenderObjectElement
- RenderObject
- RenderBox
- RenderProxyBox
- RenderShiftedBox
- RenderConstrainedBox
- RenderPadding
- RenderDecoratedBox
- LeafRenderObjectWidget
- MultiChildRenderObjectWidget
- ParentData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the BorderBoxWidget example.
2. Change border color and width.
3. Add a different child widget.
4. Compare RenderProxyBox and RenderShiftedBox.
5. Create a custom background wrapper.
6. Create a custom child offset wrapper.
7. Add a layout-affecting property and call markNeedsLayout().
8. Add a paint-only property and call markNeedsPaint().
9. Compare SingleChildRenderObjectWidget and LeafRenderObjectWidget.
10. Explain createRenderObject() and updateRenderObject().

================================================================================
*/
