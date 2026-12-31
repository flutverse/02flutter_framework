import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ClipRRectPracticeApp());

class ClipRRectPracticeApp extends StatelessWidget {
  const ClipRRectPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ClipRRect Practice')),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
              width: 240,
              height: 160,
              fit: BoxFit.cover,
            ),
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

1. ClipRRect একটি SingleChildRenderObjectWidget।
2. borderRadius চারটি corner-এর rounded radius নির্ধারণ করে।
3. clipBehavior: Clip.antiAlias rounded edge smooth করে।
4. Image.network child হিসেবে render হয়।
5. width/height ClipRRect-এর child bounds নির্ধারণ করে।
6. fit: BoxFit.cover image-কে bounds পূর্ণ করার মতো scale/crop করে।
7. clipper non-null হলে borderRadius উপেক্ষিত হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CLIPRRECT
================================================================================

📌 ClipRRect কী?
   - Child widget-কে rounded rectangle region-এ clip করে।
   - এটি SingleChildRenderObjectWidget।
   - Default clip shape child/layout bounds অনুযায়ী rounded rectangle।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. borderRadius default BorderRadius.zero।
   2. clipper default null।
   3. clipBehavior default Clip.antiAlias।
   4. child optional।
   5. clipper non-null হলে borderRadius ignored হয়।
   6. ClipRRect child-এর layout size পরিবর্তন করে না; শুধু paint clip করে।
   7. ClipRRect ও child-এর bounds mismatch হলে corner clipping অপ্রত্যাশিত দেখাতে পারে।
   8. Clip.antiAliasWithSaveLayer extra offscreen layer তৈরি করতে পারে; সাধারণত expensive।

📌 BorderRadiusGeometry:
   - BorderRadius physical left/right corner configure করে।
   - BorderRadiusDirectional logical start/end corner configure করে।

📌 শেখার লক্ষ্য:
   - Rounded rectangle clipping বোঝা।
   - BorderRadius ও BorderRadiusDirectional ব্যবহার করা।
   - CustomClipper<RRect> implement করা।
   - Image/card/avatar clipping করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CLIPRRECT
================================================================================

📌 Constructor:

ClipRRect({
  Key? key,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
  CustomClipper<RRect>? clipper,
  Clip clipBehavior = Clip.antiAlias,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. borderRadius → BorderRadiusGeometry
   - Default BorderRadius.zero।
   - Rounded corner geometry নির্ধারণ করে।
   - BorderRadius অথবা BorderRadiusDirectional ব্যবহার করা যায়।

3. clipper → CustomClipper<RRect>?
   - Default null।
   - Custom rounded rectangle clip geometry তৈরি করে।
   - non-null হলে borderRadius উপেক্ষিত হয়।

4. clipBehavior → Clip
   - Default Clip.antiAlias।
   - Clip edge rendering behavior নির্ধারণ করে।
   - Clip.none দিলে clipping হয় না।

5. child → Widget?
   - Clip হওয়া child subtree।

================================================================================
🇧🇩 4.1 CLIPRRECT – IMPORTANT PROPERTIES
================================================================================

1. borderRadius → BorderRadiusGeometry
   - Rounded corners-এর radius।

2. clipper → CustomClipper<RRect>?
   - Custom RRect clipping geometry।

3. clipBehavior → Clip
   - Clipping behavior।

4. child → Widget?
   - Child widget subtree।

================================================================================
🇧🇩 4.2 CUSTOMCLIPPER<RRECT> – RELATED API
================================================================================

📌 CustomClipper<RRect> abstract class:

1. getClip(Size size) → RRect
   - Child size অনুযায়ী rounded rectangle clip geometry তৈরি করে।

2. shouldReclip(covariant CustomClipper<RRect> oldClipper) → bool
   - নতুন clipper-এর configuration পুরোনো clipper থেকে আলাদা কি না জানায়।

3. getApproximateClipRect(Size size) → Rect
   - Accessibility/semantics-এর জন্য approximate clip bounds সরবরাহ করে।
   - প্রয়োজন হলে override করা যায়।

📌 clipper দেওয়া হলে ClipRRect.borderRadius ব্যবহার হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ClipRect
   - Rectangular clipping।

2. ClipOval
   - Oval/circle clipping।

3. ClipPath
   - Arbitrary Path clipping।

4. ClipRSuperellipse
   - Smooth rounded superellipse clipping।

5. CustomClipper<RRect>
   - Custom rounded rectangle geometry তৈরি করে।

6. BorderRadius
   - Physical corner radius।

7. BorderRadiusDirectional
   - Direction-aware corner radius।

8. RRect
   - Rounded rectangle geometry।

9. RenderClipRRect
   - ClipRRect-এর RenderObject implementation।

10. Clip
    - Clipping behavior enum।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Different corner radius

ClipRRect(
  borderRadius: const BorderRadius.only(
    topLeft: Radius.circular(24),
    bottomRight: Radius.circular(24),
  ),
  child: const ColoredBox(
    color: Colors.teal,
    child: SizedBox(width: 200, height: 120),
  ),
);

📌 B. Directional radius

ClipRRect(
  borderRadius: const BorderRadiusDirectional.only(
    topStart: Radius.circular(24),
    bottomEnd: Radius.circular(24),
  ),
  child: const SizedBox(width: 200, height: 120),
);

📌 C. Custom RRect clipper

class InsetRRectClipper extends CustomClipper<RRect> {
  @override
  RRect getClip(Size size) {
    return RRect.fromRectAndRadius(
      Rect.fromLTWH(16, 16, size.width - 32, size.height - 32),
      const Radius.circular(20),
    );
  }

  @override
  bool shouldReclip(covariant InsetRRectClipper oldClipper) => false;
}

📌 D. Clip behavior
   - Clip.hardEdge, Clip.antiAlias ও Clip.antiAliasWithSaveLayer compare করো।

📌 E. Image clipping
   - Image.network/Image.asset-এর সঙ্গে ClipRRect ব্যবহার করো।
   - ClipRRect ও Image-এর bounds match রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ClipRRect
- RenderClipRRect
- BorderRadius
- BorderRadiusDirectional
- BorderRadiusGeometry
- RRect
- CustomClipper<RRect>
- Clip
- ClipRect
- ClipOval
- ClipPath
- ClipRSuperellipse
- Image
- BoxFit

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the image clipping example.
2. Change borderRadius to 8, 20 and 40.
3. Use different radius values for each corner.
4. Use BorderRadiusDirectional in RTL layout.
5. Compare Clip.hardEdge and Clip.antiAlias.
6. Create a CustomClipper<RRect>.
7. Compare custom clipper with borderRadius.
8. Test child and ClipRRect with mismatched sizes.
9. Clip a profile image and a card.
10. Compare ClipRRect and ClipRSuperellipse.

================================================================================
*/
