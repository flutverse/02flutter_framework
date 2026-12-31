import 'package:material_ui/material_ui.dart';

void main() => runApp(const FontWeightPracticeApp());

class FontWeightPracticeApp extends StatelessWidget {
  const FontWeightPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FontWeight Practice')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final weight in FontWeight.values)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  'Font weight ${weight.value}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: weight,
                  ),
                ),
              ),
            const Divider(),
            const Text(
              'Custom weight 650',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight(650),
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
🇧🇩 1. FONTWEIGHT – CONCEPT
================================================================================

📌 FontWeight কী?
   - Text glyph কতটা thick বা thin হবে তা নির্ধারণ করে।
   - এটি Widget নয়; TextStyle-এর fontWeight property-তে ব্যবহৃত immutable class।
   - Font-এর supported weight অনুযায়ী rendering engine glyph weight নির্বাচন করে।

📌 Conventional 9-point scale:
   - w100: Thin
   - w200: Extra light
   - w300: Light
   - w400: Normal / Regular
   - w500: Medium
   - w600: Semi-bold
   - w700: Bold
   - w800: Extra-bold
   - w900: Black

📌 Custom weight:
   - FontWeight constructor-এর value range 1–1000।
   - Variable font-এর wght axis arbitrary weight support করতে পারে।
   - Font custom weight support না করলে nearest available weight ব্যবহার হতে পারে।

📌 Important aliases:
   - FontWeight.normal == FontWeight.w400
   - FontWeight.bold == FontWeight.w700

================================================================================
🇧🇩 2. FONTWEIGHT – CONSTRUCTOR
================================================================================

const FontWeight(int value)

1. value → int
   - Required positional parameter।
   - Valid range: 1–1000।
   - Glyph thickness/weight নির্ধারণ করে।

📌 Example:

const FontWeight regular = FontWeight(400);
const FontWeight semiBold = FontWeight(600);
const FontWeight custom = FontWeight(650);

================================================================================
🇧🇩 3. FONTWEIGHT – PROPERTIES AND CONSTANTS
================================================================================

📌 Instance Properties:

1. index → int
   - Deprecated; এটি 0–8 range-এর encoded index, actual weight value নয়।
   - নতুন code-এ value ব্যবহার করো।

2. value → int
   - Font weight-এর thickness value।

📌 Static Constants:

1. FontWeight.w100
   - Thin; সবচেয়ে light।

2. FontWeight.w200
   - Extra light।

3. FontWeight.w300
   - Light।

4. FontWeight.w400
   - Normal / regular।

5. FontWeight.w500
   - Medium।

6. FontWeight.w600
   - Semi-bold।

7. FontWeight.w700
   - Bold।

8. FontWeight.w800
   - Extra-bold।

9. FontWeight.w900
   - Black; সবচেয়ে thick standard constant।

10. FontWeight.normal
    - FontWeight.w400-এর alias।

11. FontWeight.bold
    - FontWeight.w700-এর alias।

12. FontWeight.values → List<FontWeight>
    - সব nine standard font weight-এর list।

================================================================================
🇧🇩 4. FONTWEIGHT – METHODS AND OPERATORS
================================================================================

1. FontWeight.lerp(FontWeight? a, FontWeight? b, double t) → FontWeight?
   - দুইটি FontWeight-এর মধ্যে linear interpolation করে।
   - t = 0 হলে a, t = 1 হলে b-এর কাছাকাছি result।

2. toString() → String
   - FontWeight-এর string representation।

3. operator ==(Object other) → bool
   - দুইটি FontWeight value equal কি না পরীক্ষা করে।

4. hashCode → int
   - Object hash code।

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Apply a named weight

const Text(
  'Bold text',
  style: TextStyle(fontWeight: FontWeight.bold),
);

📌 B. Apply a numeric standard weight

const Text(
  'Medium text',
  style: TextStyle(fontWeight: FontWeight.w500),
);

📌 C. Custom weight

const Text(
  'Custom weight',
  style: TextStyle(fontWeight: FontWeight(650)),
);

📌 D. Iterate standard weights

for (final weight in FontWeight.values) {
  debugPrint('Weight: ${weight.value}');
}

📌 E. Compare aliases

FontWeight.normal == FontWeight.w400;
FontWeight.bold == FontWeight.w700;

📌 Practice Tasks:
   1. একই Text-এ w100 থেকে w900 পর্যন্ত সব weight compare করো।
   2. normal ও w400 compare করো।
   3. bold ও w700 compare করো।
   4. FontWeight(650) দিয়ে custom weight পরীক্ষা করো।
   5. FontWeight.values iterate করে সব standard weight display করো।
   6. FontWeight.lerp() দিয়ে weight transition তৈরি করো।
   7. ভিন্ন font family-তে একই weight-এর appearance compare করো।

================================================================================
*/
