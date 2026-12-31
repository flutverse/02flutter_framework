import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const InkPracticeApp());

class InkPracticeApp extends StatelessWidget {
  const InkPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Ink Widget Practice')),
        body: Center(
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(16),
                child: const SizedBox(
                  width: 220,
                  height: 110,
                  child: Center(child: Text('Tap to see ink splash')),
                ),
              ),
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

1. Material ancestor ink features-এর painting surface সরবরাহ করে।
2. Ink decoration সরাসরি Material-এর উপর paint করে।
3. InkWell tap হলে splash/highlight একই Material surface-এ paint করে।
4. InkWell-এর splash opaque Container-এর নিচে ঢাকা পড়ে না, কারণ Ink decoration Material-এর
   ink layer-এ paint হয়।
5. Material.clipBehavior rounded shape-এর বাইরে decoration ও splash clip করে।
6. Ink নিজে gesture detect করে না; InkWell interaction handle করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INK
================================================================================

📌 Ink কী?
   - Material widget-এর উপর Decoration বা Image paint করার convenience widget।
   - InkWell/InkResponse splash যেন opaque decoration-এর উপর visible থাকে তা নিশ্চিত করে।
   - এটি StatefulWidget।

📌 কেন Ink দরকার?
   - Container/DecoratedBox নিজের child layer-এ opaque decoration paint করে।
   - Material-এর ink splash Material surface-এ paint হয়।
   - Opaque decoration splash-এর উপর paint হলে splash ঢেকে যেতে পারে।
   - Ink decoration Material surface-এ paint হওয়ায় splash তার উপরে visible থাকে।

📌 Important behavior:
   1. Material ancestor প্রয়োজন।
   2. decoration ও color একসঙ্গে দেওয়া উচিত নয়; একই decoration source-এর বিকল্প।
   3. Ink নিজে tap/gesture handle করে না।
   4. InkWell/InkResponse interaction যোগ করে।
   5. Ink position Material-এর lifetime-এ change করা উচিত নয়, যদি না প্রতিটি frame-এ
      LayoutChangedNotification dispatch হয়।
   6. ListView/scrolling widgets এই notification স্বয়ংক্রিয়ভাবে dispatch করে।
   7. SlideTransition-এর মতো animated movement-এর ক্ষেত্রে extra handling দরকার হতে পারে।
   8. একই Material-এ একই জায়গায় একাধিক Ink থাকলে paint order নির্ভরযোগ্য নাও হতে পারে।

📌 শেখার লক্ষ্য:
   - Material-এর উপর Ink decoration paint করা।
   - InkWell splash visible রাখা।
   - Ink.image() দিয়ে image paint করা।
   - Clipping ও position limitation বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INK
================================================================================

📌 Constructor:

Ink({
  Key? key,
  EdgeInsetsGeometry? padding,
  Color? color,
  Decoration? decoration,
  double? width,
  double? height,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. padding → EdgeInsetsGeometry?
   - Child-এর চারপাশে inner padding।

3. color → Color?
   - Simple solid ink color।
   - decoration দেওয়া হলে color দেওয়া যাবে না।

4. decoration → Decoration?
   - Material surface-এ paint হওয়া Decoration।

5. width → double?
   - Ink decoration ও child-এর width।

6. height → double?
   - Ink decoration ও child-এর height।

7. child → Widget?
   - Ink decoration-এর উপর থাকা child subtree।

================================================================================
🇧🇩 4.1 INK.IMAGE – IMAGE CONSTRUCTOR
================================================================================

Ink.image({
  Key? key,
  EdgeInsetsGeometry? padding,
  required ImageProvider<Object> image,
  ImageErrorListener? onImageError,
  ColorFilter? colorFilter,
  BoxFit? fit,
  AlignmentGeometry alignment = Alignment.center,
  Rect? centerSlice,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  bool matchTextDirection = false,
  double? width,
  double? height,
  Widget? child,
})

1. image → ImageProvider<Object>
   - Required image provider।

2. onImageError → ImageErrorListener?
   - Image loading error callback।

3. colorFilter → ColorFilter?
   - Image-এর উপর color filter।

4. fit → BoxFit?
   - Image scaling/cropping behavior।

5. alignment → AlignmentGeometry
   - Default Alignment.center।

6. centerSlice → Rect?
   - Nine-patch scaling region।

7. repeat → ImageRepeat
   - Default ImageRepeat.noRepeat।

8. matchTextDirection → bool
   - Default false।
   - RTL/LTR direction অনুযায়ী image mirror করবে কি না।

9. width/height → double?
   - Image ও child-এর preferred dimensions।

10. child → Widget?
    - Image-এর উপর paint হওয়া child subtree; InkWell এখানে রাখা যায়।

================================================================================
🇧🇩 4.2 INK – IMPORTANT PROPERTIES AND STATE
================================================================================

1. decoration → Decoration?
   - Material surface-এ paint হওয়া decoration।

2. padding → EdgeInsetsGeometry?
   - Child padding।

3. width → double?
   - Preferred width।

4. height → double?
   - Preferred height।

5. child → Widget?
   - Child subtree।

6. createState() → State<Ink>
   - Ink একটি StatefulWidget; state Material ink feature registration/lifecycle manage করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Material
   - Ink-এর painting surface সরবরাহ করে।

2. InkWell
   - Tap/hover/focus interaction ও splash/highlight তৈরি করে।

3. InkResponse
   - Flexible ink interaction ও splash তৈরি করে।

4. InkDecoration
   - Ink-এর decoration painting feature।

5. InkFeature
   - Material surface-এ ink effect-এর base class।

6. MaterialInkController
   - Material ink features manage করে।

7. Decoration
   - BoxDecoration/ShapeDecoration-এর base class।

8. LayoutChangedNotification
   - Moving Ink position update signal করে।

9. ImageProvider
   - Image source provider।

10. ColorFilter
    - Ink.image image color transform করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Solid color Ink

Material(
  child: Ink(
    color: Colors.teal,
    child: InkWell(
      onTap: () {},
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Tap'),
      ),
    ),
  ),
);

📌 B. Decoration Ink

Material(
  child: Ink(
    decoration: BoxDecoration(
      color: Colors.deepPurple,
      borderRadius: BorderRadius.circular(16),
    ),
    child: InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: const SizedBox(
        width: 200,
        height: 100,
        child: Center(child: Text('Decorated Ink')),
      ),
    ),
  ),
);

📌 C. Image Ink

Material(
  child: Ink.image(
    image: const AssetImage('assets/images/photo.jpg'),
    fit: BoxFit.cover,
    child: InkWell(
      onTap: () {},
      child: const SizedBox(
        width: 240,
        height: 140,
      ),
    ),
  ),
);

📌 D. Clip Ink
   - Material-এ clipBehavior set করো।
   - শুধু Ink widget বাইরে ClipRRect wrap করলে Material surface-এর paint clip নাও হতে পারে।

📌 E. Animated position
   - Ink position Material-এর relative to stable রাখো।
   - Animated movement হলে LayoutChangedNotification requirement বিবেচনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Ink
- Ink.image
- Material
- MaterialInkController
- InkDecoration
- InkFeature
- InkWell
- InkResponse
- LayoutChangedNotification
- Decoration
- ImageProvider
- ColorFilter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and tap the Ink surface.
2. Replace decoration with a solid color.
3. Add a BoxDecoration with rounded corners.
4. Compare Ink and Container around InkWell.
5. Use Ink.image() with an asset image.
6. Add an InkWell child to Ink.image().
7. Clip Ink using Material.clipBehavior.
8. Move Ink inside a scrolling ListView.
9. Observe Ink position during an animated transition.
10. Build an image card with visible ripple feedback.

================================================================================
*/
