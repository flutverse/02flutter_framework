import 'package:material_ui/material_ui.dart';

void main() => runApp(const TransformFlipPracticeApp());

class TransformFlipPracticeApp extends StatelessWidget {
  const TransformFlipPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TransformFlipPage(),
    );
  }
}

class TransformFlipPage extends StatefulWidget {
  const TransformFlipPage({super.key});

  @override
  State<TransformFlipPage> createState() => _TransformFlipPageState();
}

class _TransformFlipPageState extends State<TransformFlipPage> {
  bool _flipX = false;
  bool _flipY = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform.flip Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.flip(
              flipX: _flipX,
              flipY: _flipY,
              transformHitTests: true,
              child: Container(
                width: 220,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_forward, color: Colors.white),
                    SizedBox(width: 12),
                    Text(
                      'Flip me',
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Flip horizontally (X)'),
              value: _flipX,
              onChanged: (value) => setState(() => _flipX = value),
            ),
            SwitchListTile(
              title: const Text('Flip vertically (Y)'),
              value: _flipY,
              onChanged: (value) => setState(() => _flipY = value),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Transform.flip() horizontal/vertical reflection matrix তৈরি করে।
2. flipX true হলে X axis-এ mirror হয়।
3. flipY true হলে Y axis-এ mirror হয়।
4. দুইটি true হলে 180-degree rotation-এর সমতুল্য reflection হয়।
5. origin null হলে child-এর center point-এ flip হয়।
6. transformHitTests true হলে transformed visual position অনুযায়ী hit testing হয়।
7. SwitchListTile state update করে flipX/flipY পরিবর্তন করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM.FLIP
================================================================================

📌 Transform.flip কী?
   - Child widget-কে horizontal/vertical axis-এ mirror করে।
   - এটি Transform-এর named constructor; আলাদা widget class নয়।
   - Matrix4.diagonal3Values() দিয়ে -1/1 scale matrix তৈরি করে।

📌 Important behavior:
   1. flipX default false।
   2. flipY default false।
   3. flipX true হলে child horizontal direction-এ mirror হয়।
   4. flipY true হলে child vertical direction-এ mirror হয়।
   5. দুইটি true হলে 180-degree rotation-এর সমতুল্য result।
   6. origin optional Offset; default null হলে child center pivot।
   7. transformHitTests default true।
   8. filterQuality default null।
   9. Layout size বদলায় না; paint output mirror হয়।
   10. Direction-aware icon mirroring-এর জন্য Icon matchTextDirection property-ও বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - Horizontal/vertical flip বোঝা।
   - flipX ও flipY-এর সমন্বয় বোঝা।
   - origin ও hit testing বোঝা।
   - Transform.flip ও Matrix4 scale(-1) তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM.FLIP
================================================================================

Transform.flip({
  Key? key,
  bool flipX = false,
  bool flipY = false,
  Offset? origin,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. flipX → bool
   - Default false।
   - Horizontal reflection enable করে।

2. flipY → bool
   - Default false।
   - Vertical reflection enable করে।

3. origin → Offset?
   - Default null।
   - Flip transform-এর local origin offset।
   - null হলে center point pivot হিসেবে ব্যবহৃত হয়।

4. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate অনুসরণ করবে কি না।

5. filterQuality → FilterQuality?
   - Default null।
   - Transformed child image sampling quality।

6. child → Widget?
   - Flip হওয়া child subtree।

📌 Transform.flip internally alignment: Alignment.center ব্যবহার করে।
📌 এই constructor-এ alignment parameter নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - General matrix transformation widget।

2. Matrix4.diagonal3Values()
   - X/Y/Z diagonal scale matrix তৈরি করে।

3. Transform.scale
   - Scale-based transformation।

4. Transform.rotate
   - Rotation transformation।

5. Transform.translate
   - Translation transformation।

6. Icon
   - Icon widget; matchTextDirection supported icons mirror করতে পারে।

7. Alignment
   - General Transform pivot alignment।

8. Offset
   - Transform origin coordinate।

9. RenderTransform
   - Transform-এর RenderObject implementation।

10. FilterQuality
    - Transformed image sampling quality।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Horizontal flip

Transform.flip(
  flipX: true,
  child: const Text('Mirror horizontally'),
);

📌 B. Vertical flip

Transform.flip(
  flipY: true,
  child: const FlutterLogo(size: 100),
);

📌 C. Flip both axes

Transform.flip(
  flipX: true,
  flipY: true,
  child: const FlutterLogo(size: 100),
);

📌 D. Custom origin

Transform.flip(
  flipX: true,
  origin: const Offset(20, 0),
  child: const FlutterLogo(size: 100),
);

📌 E. Compare with Matrix4

Transform(
  transform: Matrix4.diagonal3Values(-1, 1, 1),
  child: const FlutterLogo(size: 100),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform.flip
- Transform
- Matrix4
- RenderTransform
- Offset
- Alignment
- Icon
- FlutterLogo
- FilterQuality
- GestureDetector

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and toggle flipX.
2. Toggle flipY.
3. Enable both axes and compare with 180-degree rotation.
4. Change origin Offset.
5. Compare Transform.flip with Matrix4.diagonal3Values(-1, 1, 1).
6. Compare flipX with an icon's matchTextDirection.
7. Toggle transformHitTests and test interaction.
8. Compare with Transform.scale(scaleX: -1).
9. Observe layout size before and after flip.
10. Explain why flip changes paint output but not layout size.

================================================================================
*/
