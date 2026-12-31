import 'package:material_ui/material_ui.dart';

void main() => runApp(const TransformScalePracticeApp());

class TransformScalePracticeApp extends StatelessWidget {
  const TransformScalePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TransformScalePage(),
    );
  }
}

class TransformScalePage extends StatefulWidget {
  const TransformScalePage({super.key});

  @override
  State<TransformScalePage> createState() => _TransformScalePageState();
}

class _TransformScalePageState extends State<TransformScalePage> {
  double _scaleX = 1;
  double _scaleY = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform.scale Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scaleX: _scaleX,
              scaleY: _scaleY,
              alignment: Alignment.center,
              child: Container(
                width: 150,
                height: 90,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  'Scale',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text('scaleX: ${_scaleX.toStringAsFixed(2)}'),
            Slider(
              value: _scaleX,
              min: 0.3,
              max: 2,
              onChanged: (value) => setState(() => _scaleX = value),
            ),
            Text('scaleY: ${_scaleY.toStringAsFixed(2)}'),
            Slider(
              value: _scaleY,
              min: 0.3,
              max: 2,
              onChanged: (value) => setState(() => _scaleY = value),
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

1. Transform.scale convenience constructor scale matrix তৈরি করে।
2. scaleX horizontal direction-এর scale factor।
3. scaleY vertical direction-এর scale factor।
4. alignment center scale pivot নির্ধারণ করে।
5. Slider দুটো X/Y scale independently update করে।
6. Transform visual size বদলায়; original layout footprint অপরিবর্তিত থাকে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM.SCALE
================================================================================

📌 Transform.scale কী?
   - Transform-এর named constructor, যা child-কে X/Y axis-এ scale করে।
   - Uniform scale বা non-uniform scale করা যায়।
   - এটি আলাদা Widget class নয়; Transform widget-এর constructor।

📌 Important behavior:
   1. scale, scaleX, scaleY-এর মধ্যে অন্তত একটি non-null হতে হবে।
   2. scale non-null হলে scaleX ও scaleY অবশ্যই null রাখতে হবে।
   3. scale দিলে X/Y দুটো axis-এ একই factor apply হয়।
   4. scale null হলে scaleX ও scaleY আলাদা factor দেয়; unspecified axis-এর factor 1.0।
   5. Alignment default center।
   6. origin optional local offset।
   7. transformHitTests default true।
   8. Scale layout size বদলায় না; paint output scale হয়।
   9. 1.0 মানে original size; 0.0 মানে zero scale; negative factor flip-ও করতে পারে।
   10. Layout space reserve করতে SizedBox/constraints ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Uniform/non-uniform scale বোঝা।
   - scale, scaleX, scaleY-এর precedence বোঝা।
   - alignment/origin pivot control করা।
   - Paint size ও layout size আলাদা বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM.SCALE
================================================================================

Transform.scale({
  Key? key,
  double? scale,
  double? scaleX,
  double? scaleY,
  Offset? origin,
  AlignmentGeometry alignment = Alignment.center,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. scale → double?
   - Default null।
   - Uniform X/Y scale factor।

2. scaleX → double?
   - Default null; effective default 1.0।
   - Horizontal scale factor।

3. scaleY → double?
   - Default null; effective default 1.0।
   - Vertical scale factor।

4. origin → Offset?
   - Default null।
   - Local coordinate pivot offset।

5. alignment → AlignmentGeometry
   - Default Alignment.center।
   - Child bounds-এর relative scale pivot।

6. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate follow করবে কি না।

7. filterQuality → FilterQuality?
   - Default null।
   - Transformed child image sampling quality।

8. child → Widget?
   - Scale হওয়া child subtree।

📌 Parameter constraints:
   - scale, scaleX, scaleY-এর মধ্যে অন্তত একটি non-null হতে হবে।
   - scale non-null হলে scaleX ও scaleY null থাকতে হবে; একসঙ্গে দিলে assertion হয়।
   - scale null হলে scaleX/scaleY independent; unspecified axis 1.0।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - General Matrix4 transform widget।

2. Matrix4
   - Scale matrix representation।

3. AlignmentGeometry
   - Scale pivot alignment।

4. Offset
   - Pivot origin offset।

5. RotatedBox
   - Layout-time quarter-turn rotation।

6. FractionallySizedBox
   - Parent constraints অনুযায়ী layout size change করে।

7. SizedBox
   - Explicit layout dimensions।

8. RenderTransform
   - Transform render implementation।

9. FilterQuality
   - Transformed image sampling quality।

10. GestureDetector
    - Transformed hit testing পরীক্ষা করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Uniform scale

Transform.scale(
  scale: 1.4,
  child: const FlutterLogo(size: 100),
);

📌 B. Non-uniform scale

Transform.scale(
  scaleX: 1.5,
  scaleY: 0.7,
  child: const FlutterLogo(size: 100),
);

📌 C. Scale around top-left

Transform.scale(
  scale: 1.4,
  alignment: Alignment.topLeft,
  child: const FlutterLogo(size: 100),
);

📌 D. Negative scale

Transform.scale(
  scaleX: -1,
  child: const FlutterLogo(size: 100),
);

📌 E. Compare layout footprint
   - Transform.scale ও SizedBox-এর child size compare করো।
   - Visual scale হলেও parent-এর layout footprint বদলায় না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform
- Matrix4
- RenderTransform
- Alignment
- AlignmentGeometry
- Offset
- SizedBox
- FractionallySizedBox
- RotatedBox
- FilterQuality

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change scaleX.
2. Change scaleY independently.
3. Use scale: 1.5 and compare with scaleX/scaleY.
4. Set scaleX to -1 and observe horizontal flip.
5. Set scaleY to -1 and observe vertical flip.
6. Change alignment to topLeft and bottomRight.
7. Add origin and compare pivot behavior.
8. Compare transformHitTests true/false.
9. Compare Transform.scale with SizedBox dimensions.
10. Explain why scale does not change layout constraints.

================================================================================
*/
