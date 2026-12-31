import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BoxConstraintsPracticeApp());

class BoxConstraintsPracticeApp extends StatelessWidget {
  const BoxConstraintsPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const BoxConstraints boxConstraints = BoxConstraints(
      minWidth: 120,
      maxWidth: 240,
      minHeight: 80,
      maxHeight: 160,
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BoxConstraints Practice')),
        body: Center(
          child: ConstrainedBox(
            constraints: boxConstraints,
            child: Container(
              color: Colors.teal,
              alignment: Alignment.center,
              child: const Text(
                'Constraints',
                style: TextStyle(color: Colors.white),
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
🇧🇩 2. CLASS OVERVIEW – BOXCONSTRAINTS
================================================================================

📌 BoxConstraints কী?
   - BoxConstraints হলো RenderBox layout-এর immutable constraint value class।
   - এটি child-এর minimum ও maximum width এবং height নির্ধারণ করে।
   - RenderBox parent থেকে constraints পায় এবং সেই constraints মেনে নিজের Size
     নির্বাচন করে।

📌 Inheritance:
   Object → Constraints → BoxConstraints

📌 Constraint rules:
   - 0 <= minWidth <= maxWidth <= double.infinity
   - 0 <= minHeight <= maxHeight <= double.infinity
   - Child-এর final Size অবশ্যই min ও max range-এর মধ্যে থাকতে হবে।

📌 Constraint terminology:
   - Tight: min ও max একই value।
   - Loose: minimum 0।
   - Bounded: maximum finite।
   - Unbounded: maximum double.infinity।
   - Expanding: min ও max উভয়ই infinity।

================================================================================
🇧🇩 3. CONSTRUCTORS
================================================================================

1. const BoxConstraints({
     double minWidth = 0.0,
     double maxWidth = double.infinity,
     double minHeight = 0.0,
     double maxHeight = double.infinity,
   })
   - চারটি dimension constraint নির্ধারণ করে।

2. const BoxConstraints.expand({double? width, double? height})
   - Parent-এর maximum available dimensions-এ expand করার constraint তৈরি করে।
   - width/height দিলে নির্দিষ্ট dimension ব্যবহার করে।

3. BoxConstraints.fromViewConstraints(ViewConstraints constraints)
   - ViewConstraints থেকে BoxConstraints তৈরি করে।

4. BoxConstraints.loose(Size size)
   - Minimum width/height zero এবং maximum size নির্দিষ্ট করে।

5. const BoxConstraints.tight(Size size)
   - নির্দিষ্ট Size-এর জন্য tight constraints তৈরি করে।

6. const BoxConstraints.tightFor({double? width, double? height})
   - দেওয়া width/height tight করে; অন্য axis loose/unconstrained থাকে।

7. const BoxConstraints.tightForFinite({
     double width = double.infinity,
     double height = double.infinity,
   })
   - Finite width/height tight করে; infinity হলে tight করে না।

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. minWidth → double
   - Minimum allowed width।

2. maxWidth → double
   - Maximum allowed width।

3. minHeight → double
   - Minimum allowed height।

4. maxHeight → double
   - Maximum allowed height।

5. biggest → Size
   - Constraints মেনে সর্বোচ্চ possible Size।

6. smallest → Size
   - Constraints মেনে সর্বনিম্ন possible Size।

7. hasBoundedWidth → bool
   - maxWidth finite কি না।

8. hasBoundedHeight → bool
   - maxHeight finite কি না।

9. hasInfiniteWidth → bool
   - minWidth double.infinity কি না; অর্থাৎ width axis-এ minimum constraint infinite।

10. hasInfiniteHeight → bool
    - minHeight double.infinity কি না; অর্থাৎ height axis-এ minimum constraint infinite।

11. hasTightWidth → bool
    - minWidth ও maxWidth সমান কি না।

12. hasTightHeight → bool
    - minHeight ও maxHeight সমান কি না।

13. isTight → bool
    - Width ও height উভয় axis tight কি না।

14. isNormalized → bool
    - min values সংশ্লিষ্ট max values-এর বেশি নয় কি না।

15. flipped → BoxConstraints
    - Width ও height constraints swap করে।

16. hashCode → int
    - Constraints value-এর hash code দেয়।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. constrain(Size size) → Size
   - Given Size-কে constraints-এর মধ্যে সীমাবদ্ধ করে।

2. constrainDimensions(double width, double height) → Size
   - Given width/height-কে constraints-এর মধ্যে সীমাবদ্ধ করে।

3. constrainWidth([double width = double.infinity]) → double
   - Width-কে valid range-এর মধ্যে সীমাবদ্ধ করে।

4. constrainHeight([double height = double.infinity]) → double
   - Height-কে valid range-এর মধ্যে সীমাবদ্ধ করে।

5. constrainSizeAndAttemptToPreserveAspectRatio(Size size) → Size
   - Constraints মেনে যতটা সম্ভব original aspect ratio বজায় রেখে Size তৈরি করে।

6. copyWith({
     double? minWidth,
     double? maxWidth,
     double? minHeight,
     double? maxHeight,
   }) → BoxConstraints
   - নির্দিষ্ট min/max value পরিবর্তন করে নতুন instance তৈরি করে।

7. deflate(EdgeInsetsGeometry edges) → BoxConstraints
   - Insets বাদ দিয়ে available constraints ছোট করে।

8. enforce(BoxConstraints constraints) → BoxConstraints
   - অন্য constraints-এর সীমার মধ্যে current constraints enforce করে।

9. heightConstraints() → BoxConstraints
   - Height constraints রেখে width unconstrained করে।

10. widthConstraints() → BoxConstraints
    - Width constraints রেখে height unconstrained করে।

11. isSatisfiedBy(Size size) → bool
    - Size constraints satisfy করে কি না পরীক্ষা করে।

12. loosen() → BoxConstraints
    - Minimum width ও height zero করে।

13. normalize() → BoxConstraints
    - Normalized constraints ফেরত দেয়।

14. tighten({double? width, double? height}) → BoxConstraints
    - Original constraints-এর মধ্যে width/height যতটা সম্ভব tight করে।

15. debugAssertIsValid({
      bool isAppliedConstraint = false,
      InformationCollector? informationCollector,
    }) → bool
    - Constraints validity assert করে; isAppliedConstraint true হলে layout-এ
      প্রয়োগের জন্য আরও কঠোর validation করে।

16. toString() → String
    - Constraints-এর string representation দেয়।

================================================================================
🇧🇩 6. OPERATORS AND STATIC METHOD
================================================================================

📌 Operators:
   - a * factor: সব constraint value scale করে।
   - a / factor: সব constraint value inverse factor দিয়ে scale করে।
   - a ~/ factor: integer division করে।
   - a % factor: প্রতিটি constraint value-এর remainder হিসাব করে।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

BoxConstraints.lerp(
  BoxConstraints? a,
  BoxConstraints? b,
  double t,
)
   - দুই BoxConstraints-এর মধ্যে linear interpolation করে।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- Constraints
- BoxConstraints
- ViewConstraints
- Size
- RenderBox
- ConstrainedBox
- SizedBox
- UnconstrainedBox
- LimitedBox
- OverflowBox
- LayoutBuilder
- Container

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create BoxConstraints with min/max width and height.
2. Use tight() and loose() and compare the results.
3. Use tightFor() and tightForFinite().
4. Inspect biggest and smallest.
5. Test hasBoundedWidth and hasBoundedHeight.
6. Use constrain() and constrainWidth().
7. Compare loosen(), tighten() and enforce().
8. Use deflate() with EdgeInsets.
9. Interpolate two constraints using BoxConstraints.lerp().
10. Use LayoutBuilder to inspect incoming constraints.

================================================================================
*/
