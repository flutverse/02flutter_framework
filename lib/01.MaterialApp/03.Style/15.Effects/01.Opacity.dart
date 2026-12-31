import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OpacityPracticeApp());

class OpacityPracticeApp extends StatelessWidget {
  const OpacityPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: OpacityPracticePage(),
    );
  }
}

class OpacityPracticePage extends StatefulWidget {
  const OpacityPracticePage({super.key});

  @override
  State<OpacityPracticePage> createState() => _OpacityPracticePageState();
}

class _OpacityPracticePageState extends State<OpacityPracticePage> {
  double _opacity = 0.6;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Opacity Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Opacity(
              opacity: _opacity,
              alwaysIncludeSemantics: true,
              child: Container(
                width: 220,
                height: 120,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  'Opacity',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Opacity: ${_opacity.toStringAsFixed(2)}'),
            Slider(
              value: _opacity,
              min: 0,
              max: 1,
              onChanged: (value) {
                setState(() => _opacity = value);
              },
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

1. Opacity একটি SingleChildRenderObjectWidget।
2. opacity property 0.0 থেকে 1.0 পর্যন্ত transparency নির্ধারণ করে।
3. 0.0 হলে child fully transparent; 1.0 হলে fully opaque।
4. Slider setState() দিয়ে opacity update করে।
5. alwaysIncludeSemantics true হলে opacity zero হলেও child semantics tree-তে থাকে।
6. Opacity visual transparency দেয়; এটি নিজে child-এর hit testing বন্ধ করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – OPACITY
================================================================================

📌 Opacity কী?
   - Child widget subtree-এর visual opacity/transparency নিয়ন্ত্রণ করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderOpacity।

📌 Opacity values:
   - 0.0: সম্পূর্ণ transparent।
   - 0.5: 50% opacity।
   - 1.0: সম্পূর্ণ opaque।

📌 Important behavior:
   1. opacity required; default value নেই।
   2. Valid range 0.0–1.0।
   3. alwaysIncludeSemantics default false।
   4. opacity 0.0 হলে child paint হয় না।
   5. opacity 0.0 হলেও child hit testing চালু থাকতে পারে।
   6. IgnorePointer ব্যবহার করে interaction বন্ধ করা যায়।
   7. Opacity 0.0/1.0 special-case optimize হতে পারে; intermediate opacity-তে offscreen buffer
      দরকার হতে পারে।
   8. শুধু একটি Color-এর transparency দরকার হলে Color.withValues(alpha: ...) বেশি efficient।
   9. Fade animation-এর জন্য AnimatedOpacity ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - Opacity value ও visual result বোঝা।
   - Semantics ও hit testing-এর প্রভাব বোঝা।
   - Opacity ও AnimatedOpacity-এর পার্থক্য বোঝা।
   - Performance impact বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OPACITY
================================================================================

📌 Constructor:

const Opacity({
  Key? key,
  required double opacity,
  bool alwaysIncludeSemantics = false,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. opacity → double
   - Required।
   - 0.0 থেকে 1.0 range-এ visual opacity নির্ধারণ করে।

3. alwaysIncludeSemantics → bool
   - Default false।
   - opacity 0.0 হলেও child-এর semantics information tree-তে রাখে।

4. child → Widget?
   - Opacity apply হওয়া child subtree।

================================================================================
🇧🇩 4.1 OPACITY – IMPORTANT PROPERTIES
================================================================================

1. opacity → double
   - Current opacity value।

2. alwaysIncludeSemantics → bool
   - Opacity zero হলেও semantics include করবে কি না।

3. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 RELATED WIDGETS – ANIMATEDOPACITY / IGNOREPOINTER
================================================================================

📌 A. AnimatedOpacity

AnimatedOpacity({
  Key? key,
  required double opacity,
  Curve curve = Curves.linear,
  required Duration duration,
  VoidCallback? onEnd,
  bool alwaysIncludeSemantics = false,
  Widget? child,
})

   - Opacity value পরিবর্তনে implicit animation চালায়।

📌 B. IgnorePointer

IgnorePointer({
  Key? key,
  bool ignoring = true,
  Widget? child,
})

   - Child-এর pointer hit testing ignore করে।
   - পুরোনো ignoringSemantics parameter Flutter 3.50 থেকে removed; semantics বাদ দিতে
     ExcludeSemantics ব্যবহার করো।
   - Opacity 0.0 হলেই interaction বন্ধ হয় না; প্রয়োজন হলে IgnorePointer ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderOpacity
   - Opacity-এর RenderObject implementation।

2. AnimatedOpacity
   - Opacity implicit animation।

3. FadeTransition
   - Animation<double> দিয়ে opacity control করে।

4. IgnorePointer
   - Pointer hit testing বন্ধ করে।

5. Visibility
   - Child visibility/layout behavior control করে।

6. Offstage
   - Child layout করে কিন্তু paint/hit test/space behavior আলাদা।

7. Color.withValues()
   - Color-এর alpha channel পরিবর্তন করে।

8. RepaintBoundary
   - Repaint isolation boundary তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fully transparent

Opacity(
  opacity: 0,
  child: const Text('Invisible'),
);

📌 B. Fully opaque

Opacity(
  opacity: 1,
  child: const Text('Visible'),
);

📌 C. Ignore interaction when invisible

IgnorePointer(
  ignoring: _opacity == 0,
  child: Opacity(
    opacity: _opacity,
    child: const MyButton(),
  ),
);

📌 D. Animate opacity

AnimatedOpacity(
  opacity: isVisible ? 1 : 0,
  duration: const Duration(milliseconds: 300),
  child: const MyContent(),
);

📌 E. Single color transparency

Container(
  color: Colors.teal.withValues(alpha: 0.4),
);

📌 F. Performance
   - Large subtree-তে intermediate opacity layer expensive হতে পারে।
   - শুধু color alpha change সম্ভব হলে পুরো subtree Opacity wrap করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Opacity
- RenderOpacity
- AnimatedOpacity
- FadeTransition
- IgnorePointer
- Visibility
- Offstage
- Color
- Color.withValues()
- RepaintBoundary

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change opacity using Slider.
2. Compare 0.0, 0.5 and 1.0.
3. Test hit testing when opacity is zero.
4. Compare alwaysIncludeSemantics true and false.
5. Combine Opacity with IgnorePointer.
6. Replace Opacity with AnimatedOpacity.
7. Compare Opacity and Color.withValues(alpha:).
8. Profile a large subtree with intermediate opacity.
9. Build a fade-in/fade-out card.
10. Explain the difference between visual transparency and visibility.

================================================================================
*/
