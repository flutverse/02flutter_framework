import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CardThemePracticeApp());

class CardThemePracticeApp extends StatelessWidget {
  const CardThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        cardTheme: CardThemeData(
          color: Colors.white,
          shadowColor: Colors.black54,
          surfaceTintColor: Colors.teal,
          elevation: 6,
          margin: const EdgeInsets.all(12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('CardTheme Practice')),
        body: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('Card theme'),
                  SizedBox(height: 8),
                  Text('Elevation, shape and margin are themed.'),
                ],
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

1. CardThemeData হলো Card-এর immutable visual configuration।
2. ThemeData.cardTheme-এ app-wide Card defaults দেওয়া হয়েছে।
3. color ও surfaceTintColor Card surface appearance নির্ধারণ করে।
4. elevation ও shadowColor shadow configure করে।
5. margin Card-এর বাইরের spacing নির্ধারণ করে।
6. shape Card-এর outline/geometry নির্ধারণ করে।
7. clipBehavior child-কে Card shape-এর মধ্যে clip করে।
8. Card-এর explicit property theme value override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CARDTHEME
================================================================================

📌 CardTheme কী?
   - Descendant Card widgets-এর default properties provide করা InheritedTheme।
   - CardThemeData হলো Card-এর actual immutable configuration object।
   - ThemeData.cardTheme-এর মাধ্যমে app-wide card style configure হয়।

📌 CardTheme বনাম CardThemeData:
   - CardTheme: InheritedTheme widget; local subtree-তে data provide করে।
   - CardThemeData: color, elevation, margin, shape ইত্যাদির configuration।
   - ThemeData.cardTheme property CardThemeData ধারণ করে।

📌 Important:
   1. CardThemeData-এর সব properties default null।
   2. Null হলে Card নিজস্ব defaults/ThemeData values ব্যবহার করে।
   3. CardTheme.of(context) nearest CardThemeData ফেরত দেয়।
   4. CardThemeData.copyWith() selected defaults change করে।
   5. Card-এর explicit constructor property inherited theme override করে।
   6. Material 3-এ surfaceTintColor tonal elevation effect-এ ব্যবহৃত হতে পারে।

📌 শেখার লক্ষ্য:
   - CardTheme ও CardThemeData-এর পার্থক্য বোঝা।
   - ThemeData.cardTheme configure করা।
   - Local CardTheme provide করা।
   - Card constructor ও inherited defaults-এর precedence বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CARDTHEME
================================================================================

📌 A. CardTheme constructor

const CardTheme({
  Key? key,
  Clip? clipBehavior,
  Color? color,
  Color? surfaceTintColor,
  Color? shadowColor,
  double? elevation,
  EdgeInsetsGeometry? margin,
  ShapeBorder? shape,
  CardThemeData? data,
  Widget? child,
})

📌 সব parameters optional; default null।

1. clipBehavior → Clip?
   - Descendant Card-এর clipping behavior।

2. color → Color?
   - Card surface color।

3. surfaceTintColor → Color?
   - Material 3 surface tint।

4. shadowColor → Color?
   - Card shadow color।

5. elevation → double?
   - Card elevation।

6. margin → EdgeInsetsGeometry?
   - Card outer margin।

7. shape → ShapeBorder?
   - Card shape।

8. data → CardThemeData?
   - Inherited Card configuration object।

9. child → Widget?
   - Descendant subtree।

📌 Static method:

CardTheme.of(BuildContext context) → CardThemeData
   - Nearest CardTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.1 CARDTHEME – INHERITED METHODS
================================================================================

1. CardTheme.of(context) → CardThemeData
   - Current CardThemeData lookup করে।

2. CardTheme.lerp(
     CardTheme? a,
     CardTheme? b,
     double t,
   ) → CardTheme
   - দুইটি CardTheme-এর মধ্যে interpolation করে।

3. CardTheme.copyWith({...}) → CardTheme (deprecated)
   - Legacy inherited widget properties replace করে নতুন widget তৈরি করে।
   - নতুন code-এ CardTheme.of(context).copyWith(...) অথবা CardThemeData.copyWith() ব্যবহার করো।

4. updateShouldNotify(covariant CardTheme oldWidget) → bool
   - Descendant dependents notify হবে কি না নির্ধারণ করে।

================================================================================
🇧🇩 4.2 CARDTHEMEDATA – ALL PROPERTIES AND METHODS
================================================================================

📌 Constructor:

const CardThemeData({
  Clip? clipBehavior,
  Color? color,
  Color? surfaceTintColor,
  Color? shadowColor,
  double? elevation,
  EdgeInsetsGeometry? margin,
  ShapeBorder? shape,
})

📌 সব properties default null।

1. clipBehavior → Clip?
   - Card child clipping।

2. color → Color?
   - Card background color।

3. surfaceTintColor → Color?
   - Material 3 surface tint।

4. shadowColor → Color?
   - Shadow color।

5. elevation → double?
   - Shadow depth।

6. margin → EdgeInsetsGeometry?
   - Outer spacing।

7. shape → ShapeBorder?
   - Card shape/border geometry।

📌 Methods:
   - copyWith({...}) → CardThemeData
   - CardThemeData.lerp(CardThemeData? a, CardThemeData? b, double t) → CardThemeData

================================================================================
🇧🇩 4.3 CARD – IMPORTANT CONSTRUCTOR PARAMETERS
================================================================================

Card({
  Key? key,
  Color? color,
  Color? shadowColor,
  Color? surfaceTintColor,
  double? elevation,
  ShapeBorder? shape,
  bool borderOnForeground = true,
  EdgeInsetsGeometry? margin,
  Clip? clipBehavior,
  Widget? child,
  bool semanticContainer = true,
})

1. color/shadowColor/surfaceTintColor
   - Card surface ও shadow colors।

2. elevation
   - Card shadow depth।

3. shape
   - Card outline/shape।

4. borderOnForeground
   - Border foreground-এ paint হবে কি না।

5. margin
   - Card-এর বাইরের spacing।

6. clipBehavior
   - Child clipping।

7. child
   - Card content।

8. semanticContainer
   - Card semantics একত্রিত container হিসেবে expose হবে কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Card
   - CardThemeData consume করা Material card widget।

2. CardThemeData
   - Card visual configuration object।

3. ThemeData
   - App-wide CardThemeData provide করে।

4. Theme
   - Local inherited theme scope।

5. ShapeBorder
   - Card shape geometry।

6. RoundedRectangleBorder
   - Rounded card shape।

7. Clip
   - Clipping behavior enum।

8. Material
   - Card surface/elevation rendering foundation।

9. ListTile
   - Card-এর মধ্যে common content widget।

10. ColorScheme
    - Surface/onSurface/surfaceTint roles।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global Card theme

ThemeData(
  cardTheme: CardThemeData(
    elevation: 4,
    margin: const EdgeInsets.all(12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
);

📌 B. Local CardTheme

CardTheme(
  data: const CardThemeData(
    elevation: 0,
    clipBehavior: Clip.antiAlias,
  ),
  child: const MyCardList(),
);

📌 C. Override one Card
   - Card(elevation: 12) দিলে ThemeData.cardTheme elevation override হয়।

📌 D. Card clipping
   - clipBehavior: Clip.antiAlias দিয়ে child image/content shape-এর মধ্যে clip করো।

📌 E. ListTile inside Card

Card(
  child: ListTile(
    leading: const Icon(Icons.school),
    title: const Text('Study'),
    subtitle: const Text('Learning resources'),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CardTheme
- CardThemeData
- Card
- ThemeData
- Theme
- ShapeBorder
- RoundedRectangleBorder
- Clip
- Material
- ListTile
- ColorScheme

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect Card theme.
2. Change elevation and shadowColor.
3. Change margin and shape.
4. Add surfaceTintColor.
5. Change clipBehavior.
6. Create a local CardTheme.
7. Override one Card property locally.
8. Compare CardThemeData with Card constructor values.
9. Add an image inside a clipped Card.
10. Build a consistent card list using ThemeData.cardTheme.

================================================================================
*/
