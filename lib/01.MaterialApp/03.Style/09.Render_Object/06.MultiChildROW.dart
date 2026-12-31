import 'dart:math' as math;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MultiChildRenderObjectWidgetPracticeApp());

class MultiChildRenderObjectWidgetPracticeApp extends StatelessWidget {
  const MultiChildRenderObjectWidgetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MultiChildRenderObjectWidget')),
        body: const Center(
          child: OverlayRenderWidget(
            children: [
              ColoredBox(
                color: Colors.teal,
                child: SizedBox(width: 130, height: 90),
              ),
              ColoredBox(
                color: Colors.teal,
                child: SizedBox(width: 110, height: 70),
              ),
              ColoredBox(
                color: Colors.teal,
                child: SizedBox(width: 90, height: 50),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OverlayRenderWidget extends MultiChildRenderObjectWidget {
  const OverlayRenderWidget({
    super.key,
    super.children,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderOverlayBox();
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderOverlayBox renderObject,
  ) {}
}

class _OverlayParentData extends ContainerBoxParentData<RenderBox> {}

class RenderOverlayBox extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _OverlayParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _OverlayParentData> {
  @override
  void setupParentData(RenderObject child) {
    if (child.parentData is! _OverlayParentData) {
      child.parentData = _OverlayParentData();
    }
  }

  @override
  void performLayout() {
    double maxWidth = 0;
    double maxHeight = 0;
    int index = 0;

    RenderBox? child = firstChild;

    while (child != null) {
      child.layout(
        constraints.loosen(),
        parentUsesSize: true,
      );

      final parentData = child.parentData! as _OverlayParentData;
      final offset = Offset(index * 16.0, index * 16.0);
      parentData.offset = offset;

      maxWidth = math.max(maxWidth, offset.dx + child.size.width);
      maxHeight = math.max(maxHeight, offset.dy + child.size.height);

      child = parentData.nextSibling;
      index++;
    }

    size = constraints.constrain(Size(maxWidth, maxHeight));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(
    BoxHitTestResult result, {
    required Offset position,
  }) {
    return defaultHitTestChildren(
      result,
      position: position,
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. OverlayRenderWidget হলো MultiChildRenderObjectWidget; এটি children list গ্রহণ করে।
2. createRenderObject() RenderOverlayBox তৈরি করে।
3. RenderOverlayBox ContainerRenderObjectMixin ব্যবহার করে multiple child manage করে।
4. _OverlayParentData প্রতিটি child-এর offset ও sibling links ধারণ করে।
5. performLayout() সব child layout করে এবং parent-এর total size হিসাব করে।
6. প্রতিটি child-কে index অনুযায়ী diagonal offset দেওয়া হয়েছে।
7. defaultPaint() child-গুলোকে paint করে।
8. defaultHitTestChildren() child-গুলোর hit test পরিচালনা করে।
9. Child list পরিবর্তিত হলে framework RenderObject-এর child lifecycle manage করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MULTICHILDRENDEROBJECTWIDGET
================================================================================

📌 MultiChildRenderObjectWidget কী?
   - RenderObjectWidget-এর subclass, যা একাধিক child widget গ্রহণ করে।
   - Custom RenderObject-কে multiple RenderBox children manage করার configuration দেয়।
   - Child order, parent data, layout ও painting custom RenderObject implement করে।

📌 Common framework widgets:
   - Row / Column (Flex family)
   - Stack
   - Wrap
   - CustomMultiChildLayout
   - Flow

📌 Important relationship:
   MultiChildRenderObjectWidget
       └── MultiChildRenderObjectElement
              └── RenderObject with multiple children

📌 শেখার লক্ষ্য:
   - children list গ্রহণ করা।
   - ContainerRenderObjectMixin ও ParentData ব্যবহার করা।
   - Multiple child layout/paint/hit test পরিচালনা করা।
   - Child insert/remove/reorder lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MULTICHILDRENDEROBJECTWIDGET
================================================================================

📌 Abstract constructor:

const MultiChildRenderObjectWidget({
  Key? key,
  List<Widget> children = const <Widget>[],
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. children → List<Widget>
   - Default const empty list।
   - RenderObject-এর children হিসেবে mount হওয়া widget list।

📌 Inherited lifecycle methods from RenderObjectWidget:

1. createElement() → MultiChildRenderObjectElement
   - Multi-child RenderObjectElement তৈরি করে; base class-এ implemented।

2. createRenderObject(BuildContext context) → RenderObject (protected)
   - Parent RenderObject create করে; subclass-কে implement করতে হয়।

3. updateRenderObject(
     BuildContext context,
     covariant RenderObject renderObject,
   ) → void (protected)
   - Existing RenderObject update করার hook; base implementation empty, subclass override করে।

4. didUnmountRenderObject(covariant RenderObject renderObject) → void (protected)
   - Unmount-এর পর optional cleanup hook; default implementation empty।

================================================================================
🇧🇩 4.1 MULTI-CHILD RENDEROBJECT MIXINS
================================================================================

1. ContainerRenderObjectMixin<ChildType, ParentDataType>
   - Child list manage করার linked-list operations দেয়।
   - firstChild, lastChild, insert, move, remove ও child traversal support করে।

2. RenderBoxContainerDefaultsMixin<ChildType, ParentDataType>
   - Common RenderBox child painting ও hit testing helper দেয়।
   - defaultPaint()
   - defaultHitTestChildren()

3. ContainerBoxParentData<RenderBox>
   - RenderBox child-এর offset ও previous/next sibling links ধারণ করে।

================================================================================
🇧🇩 4.2 MULTI-CHILD RENDEROBJECT – IMPLEMENTATION METHODS
================================================================================

1. setupParentData(RenderObject child) → void
   - Child-এর জন্য উপযুক্ত ParentData object তৈরি করে।

2. performLayout() → void
   - প্রতিটি child layout করে এবং parent size নির্ধারণ করে।

3. paint(PaintingContext context, Offset offset) → void
   - Child-গুলো paint করে; defaultPaint() ব্যবহার করা যায়।

4. hitTestChildren(
     BoxHitTestResult result, {
       required Offset position,
     }
   ) → bool
   - Child-গুলোর hit test করে; defaultHitTestChildren() ব্যবহার করা যায়।

5. ContainerRenderObjectMixin.insert()
   - নতুন child insert করে।

6. ContainerRenderObjectMixin.move()
   - Child-এর order/position পরিবর্তন করে।

7. ContainerRenderObjectMixin.remove()
   - Child remove করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObjectWidget
   - RenderObject তৈরি/update করার Widget base class।

2. MultiChildRenderObjectElement
   - Multi-child widget-এর Element implementation।

3. RenderBox
   - Box layout protocol।

4. ContainerRenderObjectMixin
   - Multiple child RenderObject manage করে।

5. RenderBoxContainerDefaultsMixin
   - Common child paint ও hit-test helper।

6. ContainerBoxParentData
   - Child offset ও sibling links রাখে।

7. ParentDataWidget
   - ParentData configure করার Widget API।

8. SingleChildRenderObjectWidget
   - Single child RenderObjectWidget।

9. LeafRenderObjectWidget
   - Child-less RenderObjectWidget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Multiple children

MultiChildRenderObjectWidget(
  children: const [
    Text('One'),
    Text('Two'),
    Text('Three'),
  ],
);

📌 B. ParentData offset
   - ContainerBoxParentData.offset দিয়ে child position নির্ধারণ করো।

📌 C. Child traversal
   - firstChild থেকে parentData.nextSibling ব্যবহার করে child list traverse করো।

📌 D. Paint order
   - defaultPaint() child insertion order অনুযায়ী paint করে।
   - Later child আগের child-এর উপরে paint হতে পারে।

📌 E. Hit-test order
   - defaultHitTestChildren() reverse paint order অনুযায়ী child hit-test করে।

📌 F. Layout strategy
   - Row-like, Column-like, Stack-like বা custom layout algorithm implement করো।
   - Child constraints ও parent size সঠিকভাবে calculate করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MultiChildRenderObjectWidget
- MultiChildRenderObjectElement
- RenderObjectWidget
- RenderObject
- RenderBox
- ContainerRenderObjectMixin
- RenderBoxContainerDefaultsMixin
- ContainerBoxParentData
- ParentData
- ParentDataWidget
- SingleChildRenderObjectWidget
- LeafRenderObjectWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the overlay example and inspect the child positions.
2. Add a fourth child.
3. Change child order and observe paint order.
4. Change diagonal offset calculation.
5. Implement a horizontal layout instead of overlay.
6. Implement a vertical layout.
7. Add custom ParentData for each child.
8. Implement hitTestChildren() manually.
9. Remove and reorder children using keys.
10. Compare MultiChildRenderObjectWidget with Row, Column and Stack.

================================================================================
*/
