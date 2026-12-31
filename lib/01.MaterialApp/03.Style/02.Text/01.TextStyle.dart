import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextStylePracticeApp());

class TextStylePracticeApp extends StatelessWidget {
  const TextStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      color: Colors.teal,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      fontStyle: FontStyle.italic,
      letterSpacing: 1.2,
      decoration: TextDecoration.underline,
      decorationColor: Colors.teal,
      decorationStyle: TextDecorationStyle.wavy,
      decorationThickness: 1.5,
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TextStyle Practice')),
        body: Center(
          child: Text(
            'TextStyle Demo',
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. TEXTSTYLE – CONCEPT
================================================================================

📌 TextStyle কী?
   - Text-এর typography ও visual appearance নির্ধারণকারী immutable class।
   - Text, TextSpan, RichText এবং DefaultTextStyle-এর মাধ্যমে ব্যবহার হয়।
   - এটি Widget নয়; text rendering-এর style configuration।

📌 TextStyle কী নিয়ন্ত্রণ করে?
   1. Font family, size, weight ও italic style।
   2. Text color ও background paint।
   3. Letter spacing, word spacing ও line height।
   4. Underline, overline, line-through ও decoration style।
   5. Shadow, OpenType font feature ও variable font variation।
   6. Locale, baseline ও leading distribution।

📌 Important distinction:
   - TextStyle.fontSize: Text-এর font size।
   - Text.maxLines: সর্বোচ্চ visible line সংখ্যা; TextStyle property নয়।
   - Text.overflow: widget-level overflow; TextStyle.overflow আলাদা style property।
   - TextHeightBehavior ও StrutStyle আলাদা API; TextStyle constructor parameter নয়।

📌 Color/Paint conflict:
   - color ও foreground একসঙ্গে non-null দেওয়া যাবে না।
   - backgroundColor ও background একসঙ্গে non-null দেওয়া যাবে না।

================================================================================
🇧🇩 3. TEXTSTYLE – CONSTRUCTOR
================================================================================

const TextStyle({
  bool inherit = true,
  Color? color,
  Color? backgroundColor,
  double? fontSize,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
  double? letterSpacing,
  double? wordSpacing,
  TextBaseline? textBaseline,
  double? height,
  TextLeadingDistribution? leadingDistribution,
  Locale? locale,
  Paint? foreground,
  Paint? background,
  List<Shadow>? shadows,
  List<FontFeature>? fontFeatures,
  List<FontVariation>? fontVariations,
  TextDecoration? decoration,
  Color? decorationColor,
  TextDecorationStyle? decorationStyle,
  double? decorationThickness,
  String? debugLabel,
  String? fontFamily,
  List<String>? fontFamilyFallback,
  String? package,
  TextOverflow? overflow,
})

📌 Constructor Parameters:

1. inherit → bool
   - Default true।
   - Parent DefaultTextStyle-এর সঙ্গে style merge/inherit করবে কি না।

2. color → Color?
   - Text foreground color।
   - foreground non-null হলে color null রাখতে হবে।

3. backgroundColor → Color?
   - Text-এর background color।
   - background Paint non-null হলে backgroundColor null রাখতে হবে।

4. fontSize → double?
   - Font size in logical pixels।

5. fontWeight → FontWeight?
   - Font weight; w100 থেকে w900।

6. fontStyle → FontStyle?
   - normal অথবা italic।

7. letterSpacing → double?
   - Character-এর মাঝের spacing।

8. wordSpacing → double?
   - Word-এর মাঝের spacing।

9. textBaseline → TextBaseline?
   - Alphabetic/ideographic baseline alignment।

10. height → double?
    - Font size-এর multiplier হিসেবে line height।
    - null হলে font metrics অনুযায়ী line height।

11. leadingDistribution → TextLeadingDistribution?
    - Line height-এর অতিরিক্ত leading কীভাবে distribute হবে।

12. locale → Locale?
    - Locale-specific glyph/font selection।

13. foreground → Paint?
    - Text foreground paint; color-এর বিকল্প।

14. background → Paint?
    - Text background paint; backgroundColor-এর বিকল্প।

15. shadows → List<Shadow>?
    - Text shadow list।

16. fontFeatures → List<FontFeature>?
    - OpenType font feature settings।

17. fontVariations → List<FontVariation>?
    - Variable font axis settings।

18. decoration → TextDecoration?
    - Underline, overline, line-through বা none।

19. decorationColor → Color?
    - Decoration line-এর color।

20. decorationStyle → TextDecorationStyle?
    - Decoration line style।

21. decorationThickness → double?
    - Decoration line thickness factor।

22. debugLabel → String?
    - Debugging/diagnostic label।

23. fontFamily → String?
    - Preferred font family name।

24. fontFamilyFallback → List<String>?
    - Primary font unavailable হলে fallback font families।

25. package → String?
    - Package font ব্যবহার করলে package name।
    - fontFamily-এর সঙ্গে package path তৈরি করে।

26. overflow → TextOverflow?
    - Text style-এর overflow behavior।

================================================================================
🇧🇩 4. TEXTSTYLE – IMPORTANT PROPERTIES
================================================================================

1. inherit → bool
   - Parent DefaultTextStyle inherit করবে কি না।

2. color → Color?
   - Text foreground color।

3. backgroundColor → Color?
   - Text background color।

4. fontSize → double?
   - Font size।

5. fontWeight → FontWeight?
   - Font thickness/weight।

6. fontStyle → FontStyle?
   - Normal/italic।

7. letterSpacing → double?
   - Letter spacing।

8. wordSpacing → double?
   - Word spacing।

9. textBaseline → TextBaseline?
   - Text baseline।

10. height → double?
    - Line-height multiplier।

11. leadingDistribution → TextLeadingDistribution?
    - Extra line leading distribution।

12. locale → Locale?
    - Locale-specific font/glyph selection।

13. foreground → Paint?
    - Foreground Paint।

14. background → Paint?
    - Background Paint।

15. shadows → List<Shadow>?
    - Text shadow list।

16. fontFeatures → List<FontFeature>?
    - OpenType features।

17. fontVariations → List<FontVariation>?
    - Variable font axes।

18. decoration → TextDecoration?
    - Text decoration।

19. decorationColor → Color?
    - Decoration color।

20. decorationStyle → TextDecorationStyle?
    - Decoration line style।

21. decorationThickness → double?
    - Decoration line thickness।

22. debugLabel → String?
    - Debug label।

23. fontFamily → String?
    - Font family।

24. fontFamilyFallback → List<String>?
    - Fallback font family list।

25. package → String?
    - Font package name।

26. overflow → TextOverflow?
    - Text overflow behavior।

📌 TextStyle-এ নেই:
   - maxLines
   - textAlign
   - textDirection
   - textHeightBehavior
   - strutStyle
   - softWrap
   এগুলো Text/RichText/TextPainter বা StrutStyle-এর API।

================================================================================
🇧🇩 5. TEXTSTYLE – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → TextStyle
   - Existing style-এর selected properties replace করে নতুন TextStyle তৈরি করে।

2. merge(TextStyle? other) → TextStyle
   - Current style-এর সঙ্গে অন্য style merge করে।
   - other null হলে current style ফেরত দেয়।
   - inherit behavior merge result-এ গুরুত্বপূর্ণ।

3. apply({...}) → TextStyle
   - Font size, weight, spacing, color ও decoration-এর উপর transformation apply করে।

4. TextStyle.lerp(TextStyle? a, TextStyle? b, double t) → TextStyle?
   - দুইটি TextStyle-এর মধ্যে interpolation করে।
   - Animation-এর সময় style transition-এ ব্যবহার হয়।

5. compareTo(TextStyle other) → RenderComparison
   - দুইটি TextStyle-এর rendering difference-এর severity compare করে।

📌 Related methods/types:
   - FontWeight.lerp()
   - TextDecoration.combine()
   - TextLeadingDistribution
   - FontFeature
   - FontVariation
   - Shadow

================================================================================
🇧🇩 6. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Basic TextStyle

const TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  color: Colors.teal,
);

📌 B. Letter and word spacing

const TextStyle(
  letterSpacing: 1.5,
  wordSpacing: 4,
);

📌 C. Line height

const TextStyle(
  fontSize: 18,
  height: 1.5,
);

📌 D. Text shadow

const TextStyle(
  shadows: [
    Shadow(
      color: Colors.black26,
      offset: Offset(2, 2),
      blurRadius: 4,
    ),
  ],
);

📌 E. Decoration

const TextStyle(
  decoration: TextDecoration.underline,
  decorationStyle: TextDecorationStyle.wavy,
  decorationColor: Colors.teal,
  decorationThickness: 2,
);

📌 F. Copy style

final updatedStyle = const TextStyle(
  fontSize: 18,
  color: Colors.teal,
).copyWith(
  fontWeight: FontWeight.bold,
);

📌 G. Merge style

final mergedStyle = const TextStyle(
  fontSize: 18,
).merge(
  const TextStyle(color: Colors.teal),
);

📌 Practice Tasks:
   1. একই Text-এ bold ও italic style প্রয়োগ করো।
   2. fontSize, letterSpacing ও wordSpacing পরিবর্তন করো।
   3. height পরিবর্তন করে line spacing compare করো।
   4. Underline, overline ও lineThrough পরীক্ষা করো।
   5. TextStyle.foreground এবং color-এর পার্থক্য পরীক্ষা করো।
   6. copyWith() ও merge() তুলনা করো।
   7. fontFamilyFallback ব্যবহার করো।
   8. TextStyle.lerp() দিয়ে দুই style-এর মধ্যে animation তৈরি করো।
   9. Text.maxLines ও Text.overflow-এর সঙ্গে TextStyle.overflow-এর পার্থক্য বুঝো।

================================================================================
*/
