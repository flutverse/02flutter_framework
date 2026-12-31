import 'package:material_ui/material_ui.dart';

const MaterialColor customTeal = MaterialColor(
  0xFF009688,
  <int, Color>{
    50: Color(0xFFE0F2F1),
    100: Color(0xFFB2DFDB),
    200: Color(0xFF80CBC4),
    300: Color(0xFF4DB6AC),
    400: Color(0xFF26A69A),
    500: Color(0xFF009688),
    600: Color(0xFF00897B),
    700: Color(0xFF00796B),
    800: Color(0xFF00695C),
    900: Color(0xFF004D40),
  },
);

void main() => runApp(const MaterialColorPracticeApp());

class MaterialColorPracticeApp extends StatelessWidget {
  const MaterialColorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('MaterialColor Practice'),
          backgroundColor: customTeal,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          children: [
            for (final shade in customTeal.keys)
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: customTeal[shade],
                ),
                title: Text('Shade $shade'),
                subtitle: Text(
                  'ARGB32: 0x${customTeal[shade]!.toARGB32().toRadixString(16).toUpperCase()}',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. MATERIALCOLOR – EXAMPLE BREAKDOWN
================================================================================

1. MaterialColor একটি ColorSwatch<int>।
2. Constructor-এর প্রথম argument primary color-এর 32-bit value।
3. দ্বিতীয় argument shade index ও Color-এর map।
4. Primary value map-এর 500 shade-এর সঙ্গে match করা উচিত।
5. customTeal.keys দিয়ে available shade keys পাওয়া যায়।
6. customTeal[shade] দিয়ে নির্দিষ্ট shade পাওয়া যায়।
7. customTeal নিজেও একটি Color; তাই AppBar.backgroundColor-এ সরাসরি ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. MATERIALCOLOR – CONCEPT
================================================================================

📌 MaterialColor কী?
   - একটি primary Color এবং তার সঙ্গে সম্পর্কিত দশটি shade-এর swatch।
   - MaterialColor, ColorSwatch<int> extend করে; তাই এটি নিজেও Color।
   - Colors.red, Colors.blue, Colors.teal ইত্যাদি MaterialColor-এর উদাহরণ।

📌 Shade index:
   - Valid shade keys: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900।
   - Index যত ছোট, shade তত light।
   - Index যত বড়, shade তত dark।
   - Primary color value অবশ্যই shade500-এর value-এর সমান হওয়া উচিত।

📌 Material 3 guidance:
   - Material 3 application-এর semantic palette-এর জন্য ColorScheme preferred।
   - Legacy ThemeData.primarySwatch-এর পরিবর্তে ColorScheme.fromSeed() ব্যবহার করো।
   - MaterialColor custom palette/legacy API compatibility-এর জন্য এখনো useful।

================================================================================
🇧🇩 3. MATERIALCOLOR – CONSTRUCTOR AND PROPERTIES
================================================================================

📌 Constructor:

const MaterialColor(
  int primary,
  Map<int, Color> swatch,
)

1. primary → int
   - Primary/base color-এর 32-bit ARGB value।
   - swatch-এর key 500-এর Color value-এর সঙ্গে match করতে হবে।

2. swatch → Map<int, Color>
   - Shade index ও corresponding Color-এর map।
   - Standard MaterialColor swatch-এ 50 থেকে 900 পর্যন্ত দশটি shade থাকে।

📌 Own/Inherited Properties:

1. shade50 → Color
   - সবচেয়ে light shade।

2. shade100 → Color
   - দ্বিতীয় light shade।

3. shade200 → Color
   - তৃতীয় light shade।

4. shade300 → Color
   - চতুর্থ light shade।

5. shade400 → Color
   - পঞ্চম light shade।

6. shade500 → Color
   - Default/base shade।

7. shade600 → Color
   - চতুর্থ dark shade।

8. shade700 → Color
   - তৃতীয় dark shade।

9. shade800 → Color
   - দ্বিতীয় dark shade।

10. shade900 → Color
    - সবচেয়ে dark shade।

11. keys → Iterable<int>
    - Swatch-এর valid shade keys।

12. value → int
    - Inherited Color-এর 32-bit ARGB representation।
    - Explicit conversion-এর জন্য toARGB32() ব্যবহার করা যায়।

13. operator [](int key) → Color?
    - নির্দিষ্ট shade key-এর Color ফেরত দেয়।
    - Invalid key হলে null।

📌 Inherited Color properties:
   - a, r, g, b: current floating-point channel getters।
   - colorSpace: ColorSpace।
   - alpha, red, green, blue, opacity: deprecated legacy getters।
   - value: deprecated; toARGB32() ব্যবহার করো।

📌 Inherited Color methods:
   - withValues(): preferred channel update method।
   - withAlpha(), withRed(), withGreen(), withBlue(): 8-bit channel updates।
   - withOpacity(): deprecated; withValues(alpha: ...) ব্যবহার করো।
   - toARGB32()
   - computeLuminance()

================================================================================
🇧🇩 4. MATERIALCOLOR – RELATED API
================================================================================

1. Color
   - MaterialColor-এর base color value type।

2. ColorSwatch<int>
   - Integer shade key-সহ color swatch-এর base class।

3. MaterialAccentColor
   - Accent shade swatch; আলাদা lesson-এ বিস্তারিত।

4. Colors
   - Predefined MaterialColor এবং MaterialAccentColor constants।

5. ColorScheme
   - Material 3 semantic color roles।

6. ThemeData
   - Material app theme configuration।

📌 Migration:

// Legacy Material 2 style
ThemeData(
  primarySwatch: Colors.teal,
);

// Material 3 style
ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
  ),
  useMaterial3: true,
);

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Use a predefined MaterialColor

ColoredBox(
  color: Colors.teal.shade200,
  child: const Text('Teal shade 200'),
);

📌 B. Access shade by index

final Color? shade = Colors.teal[400];

📌 C. Iterate all shades

for (final key in Colors.teal.keys) {
  debugPrint('Shade $key: ${Colors.teal[key]}');
}

📌 D. Use MaterialColor as a Color

AppBar(
  backgroundColor: Colors.teal,
  title: const Text('MaterialColor'),
);

📌 E. Create a ColorScheme from a swatch

final scheme = ColorScheme.fromSwatch(
  primarySwatch: Colors.teal,
);

📌 Practice Tasks:
   1. Create a custom MaterialColor with all ten shade keys.
   2. Ensure primary matches shade500.
   3. Display all shades in a ListView.
   4. Compare Colors.teal and Colors.teal.shade500.
   5. Test an invalid shade key.
   6. Compare MaterialColor with MaterialAccentColor.
   7. Migrate a primarySwatch theme to ColorScheme.fromSeed().

================================================================================
*/
