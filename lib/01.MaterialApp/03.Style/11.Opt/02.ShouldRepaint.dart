import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShouldRepaintPracticeApp());

class ShouldRepaintPracticeApp extends StatelessWidget {
  const ShouldRepaintPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ShouldRepaintPage(),
    );
  }
}

class ShouldRepaintPage extends StatefulWidget {
  const ShouldRepaintPage({super.key});

  @override
  State<ShouldRepaintPage> createState() => _ShouldRepaintPageState();
}

class _ShouldRepaintPageState extends State<ShouldRepaintPage> {
  Color _color = Colors.teal;
  double _radius = 40;

  void _changePainter() {
    setState(() {
      _color = _color == Colors.teal ? Colors.teal.shade700 : Colors.teal;
      _radius = _radius == 40 ? 60 : 40;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('shouldRepaint Practice')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomPaint(
            size: const Size(240, 180),
            painter: _CirclePainter(
              color: _color,
              radius: _radius,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _changePainter,
            child: const Text('Change painter properties'),
          ),
        ],
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  const _CirclePainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      size.center(Offset.zero),
      radius,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _CirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Button press setState() call করে নতুন _CirclePainter configuration তৈরি করে।
2. CustomPaint নতুন painter delegate পায়।
3. Framework shouldRepaint(oldDelegate) call করে।
4. নতুন color বা radius পুরোনো value থেকে আলাদা হলে true ফেরত দেয়।
5. true হলে CustomPaint repaint হয়।
6. দুইটি property অপরিবর্তিত হলে false ফেরত দিয়ে unnecessary repaint এড়ানো যায়।
7. shouldRepaint() animation tick listener নয়; এটি old/new painter delegate compare করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOULDREPAINT
================================================================================

📌 shouldRepaint() কী?
   - CustomPainter-এর abstract method।
   - নতুন CustomPainter delegate এলে পুরোনো delegate-এর সঙ্গে configuration compare করে।
   - Return true হলে নতুন painter-এর paint() call প্রয়োজন।
   - Return false হলে নতুন delegate-এর configuration painting-এর দিক থেকে পুরোনোটির সমতুল্য;
     framework আগের paint reuse করতে পারে।

📌 কখন call হয়?
   - CustomPaint-এর painter/foregroundPainter delegate বদলালে।
   - নতুন painter instance-এর সঙ্গে পুরোনো delegate compare করার সময়।
   - প্রতি animation frame-এ automatically call হয় না।

📌 Important:
   1. shouldRepaint() অবশ্যই override করতে হয়।
   2. সব drawing-affecting properties compare করতে হবে।
   3. Repaint দরকার হলে true, না হলে false।
   4. Size change, ancestor repaint বা অন্য rendering condition-এর কারণে shouldRepaint false
      হলেও paint() আবার call হতে পারে।
   5. Animation-driven repaint-এর জন্য CustomPainter(repaint: Listenable) ব্যবহার করো।
   6. shouldRepaint() build/layout control করে না।

📌 শেখার লক্ষ্য:
   - Old/new delegate comparison বোঝা।
   - কোন property repaint trigger করে তা নির্ধারণ করা।
   - Unnecessary repaint এড়ানো।
   - shouldRepaint ও Listenable repaint-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHOULDREPAINT
================================================================================

📌 CustomPainter abstract method:

bool shouldRepaint(covariant CustomPainter oldDelegate)

1. oldDelegate → CustomPainter
   - আগের painter delegate।
   - New painter-এর properties-এর সঙ্গে compare করতে হবে।

2. Return → bool
   - true: New painter-এর painting আলাদা; repaint দরকার।
   - false: New painter-এর painting পুরোনো painting-এর সমতুল্য; repaint দরকার নাও হতে পারে।

📌 covariant:
   - Subclass parameter-কে নিজের painter type-এ narrow করতে পারে।
   - Example: covariant _CirclePainter oldDelegate।

================================================================================
🇧🇩 4.1 SHOULDREPAINT – COMPARISON RULES
================================================================================

1. Color
   - Drawing color change হলে true।

2. Size/radius
   - Geometry change হলে true।

3. Stroke width/style
   - Line appearance change হলে true।

4. Data points
   - Chart/graph data change হলে true।

5. Static configuration
   - সব drawing property একই থাকলে false।

📌 সব drawing-affecting property compare করো; শুধু একটি field compare করলে অন্য পরিবর্তন
   unnoticed থেকে repaint skip হতে পারে।

================================================================================
🇧🇩 4.2 SHOULDREPAINT VS LISTENABLE REPAINT
================================================================================

📌 shouldRepaint():
   - নতুন painter delegate এলে old/new configuration compare করে।
   - Widget rebuild-এর ফলে নতুন painter object এলে decision নেয়।

📌 CustomPainter(repaint: listenable):
   - Listenable notify করলে build ছাড়াই repaint trigger করে।
   - AnimationController/ValueNotifier-এর জন্য উপযোগী।
   - shouldRepaint() delegate replacement-এর comparison method হিসেবেই থাকে।

📌 AnimatedPainter example:

class AnimatedPainter extends CustomPainter {
  AnimatedPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      size.center(Offset.zero),
      20 + animation.value * 30,
      Paint()..color = Colors.teal,
    );
  }

  @override
  bool shouldRepaint(covariant AnimatedPainter oldDelegate) {
    return animation != oldDelegate.animation;
  }
}

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomPainter
   - paint ও shouldRepaint method define করে।

2. CustomPaint
   - Painter delegate render করে।

3. Listenable
   - Repaint notification সরবরাহ করে।

4. AnimationController
   - Animation value update ও repaint trigger করতে পারে।

5. ValueNotifier
   - Value change হলে Listenable notification দেয়।

6. RepaintBoundary
   - Repaint isolation boundary তৈরি করে।

7. Canvas
   - Painter drawing surface।

8. Paint
   - Drawing style configuration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Compare all fields

@override
bool shouldRepaint(covariant MyPainter oldDelegate) {
  return oldDelegate.color != color ||
      oldDelegate.radius != radius ||
      oldDelegate.strokeWidth != strokeWidth;
}

📌 B. Static painter
   - Immutable configuration থাকলে shouldRepaint false ফেরত দিতে পারে।

📌 C. Dynamic painter
   - Widget rebuild হয়ে নতুন configuration এলে relevant fields compare করো।

📌 D. Animation
   - প্রতি frame-এ painter rebuild না করে CustomPainter(repaint: animation) ব্যবহার করো।

📌 E. Semantics
   - Drawing-এর accessibility meaning বদলালে shouldRebuildSemantics() আলাদাভাবে consider করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomPainter
- CustomPaint
- Listenable
- Animation
- AnimationController
- ValueNotifier
- RepaintBoundary
- Canvas
- Paint
- Path

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change the circle color.
2. Change radius and observe repaint.
3. Add strokeWidth and include it in shouldRepaint().
4. Remove one comparison and observe the incorrect result.
5. Create a static painter that returns false.
6. Create a dynamic painter that compares multiple fields.
7. Drive repaint with AnimationController.
8. Compare shouldRepaint() and repaint Listenable.
9. Explain why shouldRepaint() is not called every frame.
10. Build a chart painter that repaints only when data changes.

================================================================================
*/
