import 'package:material_ui/material_ui.dart';

const MaterialAccentColor customAccent = MaterialAccentColor(
  0xFF64FFDA,
  <int, Color>{
    100: Color(0xFFA7FFEB),
    200: Color(0xFF64FFDA),
    400: Color(0xFF1DE9B6),
    700: Color(0xFF00BFA5),
  },
);

void main() => runApp(const MaterialAccentColorPracticeApp());

class MaterialAccentColorPracticeApp extends StatelessWidget {
  const MaterialAccentColorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('MaterialAccentColor Practice'),
          backgroundColor: customAccent,
          foregroundColor: Colors.black,
        ),
        body: ListView(
          children: [
            for (final shade in customAccent.keys)
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: customAccent[shade],
                ),
                title: Text('Accent shade $shade'),
                subtitle: Text(
                  'ARGB32: 0x${customAccent[shade]!.toARGB32().toRadixString(16).toUpperCase()}',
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
🇧🇩 1. MATERIALACCENTCOLOR – EXAMPLE BREAKDOWN
================================================================================

1. MaterialAccentColor একটি ColorSwatch<int>।
2. Constructor-এর প্রথম argument primary accent color-এর ARGB32 value।
3. দ্বিতীয় argument shade index ও Color-এর map।
4. Primary value map-এর shade200-এর value-এর সঙ্গে match করে।
5. customAccent.keys দিয়ে available accent shade keys পাওয়া যায়।
6. customAccent[shade] দিয়ে নির্দিষ্ট accent shade পাওয়া যায়।
7. customAccent নিজেও একটি Color; তাই AppBar.backgroundColor-এ সরাসরি ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. MATERIALACCENTCOLOR – CONCEPT
================================================================================

📌 MaterialAccentColor কী?
   - একটি accent color এবং তার সঙ্গে সম্পর্কিত চারটি shade-এর swatch।
   - MaterialAccentColor, ColorSwatch<int> extend করে; তাই এটি নিজেও Color।
   - Colors.tealAccent, Colors.blueAccent ইত্যাদি এর উদাহরণ।

📌 Accent shade index:
   - Valid shade keys: 100, 200, 400, 700।
   - Index যত ছোট, shade তত light।
   - Index যত বড়, shade তত dark।
   - Primary accent color value অবশ্যই shade200-এর value-এর সমান হওয়া উচিত।

📌 MaterialColor-এর সঙ্গে পার্থক্য:
   - MaterialColor: 10টি shade (50–900), base shade500।
   - MaterialAccentColor: 4টি accent shade (100, 200, 400, 700), base shade200।

📌 Material 3 guidance:
   - Material 3 semantic palette-এর জন্য ColorScheme preferred।
   - Accent swatches মূলত legacy Material accent palette; নতুন design system-এ
     ColorScheme roles ব্যবহার করো।

================================================================================
🇧🇩 3. MATERIALACCENTCOLOR – CONSTRUCTOR AND PROPERTIES
================================================================================

📌 Constructor:

const MaterialAccentColor(
  int primary,
  Map<int, Color> swatch,
)

1. primary → int
   - Primary accent color-এর 32-bit ARGB value।
   - swatch-এর key 200-এর Color value-এর সঙ্গে match করতে হবে।

2. swatch → Map<int, Color>
   - Accent shade index ও corresponding Color-এর map।
   - Standard MaterialAccentColor-এ 100, 200, 400 ও 700 key থাকে।

📌 Shade Properties:

1. shade100 → Color
   - সবচেয়ে light accent shade।

2. shade200 → Color
   - Default/base accent shade।

3. shade400 → Color
   - দ্বিতীয় darkest accent shade।

4. shade700 → Color
   - সবচেয়ে dark accent shade।

📌 Inherited ColorSwatch properties:

5. keys → Iterable<int>
   - Available shade keys।

6. operator [](int key) → Color?
   - Shade key দিয়ে Color access করে।
   - Invalid key হলে null।

📌 Inherited Color properties:
   - a, r, g, b: current floating-point channel getters।
   - colorSpace: ColorSpace।
   - alpha, red, green, blue, opacity: deprecated legacy getters।
   - value: deprecated; explicit conversion-এর জন্য toARGB32() ব্যবহার করো।

📌 Inherited Color methods:
   - withValues(): preferred channel update method।
   - toARGB32()
   - computeLuminance()
   - withAlpha(), withRed(), withGreen(), withBlue(): 8-bit channel updates।
   - withOpacity(): deprecated; withValues(alpha: ...) ব্যবহার করো।

================================================================================
🇧🇩 4. MATERIALACCENTCOLOR – RELATED API
================================================================================

1. MaterialColor
   - Ten-shade primary color swatch।

2. ColorSwatch<int>
   - Integer shade key-সহ color swatch-এর base class।

3. Color
   - MaterialAccentColor-এর base color value type।

4. Colors
   - Predefined MaterialAccentColor constants সরবরাহ করে।

5. ColorScheme
   - Material 3 semantic color roles।

6. MaterialAccentColor
   - Accent palette-এর custom swatch তৈরি করে।

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Use a predefined accent color

ColoredBox(
  color: Colors.tealAccent,
  child: const Text('Teal accent'),
);

📌 B. Use an accent shade

ColoredBox(
  color: Colors.tealAccent.shade200,
  child: const Text('Accent shade 200'),
);

📌 C. Access shade by index

final Color? shade = Colors.tealAccent[400];

📌 D. Iterate accent shades

for (final key in Colors.tealAccent.keys) {
  debugPrint('Accent $key: ${Colors.tealAccent[key]}');
}

📌 E. Use accent color as a normal Color

Icon(
  Icons.check_circle,
  color: Colors.greenAccent.shade400,
);

📌 Practice Tasks:
   1. Create a custom MaterialAccentColor with all four shade keys.
   2. Ensure primary matches shade200.
   3. Display shade100, shade200, shade400 and shade700.
   4. Compare Colors.tealAccent and Colors.tealAccent.shade200.
   5. Test an invalid shade key.
   6. Compare MaterialAccentColor with MaterialColor.
   7. Use ColorScheme roles instead of accent swatches in a Material 3 theme.

================================================================================
*/
