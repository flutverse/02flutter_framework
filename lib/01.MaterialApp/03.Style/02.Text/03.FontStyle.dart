import 'package:material_ui/material_ui.dart';

void main() => runApp(const FontStylePracticeApp());

class FontStylePracticeApp extends StatelessWidget {
  const FontStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FontStyle Practice')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Normal style',
                style: TextStyle(fontSize: 24, fontStyle: FontStyle.normal),
              ),
              SizedBox(height: 12),
              Text(
                'Italic style',
                style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic),
              ),
              SizedBox(height: 12),
              Text(
                'Bold and italic',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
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
🇧🇩 1. FONTSTYLE – CONCEPT
================================================================================

📌 FontStyle কী?
   - Font-এর upright বা italic glyph variation নির্বাচন করে।
   - এটি Widget নয়; TextStyle.fontStyle property-তে ব্যবহৃত enum।
   - FontStyle.italic font-এর italic glyph ব্যবহার করে; শুধু text-কে skew করে না।

📌 Important distinction:
   - FontStyle.italic: Font-এর italic typeface/variation নির্বাচন করে।
   - FontVariation.slant: Variable font-এর slant axis control করে।
   - FontStyle ও FontWeight আলাদা; italic slant, font thickness নয়।

================================================================================
🇧🇩 2. FONTSTYLE – ENUM VALUES
================================================================================

1. FontStyle.normal
   - Upright/Roman glyph ব্যবহার করে।
   - TextStyle.fontStyle-এর default behavior।

2. FontStyle.italic
   - Italic type glyph ব্যবহার করে।
   - Font-এ italic face/variation না থাকলে fallback behavior font-এর উপর নির্ভর করে।

📌 Common usage:

TextStyle(fontStyle: FontStyle.normal)
TextStyle(fontStyle: FontStyle.italic)

================================================================================
🇧🇩 3. FONTSTYLE – ENUM PROPERTIES
================================================================================

1. index → int
   - Enum value-এর numeric identifier।
   - normal-এর index 0; italic-এর index 1।

2. name → String
   - Enum value-এর নাম।
   - normal অথবা italic।

3. hashCode → int
   - Object hash code।

📌 Static member:
   - FontStyle.values → List<FontStyle>
   - সব enum value-এর constant list; এটি instance property নয়।

================================================================================
🇧🇩 4. FONTSTYLE – INHERITED ENUM METHODS AND OPERATORS
================================================================================

1. toString() → String
   - Enum value-এর string representation।

2. operator ==(Object other) → bool
   - দুইটি enum value equal কি না পরীক্ষা করে।

📌 FontStyle-এর নিজস্ব interpolation method নেই।
   - TextStyle animation দরকার হলে TextStyle.lerp() ব্যবহার করো।

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Normal text

const Text(
  'Normal',
  style: TextStyle(fontStyle: FontStyle.normal),
);

📌 B. Italic text

const Text(
  'Italic',
  style: TextStyle(fontStyle: FontStyle.italic),
);

📌 C. Bold + italic

const Text(
  'Bold italic',
  style: TextStyle(
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic,
  ),
);

📌 D. Iterate enum values

for (final style in FontStyle.values) {
  debugPrint(style.name);
}

📌 E. Variable font slant
   - FontStyle.italic ও FontVariation.slant-এর পার্থক্য বুঝতে variable font support
     করে এমন font দিয়ে পরীক্ষা করো।

📌 Practice Tasks:
   1. একই Text-এ FontStyle.normal ও FontStyle.italic compare করো।
   2. FontStyle.italic-এর সঙ্গে FontWeight.bold প্রয়োগ করো।
   3. FontStyle.values iterate করে enum name print করো।
   4. Font-এর italic face না থাকলে fallback appearance পরীক্ষা করো।
   5. FontStyle.italic ও FontVariation.slant-এর পার্থক্য লিখে রাখো।

================================================================================
*/
