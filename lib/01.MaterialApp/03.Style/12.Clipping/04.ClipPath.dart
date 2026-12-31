import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ClipPathPracticeApp());

class ClipPathPracticeApp extends StatelessWidget {
  const ClipPathPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ClipPath Practice')),
        body: Center(
          child: ClipPath(
            clipper: const _TriangleClipper(),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
              width: 240,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  const _TriangleClipper();

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _TriangleClipper oldClipper) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ClipPath একটি SingleChildRenderObjectWidget।
2. clipper parameter-এ CustomClipper<Path> দেওয়া হয়েছে।
3. getClip(Size size) child-এর dimensions অনুযায়ী triangle Path তৈরি করে।
4. clipBehavior: Clip.antiAlias triangle edge smooth করে।
5. Image.network child হিসেবে render হয় এবং BoxFit.cover দিয়ে bounds পূর্ণ করে।
6. shouldReclip() false কারণ clipper-এর configuration পরিবর্তন হয় না।
7. ClipPath-এর clipper null হলে rectangular clipping behavior পাওয়া যায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CLIPPATH
================================================================================

📌 ClipPath কী?
   - Child widget-কে arbitrary Path-এর মধ্যে clip করে।
   - এটি SingleChildRenderObjectWidget।
   - Circle, triangle, wave, custom polygon বা complex shape clipping-এর জন্য ব্যবহার হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. clipper default null।
   2. clipBehavior default Clip.antiAlias।
   3. child optional।
   4. clipper type CustomClipper<Path>।
   5. clipper null হলে child bounds-এর rectangular clip ব্যবহার হয়।
   6. ClipPath child-এর layout size পরিবর্তন করে না; শুধু paint clip করে।
   7. CustomClipper.getClip(Size) child size অনুযায়ী Path তৈরি করে।
   8. shouldReclip() clip geometry বদলেছে কি না জানায়।
   9. Complex Path clipping বেশি expensive হতে পারে।
   10. Clip.antiAliasWithSaveLayer extra offscreen layer তৈরি করতে পারে।

📌 ClipPath বনাম ClipRect/ClipRRect/ClipOval:
   - ClipRect: rectangular region।
   - ClipRRect: rounded rectangle region।
   - ClipOval: oval/circle region।
   - ClipPath: arbitrary Path geometry।

📌 শেখার লক্ষ্য:
   - CustomClipper<Path> implement করা।
   - Path দিয়ে custom clip geometry তৈরি করা।
   - Clip behavior নির্বাচন করা।
   - Complex clipping-এর performance impact বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CLIPPATH
================================================================================

📌 Constructor:

ClipPath({
  Key? key,
  CustomClipper<Path>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. clipper → CustomClipper<Path>?
   - Default null।
   - Custom Path clipping geometry তৈরি করে।
   - null হলে rectangular clipping behavior।

3. clipBehavior → Clip
   - Default Clip.antiAlias।
   - Clip edge behavior নির্ধারণ করে।

4. child → Widget?
   - Clip হওয়া child subtree।

================================================================================
🇧🇩 4.1 CLIPPATH – IMPORTANT PROPERTIES
================================================================================

1. clipper → CustomClipper<Path>?
   - Custom clip Path তৈরি করে।

2. clipBehavior → Clip
   - Clip.none, hardEdge, antiAlias বা antiAliasWithSaveLayer।

3. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 CUSTOMCLIPPER<PATH> – RELATED API
================================================================================

📌 CustomClipper<Path> abstract class:

1. getClip(Size size) → Path
   - Child size অনুযায়ী clipping Path তৈরি করে।

2. shouldReclip(covariant CustomClipper<Path> oldClipper) → bool
   - নতুন clipper-এর configuration পুরোনো clipper থেকে আলাদা কি না জানায়।

3. getApproximateClipRect(Size size) → Rect
   - Semantics/accessibility-এর জন্য approximate clip bounds সরবরাহ করে।

📌 CustomClipper<Path> নিজে Widget নয়; ClipPath.clipper parameter-এ ব্যবহার হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Path
   - Arbitrary 2D geometry তৈরি করে।

2. CustomClipper<T>
   - Custom clipping geometry তৈরি করার base class।

3. ClipRect
   - Rectangular clipping।

4. ClipRRect
   - Rounded rectangle clipping।

5. ClipOval
   - Oval/circle clipping।

6. Clip
   - Clipping behavior enum।

7. RenderClipPath
   - ClipPath-এর RenderObject implementation।

8. CustomPaint
   - Canvas drawing করে।

9. PathFillType
   - Path interior fill rule।

10. Canvas.clipPath()
    - Canvas-level clipping operation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Triangle clipper

class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant TriangleClipper oldClipper) => false;
}

📌 B. Circle path clip

ClipPath(
  clipper: CirclePathClipper(),
  child: const SizedBox(width: 160, height: 160),
);

📌 C. Wave clip
   - quadraticBezierTo()/cubicTo() দিয়ে wave-shaped path তৈরি করো।

📌 D. Animated clipper
   - Clip geometry animation value-এর উপর নির্ভর করলে shouldReclip() true ফেরত দাও।
   - High-frequency animation-এ AnimatedBuilder/CustomPainter alternatives compare করো।

📌 E. Clip performance
   - Simple circle/rounded rectangle-এর জন্য specialized ClipOval/ClipRRect ব্যবহার করো।
   - Arbitrary path প্রয়োজন হলেই ClipPath বেছে নাও।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ClipPath
- RenderClipPath
- CustomClipper<Path>
- Path
- PathFillType
- Clip
- ClipRect
- ClipRRect
- ClipOval
- CustomPaint
- CustomPainter
- Canvas
- Size

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the triangle image clipping example.
2. Create a circle path and clip a square image.
3. Create a wave-shaped clip using cubicTo().
4. Create a polygon clip with multiple points.
5. Change clipBehavior and compare edges.
6. Implement shouldReclip() for a configurable clipper.
7. Animate the clip path using an animation value.
8. Compare ClipPath with ClipOval and ClipRRect.
9. Profile a complex clip path.
10. Build a custom banner/card with a wave or diagonal clip.

================================================================================
*/
