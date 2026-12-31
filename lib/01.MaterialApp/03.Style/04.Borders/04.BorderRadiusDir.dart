import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BorderRadiusDirectionalPracticeApp());

class BorderRadiusDirectionalPracticeApp extends StatelessWidget {
  const BorderRadiusDirectionalPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadiusDirectional.only(
      topStart: Radius.circular(32),
      topEnd: Radius.circular(8),
      bottomStart: Radius.circular(8),
      bottomEnd: Radius.circular(32),
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BorderRadiusDirectional Practice')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Container(
                    width: 260,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.teal.shade100,
                      border: Border.all(color: Colors.teal, width: 2),
                      borderRadius: radius,
                    ),
                    alignment: Alignment.center,
                    child: const Text('Left-to-right'),
                  ),
                ),
                const SizedBox(height: 24),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    width: 260,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.teal.shade100,
                      border: Border.all(color: Colors.teal, width: 2),
                      borderRadius: radius,
                    ),
                    alignment: Alignment.center,
                    child: const Text('Right-to-left'),
                  ),
                ),
              ],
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

1. BorderRadiusDirectional start/end corner অনুযায়ী radius configure করে।
2. topStart ও bottomStart reading direction-এর leading side নির্ধারণ করে।
3. topEnd ও bottomEnd reading direction-এর trailing side নির্ধারণ করে।
4. Directionality(TextDirection.ltr) হলে start বামে এবং end ডানে।
5. Directionality(TextDirection.rtl) হলে start ডানে এবং end বামে।
6. BoxDecoration.borderRadius BorderRadiusGeometry গ্রহণ করে, তাই directional
   radius সরাসরি ব্যবহার করা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – BORDERRADIUSDIRECTIONAL
================================================================================

📌 BorderRadiusDirectional কী?
   - Rectangle-এর চার corner-এর radius reading direction অনুযায়ী নির্ধারণ করে।
   - এটি BorderRadiusGeometry-এর concrete implementation।
   - Start/end naming-এর কারণে LTR ও RTL layout-এ corner automatically flip হয়।

📌 BorderRadius-এর সঙ্গে পার্থক্য:
   - BorderRadius: topLeft/topRight/bottomLeft/bottomRight physical corners।
   - BorderRadiusDirectional: topStart/topEnd/bottomStart/bottomEnd logical corners।
   - Direction-aware UI-তে BorderRadiusDirectional ব্যবহার করো।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. Corner values-এর type Radius, double নয়।
   2. Directional radius resolve করতে TextDirection প্রয়োজন।
   3. MaterialApp/WidgetsApp সাধারণত Directionality ancestor সরবরাহ করে।
   4. Explicitly resolve করলে TextDirection.ltr বা TextDirection.rtl দিতে হবে।
   5. BoxDecoration child-কে automatically clip করে না।

📌 শেখার লক্ষ্য:
   - Start/end corner বোঝা।
   - LTR ও RTL-এ corner flipping observe করা।
   - BorderRadiusGeometry.resolve() ব্যবহার করা।
   - Direction-aware design তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BORDERRADIUSDIRECTIONAL
================================================================================

📌 A. BorderRadiusDirectional.all()

const BorderRadiusDirectional.all(Radius radius)

   - চারটি logical corner-এ একই Radius প্রয়োগ করে।

📌 B. BorderRadiusDirectional.circular()

BorderRadiusDirectional.circular(double radius)

   - চারটি logical corner-এ একই circular radius প্রয়োগ করে।

📌 C. BorderRadiusDirectional.only()

const BorderRadiusDirectional.only({
  Radius topStart = Radius.zero,
  Radius topEnd = Radius.zero,
  Radius bottomStart = Radius.zero,
  Radius bottomEnd = Radius.zero,
})

   - চারটি logical corner আলাদাভাবে configure করে।

📌 D. BorderRadiusDirectional.horizontal()

const BorderRadiusDirectional.horizontal({
  Radius start = Radius.zero,
  Radius end = Radius.zero,
})

   - start radius topStart ও bottomStart-এ প্রয়োগ করে।
   - end radius topEnd ও bottomEnd-এ প্রয়োগ করে।

📌 E. BorderRadiusDirectional.vertical()

const BorderRadiusDirectional.vertical({
  Radius top = Radius.zero,
  Radius bottom = Radius.zero,
})

   - top radius topStart ও topEnd-এ প্রয়োগ করে।
   - bottom radius bottomStart ও bottomEnd-এ প্রয়োগ করে।

================================================================================
🇧🇩 4.1 BORDERRADIUSDIRECTIONAL – PROPERTIES
================================================================================

1. topStart → Radius
   - Top leading corner radius।

2. topEnd → Radius
   - Top trailing corner radius।

3. bottomStart → Radius
   - Bottom leading corner radius।

4. bottomEnd → Radius
   - Bottom trailing corner radius।

📌 Static constant:
   - BorderRadiusDirectional.zero → BorderRadiusDirectional
   - সব logical corner-এর radius zero।

================================================================================
🇧🇩 4.2 BORDERRADIUSDIRECTIONAL – METHODS AND OPERATORS
================================================================================

1. resolve(TextDirection? direction) → BorderRadius
   - Logical start/end corner-কে physical left/right corner-এ convert করে।
   - Direction অবশ্যই সরবরাহ করতে হবে।

2. add(BorderRadiusGeometry other) → BorderRadiusGeometry
   - অন্য radius geometry-এর সঙ্গে যোগ করে।

3. subtract(BorderRadiusGeometry other) → BorderRadiusGeometry
   - অন্য radius geometry বিয়োগ করে।

4. BorderRadiusDirectional.lerp(
     BorderRadiusDirectional? a,
     BorderRadiusDirectional? b,
     double t,
   ) → BorderRadiusDirectional?
   - দুইটি directional radius-এর মধ্যে interpolation করে।

5. operator *(double other) → BorderRadiusDirectional
   - সব corner radius scale করে।

6. operator +(BorderRadiusDirectional other) → BorderRadiusDirectional
   - দুইটি directional radius যোগ করে।

7. operator -(BorderRadiusDirectional other) → BorderRadiusDirectional
   - দুইটি directional radius বিয়োগ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BorderRadius
   - Physical left/right corner radius configure করে।

2. BorderRadiusGeometry
   - BorderRadius ও BorderRadiusDirectional-এর abstract base class।

3. Radius
   - Circular/elliptical corner radius describe করে।

4. TextDirection
   - TextDirection.ltr ও TextDirection.rtl নির্ধারণ করে।

5. Directionality
   - Widget subtree-তে TextDirection সরবরাহ করে।

6. BoxDecoration
   - borderRadius property-তে BorderRadiusGeometry গ্রহণ করে।

7. ClipRRect
   - Child-কে rounded rectangle shape-এ clip করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Same radius for every logical corner

const BorderRadiusDirectional.all(
  Radius.circular(16),
);

📌 B. Start/end corners

const BorderRadiusDirectional.only(
  topStart: Radius.circular(24),
  bottomEnd: Radius.circular(24),
);

📌 C. Horizontal directional radius

const BorderRadiusDirectional.horizontal(
  start: Radius.circular(20),
  end: Radius.circular(4),
);

📌 D. Vertical radius

const BorderRadiusDirectional.vertical(
  top: Radius.circular(20),
  bottom: Radius.circular(4),
);

📌 E. Resolve LTR

final BorderRadius ltr = const BorderRadiusDirectional.only(
  topStart: Radius.circular(20),
).resolve(TextDirection.ltr);

📌 F. Resolve RTL

final BorderRadius rtl = const BorderRadiusDirectional.only(
  topStart: Radius.circular(20),
).resolve(TextDirection.rtl);

📌 G. Animate directional radius

final radius = BorderRadiusDirectional.lerp(
  BorderRadiusDirectional.zero,
  const BorderRadiusDirectional.all(Radius.circular(24)),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BorderRadiusDirectional
- BorderRadiusGeometry
- BorderRadius
- Radius
- TextDirection
- Directionality
- BoxDecoration
- ClipRRect
- Container

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a radius with topStart and bottomEnd only.
2. Run the example in LTR and RTL directions.
3. Compare BorderRadius.only() and BorderRadiusDirectional.only().
4. Use horizontal() and vertical() constructors.
5. Resolve the same radius with TextDirection.ltr and rtl.
6. Compare the resolved BorderRadius values.
7. Use BorderRadiusDirectional.lerp() for animation.
8. Apply directional radius to a chat bubble.
9. Apply directional radius to a card with leading/trailing corners.
10. Test the layout with a Directionality ancestor.

================================================================================
*/
