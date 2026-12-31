import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextDecorationStylePracticeApp());

class TextDecorationStylePracticeApp extends StatelessWidget {
  const TextDecorationStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TextDecorationStyle Practice')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Solid',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.solid,
                ),
              ),
              Text(
                'Double',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.double,
                ),
              ),
              Text(
                'Dotted',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.dotted,
                ),
              ),
              Text(
                'Dashed',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.dashed,
                ),
              ),
              Text(
                'Wavy',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.wavy,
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
🇧🇩 1. TEXTDECORATIONSTYLE – CONCEPT
================================================================================

📌 TextDecorationStyle কী?
   - Text decoration line কীভাবে আঁকা হবে তা নির্ধারণ করে।
   - এটি Widget নয়; TextStyle.decorationStyle property-তে ব্যবহৃত enum।
   - Underline, overline বা line-through-এর visual pattern পরিবর্তন করে।

📌 Important:
   - Decoration style দেখা যাবে তখনই, যখন TextStyle.decoration-এ কোনো decoration থাকবে।
   - TextDecorationStyle ও TextDecoration আলাদা:
       TextDecoration      → কোন line আঁকবে।
       TextDecorationStyle → line কীভাবে আঁকবে।

================================================================================
🇧🇩 2. TEXTDECORATIONSTYLE – ENUM VALUES
================================================================================

1. TextDecorationStyle.solid
   - একটি continuous solid line আঁকে।

2. TextDecorationStyle.double
   - দুটি parallel line আঁকে।

3. TextDecorationStyle.dotted
   - Dotted line আঁকে।

4. TextDecorationStyle.dashed
   - Dashed line আঁকে।

5. TextDecorationStyle.wavy
   - Sinusoidal/wavy line আঁকে।

================================================================================
🇧🇩 3. TEXTDECORATIONSTYLE – ENUM PROPERTIES
================================================================================

1. index → int
   - Enum value-এর numeric identifier।

2. name → String
   - Enum value-এর নাম: solid, double, dotted, dashed বা wavy।

3. hashCode → int
   - Object hash code।

📌 Static member:
   - TextDecorationStyle.values → List<TextDecorationStyle>
   - সব enum value-এর constant list; এটি instance property নয়।

================================================================================
🇧🇩 4. TEXTDECORATIONSTYLE – INHERITED ENUM METHODS AND OPERATORS
================================================================================

1. toString() → String
   - Enum value-এর string representation।

2. operator ==(Object other) → bool
   - দুইটি enum value equal কি না পরীক্ষা করে।

📌 TextDecorationStyle-এর নিজস্ব interpolation method নেই।
   - Animated text decoration প্রয়োজন হলে TextStyle.lerp() ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API AND EXTRA LEARNING
================================================================================

📌 A. Wavy underline

const Text(
  'Wavy underline',
  style: TextStyle(
    decoration: TextDecoration.underline,
    decorationStyle: TextDecorationStyle.wavy,
    decorationColor: Colors.teal,
  ),
);

📌 B. Dotted line-through

const Text(
  'Dotted line through',
  style: TextStyle(
    decoration: TextDecoration.lineThrough,
    decorationStyle: TextDecorationStyle.dotted,
  ),
);

📌 C. Change decoration color and thickness

const Text(
  'Custom decoration',
  style: TextStyle(
    decoration: TextDecoration.underline,
    decorationStyle: TextDecorationStyle.dashed,
    decorationColor: Colors.teal,
    decorationThickness: 2,
  ),
);

📌 D. Iterate enum values

for (final style in TextDecorationStyle.values) {
  debugPrint(style.name);
}

📌 Related APIs:
   - TextStyle.decoration
   - TextStyle.decorationColor
   - TextStyle.decorationStyle
   - TextStyle.decorationThickness
   - TextDecoration

📌 Practice Tasks:
   1. একই underline-এ solid, double, dotted, dashed ও wavy compare করো।
   2. TextDecoration.lineThrough-এর সঙ্গে dotted style ব্যবহার করো।
   3. decorationColor পরিবর্তন করো।
   4. decorationThickness পরিবর্তন করো।
   5. TextDecorationStyle.values iterate করে সব enum name দেখাও।
   6. TextDecoration ও TextDecorationStyle-এর দায়িত্ব আলাদা করে ব্যাখ্যা করো।

================================================================================
*/
