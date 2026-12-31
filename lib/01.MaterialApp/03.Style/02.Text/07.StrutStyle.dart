import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const StrutStylePracticeApp());

class StrutStylePracticeApp extends StatelessWidget {
  const StrutStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('StrutStyle Practice')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: RichText(
              strutStyle: const StrutStyle(
                fontFamily: 'Roboto',
                fontSize: 24,
                height: 1.5,
                leading: 0.2,
                forceStrutHeight: true,
              ),
              text: const TextSpan(
                text: 'First line\n',
                style: TextStyle(fontSize: 16),
                children: [
                  TextSpan(
                    text: 'Second line\n',
                    style: TextStyle(fontSize: 30),
                  ),
                  TextSpan(
                    text: 'Third line',
                    style: TextStyle(fontSize: 16),
                  ),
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

1. RichText একটি paragraph render করে এবং strutStyle parameter গ্রহণ করে।
2. StrutStyle fontSize: 24 দিয়ে strut-এর font metrics নির্ধারণ করে।
3. height: 1.5 line-এর minimum height multiplier নির্ধারণ করে।
4. leading: 0.2 অতিরিক্ত line spacing যোগ করে; এটি fontSize-এর multiplier।
5. forceStrutHeight: true হলে paragraph-এর প্রতিটি line strut-এর height অনুসরণ করে।
6. TextSpan-এর দ্বিতীয় line-এ fontSize 30 হলেও forceStrutHeight-এর কারণে line height
   strut metrics দ্বারা নিয়ন্ত্রিত হয়।
7. TextStyle ও StrutStyle-এর font family/metrics আলাদা হতে পারে; strut glyph আঁকে না,
   এটি line metrics নির্ধারণে সাহায্য করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – STRUTSTYLE
================================================================================

📌 StrutStyle কী?
   - Paragraph-এর প্রতিটি line-এর জন্য minimum line height নির্ধারণ করে।
   - এটি font metrics-এর উপর ভিত্তি করে invisible strut তৈরি করে।
   - Strut নিজে কোনো glyph/text আঁকে না; line-এর ascent, descent ও leading-এর
     minimum metrics নির্ধারণ করে।

📌 কোথায় ব্যবহার হয়?
   - Text.strutStyle
   - RichText.strutStyle
   - Text.rich() এর strutStyle parameter
   - TextPainter-এর paragraph style configuration

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. fontFamily ও fontFamilyFallback strut metrics-এর font নির্বাচন করে।
   2. fontSize default 14 logical pixels।
   3. height fontSize-এর multiplier হিসেবে minimum line height নির্ধারণ করে।
   4. leading fontSize-এর multiplier হিসেবে অতিরিক্ত vertical space যোগ করে।
   5. leading-এর অর্ধেক line-এর উপরে ও অর্ধেক নিচে যোগ হয়।
   6. leadingDistribution height multiplier-এর অতিরিক্ত space কীভাবে ভাগ হবে তা নির্ধারণ করে।
   7. forceStrutHeight true হলে সব line strut height ব্যবহার করে; বড় glyph overlap করতে পারে।
   8. fontSize না দিলে height/leading multiplier-এর কার্যকারিতা সীমিত থাকে।
   9. fontSize positive হতে হবে; leading null অথবা zero/positive হতে হবে।
   10. StrutStyle immutable; configuration পরিবর্তন করতে নতুন instance তৈরি করো।

📌 StrutStyle বনাম TextStyle.height:
   - TextStyle.height নির্দিষ্ট text run-এর line height প্রভাবিত করে।
   - StrutStyle পুরো paragraph-এর line-এর minimum metrics নির্ধারণ করে।
   - forceStrutHeight true হলে text run-এর নিজস্ব metrics override হতে পারে।

📌 শেখার লক্ষ্য:
   - Minimum line height বোঝা।
   - height ও leading-এর পার্থক্য বোঝা।
   - forceStrutHeight-এর প্রভাব বোঝা।
   - Mixed font size-এ consistent line spacing তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – STRUTSTYLE
================================================================================

📌 A. StrutStyle constructor

const StrutStyle({
  String? fontFamily,
  List<String>? fontFamilyFallback,
  double? fontSize,
  double? height,
  TextLeadingDistribution? leadingDistribution,
  double? leading,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
  bool? forceStrutHeight,
  String? debugLabel,
  String? package,
})

1. fontFamily → String?
   - Strut metrics হিসাবের preferred font family।

2. fontFamilyFallback → List<String>?
   - Primary font না পাওয়া গেলে fallback font family-এর ordered list।

3. fontSize → double?
   - Strut metrics-এর base font size।
   - Default 14 logical pixels।
   - Positive এবং non-zero হতে হবে।

4. height → double?
   - Font size-এর multiplier হিসেবে minimum line height নির্ধারণ করে।
   - null হলে font metrics অনুযায়ী ascent/descent/leading ব্যবহার হয়।

5. leadingDistribution → TextLeadingDistribution?
   - height multiplier থেকে পাওয়া অতিরিক্ত vertical space line-এর উপরে/নিচে কীভাবে
     distribute হবে তা নির্ধারণ করে।
   - null হলে paragraph TextHeightBehavior-এর leading distribution ব্যবহার হয়।

6. leading → double?
   - Font size-এর multiplier হিসেবে অতিরিক্ত line spacing।
   - null হলে font-defined leading ব্যবহার হয়।
   - Zero বা positive হতে হবে।

7. fontWeight → FontWeight?
   - Strut metrics-এর font weight।

8. fontStyle → FontStyle?
   - Strut metrics-এর font style; normal/italic।

9. forceStrutHeight → bool?
   - true হলে সব line strut height অনুযায়ী layout হয়।
   - Default false।

10. debugLabel → String?
    - Debugging/diagnostic label।

11. package → String?
    - Package-এর bundled font ব্যবহার করলে package name।
    - fontFamily-এর সঙ্গে package path তৈরি করে।

📌 B. StrutStyle.fromTextStyle()

StrutStyle.fromTextStyle(
  TextStyle textStyle, {
  String? fontFamily,
  List<String>? fontFamilyFallback,
  double? fontSize,
  double? height,
  TextLeadingDistribution? leadingDistribution,
  double? leading,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
  bool? forceStrutHeight,
  String? debugLabel,
  String? package,
})

   - Existing TextStyle-এর equivalent properties থেকে StrutStyle তৈরি করে।
   - Named parameters দিলে সেগুলো TextStyle-এর corresponding value override করে।
   - TextStyle-এ leading ও forceStrutHeight নেই; এগুলো আলাদাভাবে set করতে হয়।

================================================================================
🇧🇩 4.1 STRUTSTYLE – PROPERTIES
================================================================================

1. debugLabel → String?
   - Human-readable diagnostic label।

2. fontFamily → String?
   - Strut metrics-এর font family।

3. fontFamilyFallback → List<String>?
   - Fallback font family list।

4. fontSize → double?
   - Base font size; default 14 logical pixels।

5. fontStyle → FontStyle?
   - Normal/italic font style।

6. fontWeight → FontWeight?
   - Font weight; default FontWeight.w400।

7. forceStrutHeight → bool?
   - Strut height force করবে কি না; default false।

8. height → double?
   - Minimum line height multiplier।

9. leading → double?
   - Additional leading multiplier।

10. leadingDistribution → TextLeadingDistribution?
    - Height-এর extra vertical space distribution।

📌 StrutStyle-এর মধ্যে নেই:
   - minHeight
   - fullLeading
   - strutEnabled
   - placement
   - এগুলো StrutStyle-এর constructor/property নয়।

================================================================================
🇧🇩 4.2 STRUTSTYLE – METHODS AND CONSTANTS
================================================================================

1. compareTo(StrutStyle other) → RenderComparison
   - অন্য StrutStyle-এর সঙ্গে rendering difference তুলনা করে।

2. inheritFromTextStyle(TextStyle? other) → StrutStyle
   - Current StrutStyle-এর null properties অন্য TextStyle-এর corresponding
     properties দিয়ে পূরণ করে।
   - other null হলে current StrutStyle ফেরত দেয়।

3. merge(StrutStyle? other) → StrutStyle
   - Current StrutStyle ও অন্য StrutStyle merge করে।
   - other null হলে current instance ফেরত দেয়।

4. StrutStyle.disabled → StrutStyle
   - Text layout-এ কোনো প্রভাব না ফেলা disabled StrutStyle constant।

5. operator ==(Object other) → bool
   - Value equality পরীক্ষা করে।

6. hashCode → int
   - Object hash code।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Text
   - strutStyle parameter দিয়ে line metrics configure করে।

2. RichText
   - Rich text paragraph-এর strutStyle configure করে।

3. TextStyle
   - Text run-এর font appearance ও height configure করে।

4. TextLeadingDistribution
   - Height multiplier-এর extra leading distribution নির্ধারণ করে।

5. TextHeightBehavior
   - Paragraph-এর first/last line height ও leading distribution behavior configure করে।

6. FontWeight
   - Strut metrics-এর font weight নির্ধারণ করে।

7. FontStyle
   - Strut metrics-এর font style নির্ধারণ করে।

8. TextPainter
   - Text layout/painting-এর lower-level API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic strut

const StrutStyle(
  fontSize: 20,
  height: 1.4,
);

📌 B. Force uniform line height

const StrutStyle(
  fontSize: 20,
  height: 1.5,
  forceStrutHeight: true,
);

📌 C. Add leading

const StrutStyle(
  fontSize: 18,
  leading: 0.3,
);

📌 D. Use font metrics

const StrutStyle(
  fontFamily: 'Roboto',
  fontSize: 20,
  fontWeight: FontWeight.w700,
  fontStyle: FontStyle.italic,
);

📌 E. Create from TextStyle

final strut = StrutStyle.fromTextStyle(
  const TextStyle(
    fontFamily: 'Roboto',
    fontSize: 18,
    height: 1.5,
    fontWeight: FontWeight.w600,
  ),
  leading: 0.2,
);

📌 F. Merge styles

final merged = const StrutStyle(
  fontSize: 18,
).merge(
  const StrutStyle(
    height: 1.5,
    leading: 0.2,
  ),
);

📌 G. Disable strut

const StrutStyle.disabled;

📌 H. Compare with TextStyle.height
   - একই paragraph-এ TextStyle.height এবং StrutStyle.height পরিবর্তন করে line metrics
     compare করো।
   - forceStrutHeight true/false করে বড় font-size-এর glyph overlap observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- StrutStyle
- Text
- RichText
- TextSpan
- TextStyle
- TextLeadingDistribution
- TextHeightBehavior
- FontWeight
- FontStyle
- TextPainter
- RenderComparison

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and compare line spacing.
2. Change fontSize to 18, 24 and 30.
3. Change height to 1.0, 1.5 and 2.0.
4. Change leading to 0.0 and 0.3.
5. Compare forceStrutHeight true and false.
6. Use mixed TextSpan font sizes and observe line metrics.
7. Use StrutStyle.fromTextStyle().
8. Compare inheritFromTextStyle() and merge().
9. Test fontFamily and fontFamilyFallback.
10. Build a paragraph with consistent line height and readable accessibility text.

================================================================================
*/
