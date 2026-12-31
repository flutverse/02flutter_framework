import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show AxisDirection, ScrollDirection;

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ScrollDirectionPracticeApp());

class ScrollDirectionPracticeApp extends StatelessWidget {
  const ScrollDirectionPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ScrollDirectionPage(),
    );
  }
}

class ScrollDirectionPage extends StatefulWidget {
  const ScrollDirectionPage({super.key});

  @override
  State<ScrollDirectionPage> createState() => _ScrollDirectionPageState();
}

class _ScrollDirectionPageState extends State<ScrollDirectionPage> {
  ScrollDirection _direction = ScrollDirection.idle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ScrollDirection Practice')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'ScrollDirection: $_direction',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is UserScrollNotification) {
                  setState(() => _direction = notification.direction);
                }
                return false;
              },
              child: ListView(
                children: const [
                  ListTile(title: Text('Vertical item 1 — scroll down')),
                  ListTile(title: Text('Vertical item 2')),
                  ListTile(title: Text('Vertical item 3')),
                  ListTile(title: Text('Vertical item 4')),
                  ListTile(title: Text('Vertical item 5')),
                  ListTile(title: Text('Vertical item 6')),
                  ListTile(title: Text('Vertical item 7')),
                  ListTile(title: Text('Vertical item 8')),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (var index = 0; index < 6; index++)
                  Container(
                    width: 90,
                    margin: const EdgeInsets.all(8),
                    color: Colors.teal,
                    alignment: Alignment.center,
                    child: Text(
                      'H$index',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. ENUM OVERVIEW – SCROLLDIRECTION
================================================================================

📌 ScrollDirection কী?
   - ScrollDirection হলো scroll movement-এর logical direction বোঝানোর enum।
   - এটি Widget নয়; UserScrollNotification.direction এবং rendering/scrolling API-তে
     ব্যবহৃত হয়।

📌 Enum values:

1. ScrollDirection.forward
   - Scrollable-এর positive axis direction বরাবর movement।

2. ScrollDirection.reverse
   - Scrollable-এর axis direction-এর বিপরীত দিকে movement।

3. ScrollDirection.idle
   - User scroll movement বর্তমানে নেই।

📌 Important:
   - forward মানেই সবসময় নিচে বা ডানে নয়।
   - Actual physical movement বোঝার জন্য ScrollMetrics.axisDirection-ও দেখতে হবে।
   - reverse:true বা AxisDirection পরিবর্তিত হলে forward/reverse-এর physical
     interpretation-ও বদলাতে পারে।

================================================================================
🇧🇩 3. AXIS AND AXISDIRECTION – RELATED ENUMS
================================================================================

📌 Axis:
   1. Axis.horizontal
      - Horizontal scrolling axis।

   2. Axis.vertical
      - Vertical scrolling axis।

📌 AxisDirection:
   1. AxisDirection.up
   2. AxisDirection.right
   3. AxisDirection.down
   4. AxisDirection.left

📌 পার্থক্য:

1. Axis
   - Scroll horizontal নাকি vertical তা বোঝায়।

2. AxisDirection
   - Physical direction up/right/down/left বোঝায়।

3. ScrollDirection
   - AxisDirection বরাবর forward, বিপরীত দিকে reverse, অথবা idle বোঝায়।

================================================================================
🇧🇩 4. ENUM PROPERTIES AND METHODS
================================================================================

Dart enum-এর inherited API:

1. name → String
   - Enum value-এর নাম; যেমন 'forward'।

2. index → int
   - Declaration order অনুযায়ী zero-based index।

3. values → List<ScrollDirection>
   - সব enum value-এর immutable list।

4. values.byName(String name)
   - Name দিয়ে enum value খুঁজে দেয়; না পেলে ArgumentError throw করে।

5. toString() → String
   - Enum value-এর string representation দেয়।

================================================================================
🇧🇩 5. RELATED SCROLL NOTIFICATION API
================================================================================

1. UserScrollNotification
   - User scroll direction পরিবর্তিত হলে notification পাঠায়।
   - direction property-এর type ScrollDirection।

2. ScrollNotification
   - Scroll event notification-এর base class।
   - metrics property দিয়ে ScrollMetrics পাওয়া যায়।

3. ScrollMetrics
   - axis: Axis
   - axisDirection: AxisDirection
   - pixels: current scroll offset
   - minScrollExtent / maxScrollExtent
   - extentBefore / extentAfter / extentInside
   - viewportDimension

4. ScrollUpdateNotification
   - Scroll position update হলে notification পাঠায়।
   - scrollDelta দিয়ে update-এর delta জানা যায়।

5. NotificationListener<ScrollNotification>
   - Scroll notification intercept করে।
   - onNotification true দিলে notification bubbling বন্ধ হয়; false দিলে bubble চলতে থাকে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read UserScrollNotification direction

NotificationListener<UserScrollNotification>(
  onNotification: (notification) {
    final direction = notification.direction;
    debugPrint('$direction');
    return false;
  },
  child: ListView(
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
      ListTile(title: Text('Three')),
    ],
  ),
);

📌 B. Read axis and axisDirection

NotificationListener<ScrollNotification>(
  onNotification: (notification) {
    final axis = notification.metrics.axis;
    final axisDirection = notification.metrics.axisDirection;

    debugPrint('Axis: $axis, AxisDirection: $axisDirection');
    return false;
  },
  child: ListView(
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
    ],
  ),
);

📌 C. Horizontal scroll

SizedBox(
  height: 100,
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: const [
      SizedBox(width: 120, child: ColoredBox(color: Colors.teal)),
      SizedBox(width: 120, child: ColoredBox(color: Colors.teal)),
    ],
  ),
);

📌 D. Reverse scrolling

ListView(
  reverse: true,
  children: const [
    ListTile(title: Text('One')),
    ListTile(title: Text('Two')),
    ListTile(title: Text('Three')),
  ],
);

📌 E. Use direction to control UI

NotificationListener<UserScrollNotification>(
  onNotification: (notification) {
    if (notification.direction == ScrollDirection.reverse) {
      // Hide a header or show a compact toolbar.
    } else if (notification.direction == ScrollDirection.forward) {
      // Show the header again.
    }
    return false;
  },
  child: ListView(
    children: const [
      ListTile(title: Text('Content')),
      ListTile(title: Text('More content')),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ScrollDirection
- Axis
- AxisDirection
- UserScrollNotification
- ScrollNotification
- ScrollMetrics
- ScrollUpdateNotification
- NotificationListener
- ScrollController
- ScrollPosition
- ListView
- GridView
- CustomScrollView
- PageView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and observe forward, reverse and idle.
2. Compare Axis.vertical and Axis.horizontal.
3. Read ScrollMetrics.axis and axisDirection.
4. Test reverse: true and observe physical movement.
5. Create a horizontal ListView with a bounded height.
6. Hide an AppBar when direction is reverse.
7. Show the AppBar when direction is forward.
8. Compare UserScrollNotification with ScrollUpdateNotification.
9. Iterate over ScrollDirection.values and print each name.

================================================================================
*/
