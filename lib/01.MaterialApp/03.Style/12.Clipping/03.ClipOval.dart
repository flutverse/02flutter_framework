import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ClipOvalPracticeApp());

class ClipOvalPracticeApp extends StatelessWidget {
  const ClipOvalPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ClipOval Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  width: 160,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),
              ClipOval(
                child: Container(
                  width: 240,
                  height: 120,
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Text(
                    'Oval',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ClipOval একটি SingleChildRenderObjectWidget।
2. প্রথম child square image হওয়ায় circular clip তৈরি হয়েছে।
3. দ্বিতীয় child wide rectangle হওয়ায় oval clip তৈরি হয়েছে।
4. clipBehavior: Clip.antiAlias edge smooth করে।
5. BoxFit.cover image-কে child bounds পূর্ণ করার মতো scale/crop করে।
6. clipper null হলে ClipOval child-এর bounds থেকে inscribed oval derive করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CLIPOVAL
================================================================================

📌 ClipOval কী?
   - Child widget-কে oval clipping region-এর মধ্যে সীমাবদ্ধ করে।
   - এটি SingleChildRenderObjectWidget।
   - Square child হলে circle, wide/tall child হলে oval তৈরি হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. clipper default null।
   2. clipBehavior default Clip.antiAlias।
   3. child optional।
   4. clipper type CustomClipper<Rect>; এটি oval-এর bounding Rect নির্ধারণ করে।
   5. ClipOval child-এর layout size পরিবর্তন করে না; শুধু paint clip করে।
   6. CircleAvatar circular profile image-এর জন্য higher-level widget।
   7. Clip.antiAliasWithSaveLayer extra offscreen layer তৈরি করতে পারে।

📌 ClipOval বনাম ClipPath:
   - ClipOval oval/circle-এর জন্য specialized ও সহজ API।
   - ClipPath arbitrary Path geometry-এর জন্য।

📌 শেখার লক্ষ্য:
   - Oval ও circle clipping-এর পার্থক্য বোঝা।
   - CustomClipper<Rect> ব্যবহার করা।
   - Image/avatar clipping করা।
   - Clip behavior ও performance বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CLIPOVAL
================================================================================

📌 Constructor:

ClipOval({
  Key? key,
  CustomClipper<Rect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. clipper → CustomClipper<Rect>?
   - Default null।
   - Oval-এর bounding rectangle custom করে।
   - Returned Rect-এর মধ্যে inscribed oval তৈরি হয়।

3. clipBehavior → Clip
   - Default Clip.antiAlias।
   - Clipping edge behavior নির্ধারণ করে।

4. child → Widget?
   - Clip হওয়া child subtree।

================================================================================
🇧🇩 4.1 CLIPOVAL – IMPORTANT PROPERTIES
================================================================================

1. clipper → CustomClipper<Rect>?
   - Oval bounds নির্ধারণ করে।

2. clipBehavior → Clip
   - Clip.none, hardEdge, antiAlias বা antiAliasWithSaveLayer।

3. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 CUSTOMCLIPPER<RECT> – RELATED API
================================================================================

1. getClip(Size size) → Rect
   - Child size অনুযায়ী oval-এর bounding Rect তৈরি করে।

2. shouldReclip(covariant CustomClipper<Rect> oldClipper) → bool
   - নতুন clipper-এর configuration বদলেছে কি না জানায়।

3. getApproximateClipRect(Size size) → Rect
   - Semantics/accessibility-এর জন্য approximate clip bounds সরবরাহ করে।

📌 ClipOval Rect নেয় এবং ওই Rect-এর মধ্যে inscribed oval তৈরি করে; CustomClipper<Path>
   এখানে ব্যবহার হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ClipRect
   - Rectangular clipping।

2. ClipRRect
   - Rounded rectangle clipping।

3. ClipPath
   - Arbitrary Path clipping।

4. CustomClipper<Rect>
   - Oval-এর bounding Rect তৈরি করে।

5. CircleAvatar
   - Circular profile/avatar widget।

6. BorderRadius
   - Rounded rectangle corner geometry।

7. Path
   - Arbitrary custom geometry।

8. RenderClipOval
   - ClipOval-এর RenderObject implementation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circular image

ClipOval(
  child: Image.asset(
    'assets/images/profile.jpg',
    width: 120,
    height: 120,
    fit: BoxFit.cover,
  ),
);

📌 B. Oval container

ClipOval(
  child: Container(
    width: 240,
    height: 120,
    color: Colors.teal,
  ),
);

📌 C. Custom oval bounds

class InsetOvalClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(
      20,
      10,
      size.width - 40,
      size.height - 20,
    );
  }

  @override
  bool shouldReclip(covariant InsetOvalClipper oldClipper) => false;
}

📌 D. Compare with CircleAvatar
   - ClipOval arbitrary child-কে clip করে।
   - CircleAvatar avatar background/image/foreground support করে।

📌 E. Clip behavior
   - Clip.hardEdge, antiAlias ও antiAliasWithSaveLayer compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ClipOval
- RenderClipOval
- CustomClipper<Rect>
- Clip
- ClipRect
- ClipRRect
- ClipPath
- CircleAvatar
- Image
- BoxFit
- Rect
- Size

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the circular image example.
2. Change image width/height to make an oval.
3. Compare square and non-square child clipping.
4. Use a custom CustomClipper<Rect>.
5. Change clipBehavior.
6. Compare ClipOval with ClipRRect.
7. Compare ClipOval with CircleAvatar.
8. Clip a network image and an asset image.
9. Test different BoxFit values.
10. Build a responsive avatar list using ClipOval.

================================================================================
*/
