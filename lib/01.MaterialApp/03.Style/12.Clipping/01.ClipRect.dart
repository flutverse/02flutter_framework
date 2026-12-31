import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ClipRectPracticeApp());

class ClipRectPracticeApp extends StatelessWidget {
  const ClipRectPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ClipRect Practice')),
        body: Center(
          child: ClipRect(
            clipper: const _InsetRectClipper(),
            clipBehavior: Clip.antiAlias,
            child: Container(
              width: 260,
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade200, Colors.teal.shade900],
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Rectangular clip',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InsetRectClipper extends CustomClipper<Rect> {
  const _InsetRectClipper();

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(
      24,
      18,
      size.width - 48,
      size.height - 36,
    );
  }

  @override
  bool shouldReclip(covariant _InsetRectClipper oldClipper) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ClipRect একটি SingleChildRenderObjectWidget।
2. clipper parameter-এ CustomClipper<Rect> দেওয়া হয়েছে।
3. getClip(Size size) child-এর size অনুযায়ী clipping Rect তৈরি করে।
4. clipBehavior: Clip.antiAlias clip edge smooth করে।
5. Child-এর gradient ও text শুধু returned Rect-এর মধ্যে visible থাকে।
6. shouldReclip() false কারণ clipper-এর configuration immutable এবং বদলায় না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CLIPRECT
================================================================================

📌 ClipRect কী?
   - Child widget-এর painting একটি rectangular region-এর মধ্যে clip করে।
   - এটি SingleChildRenderObjectWidget।
   - Default clip region child-এর bounds থেকে নির্ধারিত হয়; CustomClipper<Rect> দিলে custom
     rectangular region পাওয়া যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. clipper default null।
   2. clipBehavior default Clip.hardEdge।
   3. child optional।
   4. ClipRect child-এর layout size পরিবর্তন করে না; শুধু painting clip করে।
   5. Hit testing clipped region অনুযায়ী সীমিত হতে পারে।
   6. CustomClipper-এর getClip() child size পায়।
   7. shouldReclip() পুরোনো clipper-এর তুলনায় clipping geometry বদলেছে কি না জানায়।
   8. Clip.antiAliasWithSaveLayer extra offscreen layer তৈরি করতে পারে; performance cost বেশি।

📌 কখন ব্যবহার করবে?
   - Rectangular viewport-এর বাইরে drawing hide করতে।
   - CustomPainter overflow clip করতে।
   - Image/content rectangular bounds-এ সীমাবদ্ধ রাখতে।

📌 শেখার লক্ষ্য:
   - Default ও custom rectangular clip বোঝা।
   - Clip behavior নির্বাচন করা।
   - CustomClipper<Rect> implement করা।
   - Clipping ও layout-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CLIPRECT
================================================================================

📌 Constructor:

ClipRect({
  Key? key,
  CustomClipper<Rect>? clipper,
  Clip clipBehavior = Clip.hardEdge,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. clipper → CustomClipper<Rect>?
   - Default null।
   - Custom rectangular clipping region তৈরি করে।
   - null হলে child bounds অনুযায়ী clip হয়।

3. clipBehavior → Clip
   - Default Clip.hardEdge।
   - Clip edge rendering quality/behavior নির্ধারণ করে।

4. child → Widget?
   - Clip হওয়া child subtree।

================================================================================
🇧🇩 4.1 CLIP – ENUM VALUES
================================================================================

1. Clip.none
   - Clipping করা হয় না।

2. Clip.hardEdge
   - Anti-aliasing ছাড়া hard edge clipping।

3. Clip.antiAlias
   - Anti-aliased edge clipping।

4. Clip.antiAliasWithSaveLayer
   - Anti-aliasing-এর সঙ্গে offscreen saveLayer compositing।
   - সাধারণত সবচেয়ে expensive option।

================================================================================
🇧🇩 4.2 CUSTOMCLIPPER<RECT> – RELATED API
================================================================================

📌 CustomClipper<Rect> abstract class:

1. getClip(Size size) → Rect
   - Child size অনুযায়ী clip rectangle তৈরি করে।

2. shouldReclip(covariant CustomClipper<Rect> oldClipper) → bool
   - নতুন clipper-এর configuration পুরোনো clipper থেকে আলাদা কি না জানায়।

3. getApproximateClipRect(Size size) → Rect
   - Accessibility/semantics-এর জন্য approximate clip bounds সরবরাহ করে।
   - প্রয়োজন হলে override করা যায়।

📌 CustomClipper<Rect> নিজে Widget নয়; ClipRect.clipper parameter-এ ব্যবহার হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ClipRRect
   - Rounded rectangle clipping।

2. ClipOval
   - Oval/circle clipping।

3. ClipPath
   - Arbitrary Path clipping।

4. CustomClipper<T>
   - Custom clipping geometry তৈরি করার base class।

5. Rect
   - Rectangular geometry।

6. Path
   - Arbitrary 2D geometry।

7. Clip
   - Clipping behavior enum।

8. RenderClipRect
   - ClipRect-এর RenderObject implementation।

9. CustomPaint
   - Custom drawing-এর Widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Default rectangular clip

ClipRect(
  child: SizedBox(
    width: 200,
    height: 100,
    child: OverflowBox(
      maxWidth: 300,
      child: Container(
        width: 300,
        height: 100,
        color: Colors.teal,
      ),
    ),
  ),
);

📌 B. Custom clipper

class HalfRectClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, size.width / 2, size.height);
  }

  @override
  bool shouldReclip(covariant HalfRectClipper oldClipper) => false;
}

📌 C. Compare clip behaviors
   - Clip.hardEdge, antiAlias ও antiAliasWithSaveLayer compare করো।

📌 D. Clip only painting
   - ClipRect child-এর layout size বদলায় না; শুধু paint area clip করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ClipRect
- RenderClipRect
- Clip
- CustomClipper<Rect>
- Rect
- Size
- ClipRRect
- ClipOval
- ClipPath
- Path
- CustomPaint
- OverflowBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the clipped rectangle.
2. Remove clipper and compare default clipping.
3. Change getClip() to return only half the child.
4. Compare all Clip enum values.
5. Use ClipRect around an overflowing image.
6. Create a responsive CustomClipper<Rect>.
7. Change clipper properties and implement shouldReclip().
8. Compare ClipRect with ClipRRect.
9. Test clipping with CustomPaint.
10. Explain why clipping does not change child layout size.

================================================================================
*/
