import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: InkPracticePage(),
    );
  }
}

class InkPracticePage extends StatelessWidget {
  const InkPracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ink Widget Practice')),
      body: Center(
        child: Material(
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: Ink(
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            width: 240,
            height: 120,
            child: InkWell(
              onTap: () => debugPrint('Material ink surface tapped'),
              borderRadius: BorderRadius.circular(16),
              child: const Center(
                child: Text('Tap to see the ink splash'),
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

1. Material ancestor ink painting surface সরবরাহ করে।
2. Ink decoration-কে Material surface-এ paint করে।
3. InkWell tap interaction ও splash feature তৈরি করে।
4. InkWell splash Ink decoration-এর উপরে visible থাকে।
5. Material.clipBehavior ও borderRadius surface/ink clipping নিয়ন্ত্রণ করে।
6. Ink নিজে gesture detect করে না; InkWell/InkResponse interaction দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INK
================================================================================

📌 Ink কী?
   - Material widget-এর surface-এ Decoration paint করে।
   - InkWell/InkResponse splash decoration-এর উপরে render হতে দেয়।
   - এটি StatefulWidget; InkDecoration feature lifecycle manage করে।

📌 Important behavior:
   1. Material ancestor প্রয়োজন।
   2. color অথবা decoration—দুটো একসঙ্গে দেওয়া যাবে না।
   3. width/height child ও padding-সহ total size নির্ধারণ করে।
   4. padding child-এর চারপাশে inner spacing দেয়।
   5. Ink gesture detector নয়; interaction-এর জন্য InkWell/InkResponse প্রয়োজন।
   6. Opaque Container/DecoratedBox InkWell-এর উপরে paint হলে splash ঢাকা পড়তে পারে।
   7. Ink decoration Material surface-এ paint হওয়ায় splash decoration-এর উপরে দেখা যায়।
   8. Ink widget-এর position Material-এর lifetime-এ পরিবর্তন হলে LayoutChangedNotification
      প্রয়োজন হতে পারে।
   9. ListView/scrollable widgets এই notification স্বয়ংক্রিয়ভাবে dispatch করে।
   10. একই Material-এ overlapping Ink decoration-এর paint order guaranteed নয়।

📌 শেখার লক্ষ্য:
   - Ink ও Material-এর relationship বোঝা।
   - InkWell splash visibility সমস্যা সমাধান করা।
   - Ink এবং Ink.image constructors ব্যবহার করা।
   - Ink বনাম Container-এর পার্থক্য বোঝা।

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
   - Default null।
   - Child-এর চারপাশে inner padding।

3. color → Color?
   - Default null।
   - Shorthand for BoxDecoration(color: color)।
   - decoration-এর সঙ্গে একসঙ্গে দেওয়া যাবে না।

4. decoration → Decoration?
   - Default null।
   - Material surface-এ paint হওয়া decoration।

5. width → double?
   - Default null।
   - Decoration ও child-এর width; padding included।

6. height → double?
   - Default null।
   - Decoration ও child-এর height; padding included।

7. child → Widget?
   - Ink-এর child subtree।

📌 Ink-এর constructor-এ margin, transform বা transformAlignment parameter নেই।

================================================================================
🇧🇩 4.1 INK.IMAGE – NAMED CONSTRUCTOR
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
   - Required।
   - Material surface-এ paint হওয়া image provider।

2. onImageError → ImageErrorListener?
   - Image load/decode failure callback।

3. colorFilter → ColorFilter?
   - Image paint-এর আগে color filter apply করে।

4. fit → BoxFit?
   - Image কীভাবে box-এর মধ্যে fit/crop হবে।

5. alignment → AlignmentGeometry
   - Default Alignment.center।
   - Image alignment নির্ধারণ করে।

6. centerSlice → Rect?
   - Nine-patch image scaling-এর center region।

7. repeat → ImageRepeat
   - Default ImageRepeat.noRepeat।

8. matchTextDirection → bool
   - Default false।
   - TextDirection অনুযায়ী image horizontally flip করবে কি না।

9. width/height → double?
   - Image decoration ও child-এর dimensions।

10. child → Widget?
    - Image-এর উপর paint হওয়া child; যেমন InkWell।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Material
   - Ink paint করার surface ও MaterialInkController দেয়।

2. InkDecoration
   - Material surface-এ Decoration paint করে।

3. InkWell
   - Rectangular ink splash/highlight interaction।

4. InkResponse
   - Flexible ink splash/highlight interaction।

5. MaterialInkController
   - Material-এর InkFeature list manage করে।

6. InkFeature
   - Material surface-এ visual reaction feature-এর base class।

7. Decoration
   - Decoration abstraction।

8. DecorationImage
   - Ink.image-এর image decoration configuration।

9. ColorFilter
   - Ink.image-এর image color filtering।

10. ImageProvider
    - Image source provider।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Ink with color

Material(
  child: Ink(
    color: Colors.teal,
    child: InkWell(
      onTap: () {},
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Tap surface'),
      ),
    ),
  ),
);

📌 B. Ink with BoxDecoration

Material(
  borderRadius: BorderRadius.circular(16),
  clipBehavior: Clip.antiAlias,
  child: Ink(
    decoration: BoxDecoration(
      color: Colors.teal,
      borderRadius: BorderRadius.circular(16),
    ),
    child: InkWell(
      onTap: () {},
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Decorated ink'),
      ),
    ),
  ),
);

📌 C. Ink.image

Ink.image(
  image: const AssetImage('assets/images/photo.jpg'),
  fit: BoxFit.cover,
  width: 300,
  height: 180,
  child: InkWell(
    onTap: () {},
    child: const Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Text('Image action'),
      ),
    ),
  ),
);

📌 D. Ink versus Container
   - Container/DecoratedBox নিজে paint করে।
   - Ink Material surface-এ decoration paint করে।
   - InkWell-এর splash opaque Container দ্বারা ঢেকে গেলে Ink ব্যবহার করো।

📌 E. Clipping
   - ClipRRect সরাসরি Ink-এর বাইরে দিলে Material নিজে clip করছে কি না নিশ্চিত করো।
   - প্রয়োজনে clipped Material ancestor তৈরি করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Ink
- InkDecoration
- Material
- MaterialInkController
- InkFeature
- InkWell
- InkResponse
- Decoration
- DecorationImage
- ColorFilter
- ImageProvider

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and tap the Ink surface.
2. Remove the Material ancestor and observe the result.
3. Replace decoration with color.
4. Try to provide color and decoration together; observe the assertion.
5. Add borderRadius and clipBehavior to Material.
6. Use Ink.image with an image asset.
7. Place InkWell inside Ink.image.
8. Compare Ink with Container and DecoratedBox.
9. Test Ink inside ListView.
10. Explain why InkWell splash can be hidden by an opaque Container.

================================================================================
*/
