import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RenderObjectWidgetPracticeApp());

class RenderObjectWidgetPracticeApp extends StatelessWidget {
  const RenderObjectWidgetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RenderObjectWidget Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              SolidBoxWidget(
                color: Colors.teal,
                width: 220,
                height: 100,
              ),
              SizedBox(height: 20),
              SolidBoxWidget(
                color: Colors.teal,
                width: 150,
                height: 70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SolidBoxWidget extends LeafRenderObjectWidget {
  const SolidBoxWidget({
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
    return RenderSolidBox(
      color: color,
      width: width,
      height: height,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderSolidBox renderObject,
  ) {
    renderObject
      ..color = color
      ..width = width
      ..height = height;
  }
}

class RenderSolidBox extends RenderBox {
  RenderSolidBox({
    required Color color,
    required double width,
    required double height,
  })  : _color = color,
        _width = width,
        _height = height;

  Color _color;
  double _width;
  double _height;

  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  set width(double value) {
    if (_width == value) return;
    _width = value;
    markNeedsLayout();
  }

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
    context.canvas.drawRect(
      offset & size,
      Paint()..color = _color,
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. SolidBoxWidget হলো LeafRenderObjectWidget-এর subclass।
2. LeafRenderObjectWidget হলো RenderObjectWidget-এর child-less concrete subtype।
3. createRenderObject() প্রথমবার RenderSolidBox তৈরি করে।
4. updateRenderObject() পরবর্তী rebuild-এ existing RenderSolidBox update করে।
5. RenderSolidBox হলো RenderBox subclass; এটি layout ও painting করে।
6. Color change হলে markNeedsPaint() এবং size change হলে markNeedsLayout() call হয়।
7. Widget class configuration ধারণ করে; RenderObject actual rendering পরিচালনা করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – RENDEROBJECTWIDGET
================================================================================

📌 RenderObjectWidget কী?
   - Widget-এর abstract subclass, যা RenderObject তৈরি ও update করার configuration দেয়।
   - RenderObjectElement-এর মাধ্যমে Widget tree ও Render Tree-এর bridge হিসেবে কাজ করে।
   - এটি সাধারণ StatelessWidget/StatefulWidget-এর মতো build() করে child widgets return করে না;
     বরং RenderObject তৈরি/update করে।

📌 Main lifecycle:
   1. createElement(): RenderObjectElement তৈরি হয়।
   2. createRenderObject(context): প্রথম RenderObject তৈরি হয়।
   3. updateRenderObject(context, renderObject): Widget configuration বদলালে existing
      RenderObject update হয়।
   4. didUnmountRenderObject(renderObject): Element unmount হলে subclass cleanup করতে পারে।

📌 Common subclasses:
   - LeafRenderObjectWidget: কোনো child নেই।
   - SingleChildRenderObjectWidget: একটি child।
   - MultiChildRenderObjectWidget: একাধিক children।

📌 শেখার লক্ষ্য:
   - RenderObjectWidget ও RenderObject-এর দায়িত্ব আলাদা করা।
   - createRenderObject() ও updateRenderObject() implement করা।
   - Leaf/SingleChild/MultiChild subtype বোঝা।
   - RenderObject property update-এর সময় সঠিক invalidation করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RENDEROBJECTWIDGET
================================================================================

📌 Abstract constructor:

const RenderObjectWidget({
  Key? key,
})

📌 Methods:

1. createElement() → RenderObjectElement
   - RenderObjectWidget-এর Element তৈরি করে।
   - Abstract factory method; Leaf/SingleChild/MultiChild subtype নিজস্ব Element তৈরি করে।

2. createRenderObject(BuildContext context) → RenderObject (protected)
   - প্রথমবার RenderObject তৈরি করে।
   - Abstract factory method; subclass-কে implement করতে হয়।

3. updateRenderObject(
     BuildContext context,
     covariant RenderObject renderObject,
   ) → void (protected)
   - Existing RenderObject-কে নতুন Widget configuration অনুযায়ী update করে।
   - Base implementation empty; প্রয়োজনীয় property update করতে subclass override করে।

4. didUnmountRenderObject(covariant RenderObject renderObject) → void (protected)
   - RenderObjectWidget-এর Element unmount হলে callback।
   - Default implementation কোনো কাজ করে না।
   - প্রয়োজন হলে subclass override করে resource cleanup করতে পারে।

================================================================================
🇧🇩 4.1 RENDEROBJECTWIDGET – IMPORTANT SUBCLASSES
================================================================================

1. LeafRenderObjectWidget
   - Child-less RenderObjectWidget।
   - Custom child-less RenderObjectWidget তৈরি করতে এটি ব্যবহার করা হয়।

2. SingleChildRenderObjectWidget
   - একটি child widget গ্রহণ করে।
   - Example: Padding, Align, SizedBox-এর মতো widgets।

3. MultiChildRenderObjectWidget
   - একাধিক child widget গ্রহণ করে।
   - Example: Stack, Flex/Row/Column-এর মতো widgets।

📌 এগুলো concrete abstract-base categories; প্রত্যেক subclass নিজস্ব RenderObjectElement
   ও child management behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.2 RENDEROBJECTWIDGET – IMPLEMENTATION RULES
================================================================================

1. createRenderObject()
   - প্রথমবার RenderObject create করবে।
   - Widget-এর initial configuration constructor-এ পাঠাবে।

2. updateRenderObject()
   - Existing RenderObject reuse করবে।
   - নতুন RenderObject অকারণে তৈরি করবে না।
   - Changed property অনুযায়ী markNeedsLayout/markNeedsPaint call করবে।

3. didUnmountRenderObject()
   - External resource থাকলে cleanup করবে।
   - RenderObject-এর normal lifecycle framework-এর contract অনুযায়ী রাখতে হবে।

4. ParentData
   - Parent layout metadata প্রয়োজন হলে ParentDataWidget/RenderObjectWidget relationship
     সঠিকভাবে implement করতে হবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObject
   - RenderObjectWidget-এর তৈরি/আপডেট করা rendering node।

2. RenderObjectElement
   - Widget ও RenderObject lifecycle connect করে।

3. RenderBox
   - Box constraints/size-based layout।

4. RenderSliver
   - Sliver constraints/geometry-based layout।

5. LeafRenderObjectWidget
   - Child-less RenderObjectWidget।

6. SingleChildRenderObjectWidget
   - Single child-এর RenderObjectWidget।

7. MultiChildRenderObjectWidget
   - Multiple children-এর RenderObjectWidget।

8. ParentDataWidget
   - Parent RenderObject-এর child-specific ParentData configure করে।

9. PipelineOwner
   - Render pipeline manage করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. LeafRenderObjectWidget
   - Example-এর SolidBoxWidget child ছাড়াই RenderSolidBox তৈরি করে।

📌 B. SingleChildRenderObjectWidget
   - একটি child নিয়ে RenderProxyBox subclass তৈরি করো।
   - Child layout/paint pass-through বা modify করো।

📌 C. MultiChildRenderObjectWidget
   - একাধিক child নিয়ে RenderBox subclass তৈরি করো।
   - Child list adopt/drop lifecycle ও ParentData manage করো।

📌 D. Update only changed values
   - Color change হলে markNeedsPaint()।
   - Width/height change হলে markNeedsLayout()।

📌 E. Important:
   - RenderObjectWidget-এর create/update lifecycle framework পরিচালনা করে।
   - Application code-এ createRenderObject() manually call করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RenderObjectWidget
- RenderObjectElement
- RenderObject
- LeafRenderObjectWidget
- SingleChildRenderObjectWidget
- MultiChildRenderObjectWidget
- ParentDataWidget
- RenderBox
- RenderSliver
- PipelineOwner
- BuildContext
- ParentData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the SolidBoxWidget example.
2. Change color and observe paint update.
3. Change width/height and observe layout update.
4. Explain createRenderObject() and updateRenderObject().
5. Compare LeafRenderObjectWidget and SingleChildRenderObjectWidget.
6. Create a custom single-child RenderObjectWidget.
7. Create a custom multi-child RenderObjectWidget.
8. Add a property that triggers markNeedsPaint().
9. Add a property that triggers markNeedsLayout().
10. Explain the Widget → Element → RenderObject relationship.

================================================================================
*/
