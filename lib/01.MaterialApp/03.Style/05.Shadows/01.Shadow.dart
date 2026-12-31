import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShadowPracticeApp());

class ShadowPracticeApp extends StatelessWidget {
  const ShadowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Shadow Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Text Shadow',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.teal,
                      blurRadius: 8,
                      offset: Offset(3, 3),
                    ),
                    Shadow(
                      color: Colors.teal,
                      blurRadius: 16,
                      offset: Offset(-2, -2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: const RoundedRectangleBorder(),
                  shadows: const [
                    BoxShadow(
                      color: Colors.black38,
                      blurRadius: 10,
                      offset: Offset(4, 6),
                    ),
                  ],
                ),
                child: const SizedBox(
                  width: 220,
                  height: 100,
                  child: Center(child: Text('BoxShadow')),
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

1. Shadow একটি single shadow-এর color, offset ও blurRadius describe করে।
2. TextStyle.shadows List<Shadow> গ্রহণ করে।
3. একাধিক Shadow sequentially composite হয়; list-এর order গুরুত্বপূর্ণ।
4. BoxShadow Shadow class extend করে এবং spreadRadius/blurStyle যোগ করে।
5. BoxDecoration ও ShapeDecoration-এর shadows property List<BoxShadow> গ্রহণ করে।
6. Shadow নিজে Widget নয়; এটি painting configuration object।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHADOW
================================================================================

📌 Shadow কী?
   - কোনো text বা painted shape-এর shadow appearance configure করে।
   - এটি dart:ui-এর immutable class।
   - BoxShadow এর subclass, যা box-specific spread ও blur style যোগ করে।

📌 কোথায় ব্যবহার হয়?
   - TextStyle.shadows → List<Shadow>
   - BoxShadow → BoxDecoration/ShapeDecoration/MagnifierDecoration-এর মতো API-তে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. color default opaque black।
   2. offset default Offset.zero।
   3. blurRadius default 0.0।
   4. Positive x offset shadow-কে ডানে সরায়।
   5. Positive y offset shadow-কে নিচে সরায়।
   6. blurRadius Gaussian blur-এর standard deviation নির্ধারণ করে।
   7. blurRadius 0 হলে shadow sharp থাকে।
   8. Shadow transparency color-এর alpha channel দিয়ে নিয়ন্ত্রণ করা হয়।
   9. Multiple shadows list order অনুযায়ী composite হয়।
   10. Shadow.toPaint() offset apply করে না; painter-কে shape translate করতে হয়।

📌 Shadow বনাম BoxShadow:
   - Shadow: color, offset, blurRadius।
   - BoxShadow: Shadow-এর সব property + spreadRadius + blurStyle।
   - TextStyle shadows-এ BoxShadow-ও ব্যবহার করা যায়, কারণ এটি Shadow subclass।

📌 শেখার লক্ষ্য:
   - Text shadow তৈরি করা।
   - Offset ও blurRadius বোঝা।
   - Multiple shadow layering করা।
   - Shadow এবং BoxShadow-এর API আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHADOW
================================================================================

📌 Constructor:

const Shadow({
  Color color = const Color(0xFF000000),
  Offset offset = Offset.zero,
  double blurRadius = 0.0,
})

1. color → Color
   - Default opaque black।
   - Shadow-এর color ও alpha নির্ধারণ করে।

2. offset → Offset
   - Default Offset.zero।
   - Shadow casting element থেকে কতটা সরবে তা নির্ধারণ করে।
   - x positive = right; y positive = down।

3. blurRadius → double
   - Default 0.0।
   - Gaussian blur-এর standard deviation in logical pixels।
   - Non-negative হতে হবে।

================================================================================
🇧🇩 4.1 SHADOW – PROPERTIES
================================================================================

1. color → Color
   - Shadow color।

2. offset → Offset
   - Shadow displacement।

3. blurRadius → double
   - Gaussian blur standard deviation।

4. blurSigma → double
   - blurRadius-এর sigma representation।

================================================================================
🇧🇩 4.2 SHADOW – METHODS AND STATIC METHODS
================================================================================

1. scale(double factor) → Shadow
   - offset ও blurRadius factor দিয়ে scale করে।
   - color অপরিবর্তিত থাকে।

2. toPaint() → Paint
   - Shadow-এর color ও blur অনুযায়ী Paint তৈরি করে।
   - Offset Paint object-এ encode হয় না।

3. Shadow.convertRadiusToSigma(double radius) → double
   - Logical blur radius-কে Gaussian sigma-তে convert করে।

4. Shadow.lerp(Shadow? a, Shadow? b, double t) → Shadow?
   - দুইটি Shadow-এর মধ্যে linear interpolation করে।

5. operator ==(Object other) → bool
   - Value equality পরীক্ষা করে।

================================================================================
🇧🇩 4.3 BOXSHADOW – SHADOW-এর EXTENSION
================================================================================

📌 BoxShadow constructor:

const BoxShadow({
  Color color = const Color(0xFF000000),
  Offset offset = Offset.zero,
  double blurRadius = 0.0,
  double spreadRadius = 0.0,
  BlurStyle blurStyle = BlurStyle.normal,
})

1. spreadRadius → double
   - Shadow-এর shape blur করার আগে কতটা expand/shrink হবে।

2. blurStyle → BlurStyle
   - Blur-এর ভিতর/বাইরের behavior নির্ধারণ করে।
   - normal, solid, outer, inner।

📌 BoxShadow শুধু box decoration-এর shadow নয়; এটি Shadow subclass হওয়ায় TextStyle.shadows-এও
   assign করা যায়। তবে Text shadow-এর জন্য spreadRadius/blurStyle প্রযোজ্য নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BoxShadow
   - Box-specific shadow; spreadRadius ও blurStyle যোগ করে।

2. TextStyle
   - shadows property-তে text shadow configure করে।

3. BoxDecoration
   - shadows property-তে BoxShadow list নেয়।

4. ShapeDecoration
   - Shape-এর shadow configure করে।

5. BlurStyle
   - normal, solid, outer ও inner blur style।

6. Offset
   - Shadow displacement vector।

7. Paint
   - Canvas painting style configuration।

8. Canvas
   - Shadow paint করার drawing surface।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Glow text

const TextStyle(
  shadows: [
    Shadow(
      color: Colors.yellow,
      blurRadius: 20,
      offset: Offset.zero,
    ),
  ],
);

📌 B. Layered text shadow

const TextStyle(
  shadows: [
    Shadow(color: Colors.black54, blurRadius: 2, offset: Offset(1, 1)),
    Shadow(color: Colors.black26, blurRadius: 12, offset: Offset(4, 8)),
  ],
);

📌 C. Transparent shadow

Shadow(
  color: Colors.black.withValues(alpha: 0.15),
  blurRadius: 24,
  offset: const Offset(0, 8),
);

📌 D. Scale shadow

final scaled = const Shadow(
  color: Colors.black,
  blurRadius: 12,
  offset: Offset(4, 8),
).scale(0.5);

📌 E. Interpolate shadow

final middle = Shadow.lerp(
  const Shadow(color: Colors.black12, blurRadius: 2),
  const Shadow(color: Colors.black54, blurRadius: 16, offset: Offset(0, 8)),
  0.5,
);

📌 F. Paint from shadow

final paint = const Shadow(
  color: Colors.black54,
  blurRadius: 8,
).toPaint();

📌 G. BlurStyle belongs to BoxShadow
   - TextStyle.shadows-এ BlurStyle configure করার parameter নেই।
   - BoxDecoration/ShapeDecoration-এর BoxShadow-এ blurStyle configure করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Shadow
- BoxShadow
- TextStyle
- Text
- RichText
- BoxDecoration
- ShapeDecoration
- BlurStyle
- Offset
- Paint
- Canvas

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add one Shadow to a TextStyle.
2. Change offset x/y values.
3. Compare blurRadius 0, 4, 12 and 24.
4. Add multiple shadows and change their order.
5. Change shadow color alpha.
6. Use Shadow.scale().
7. Interpolate two shadows using Shadow.lerp().
8. Compare TextStyle Shadow and BoxShadow.
9. Try BlurStyle values on BoxShadow.
10. Build a text glow and an elevated card.

================================================================================
*/
