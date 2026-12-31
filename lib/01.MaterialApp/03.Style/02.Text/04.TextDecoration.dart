import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextDecorationPracticeApp());

class TextDecorationPracticeApp extends StatelessWidget {
  const TextDecorationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final combinedDecoration = TextDecoration.combine([
      TextDecoration.underline,
      TextDecoration.overline,
    ]);

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TextDecoration Practice')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Underline',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.underline,
                ),
              ),
              Text(
                'Line through',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              Text(
                'Overline',
                style: TextStyle(
                  fontSize: 24,
                  decoration: TextDecoration.overline,
                ),
              ),
              Text(
                'Underline and overline',
                style: TextStyle(
                  fontSize: 24,
                  decoration: combinedDecoration,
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
🇧🇩 1. TEXTDECORATION – CONCEPT
================================================================================

📌 TextDecoration কী?
   - Text-এর কাছে linear decoration line আঁকার configuration class।
   - এটি Widget নয়; TextStyle.decoration property-তে ব্যবহার হয়।
   - Underline, overline ও line-through decoration নির্ধারণ করে।

📌 Decoration types:
   - none: কোনো decoration নয়।
   - underline: Text-এর নিচে line।
   - overline: Text-এর উপরে line।
   - lineThrough: Text-এর মাঝখান দিয়ে line।

📌 Important:
   - TextDecoration enum নয়; এটি class এবং এর static constants আছে।
   - একাধিক decoration combine করতে TextDecoration.combine() ব্যবহার করো।
   - TextDecoration.underline | TextDecoration.overline ব্যবহার কোরো না;
     TextDecoration-এর bitwise OR operator নেই।

================================================================================
🇧🇩 2. TEXTDECORATION – CONSTANTS
================================================================================

1. TextDecoration.none
   - কোনো decoration আঁকে না।

2. TextDecoration.underline
   - প্রতিটি text line-এর নিচে decoration আঁকে।

3. TextDecoration.overline
   - প্রতিটি text line-এর উপরে decoration আঁকে।

4. TextDecoration.lineThrough
   - প্রতিটি text line-এর মাঝখান দিয়ে decoration আঁকে।

================================================================================
🇧🇩 3. TEXTDECORATION – CONSTRUCTOR AND PROPERTIES
================================================================================

📌 Factory constructor:

TextDecoration.combine(List<TextDecoration> decorations)

   - একাধিক TextDecoration-এর union তৈরি করে।
   - Example:

TextDecoration.combine([
  TextDecoration.underline,
  TextDecoration.overline,
]);

📌 Property:

1. maskValue → int
   - Decoration-গুলোর bit mask representation।
   - সাধারণ application code-এ সরাসরি modify করার প্রয়োজন হয় না।

================================================================================
🇧🇩 4. TEXTDECORATION – METHODS AND OPERATORS
================================================================================

1. contains(TextDecoration other) → bool
   - Current decoration অন্য decoration-টি অন্তর্ভুক্ত করে কি না পরীক্ষা করে।

2. toString() → String
   - Decoration-এর string representation।

3. operator ==(Object other) → bool
   - দুইটি decoration equal কি না পরীক্ষা করে।

4. hashCode → int
   - Object hash code।

================================================================================
🇧🇩 5. RELATED API AND EXTRA LEARNING
================================================================================

📌 A. TextStyle integration

TextStyle(
  decoration: TextDecoration.underline,
  decorationColor: Colors.teal,
  decorationStyle: TextDecorationStyle.wavy,
  decorationThickness: 2,
);

📌 B. Multiple decorations

const combined = TextDecoration.combine([
  TextDecoration.underline,
  TextDecoration.overline,
]);

📌 C. Check decoration

final hasUnderline = combined.contains(TextDecoration.underline);

📌 Related APIs:
   - TextStyle.decoration
   - TextStyle.decorationColor
   - TextStyle.decorationStyle
   - TextStyle.decorationThickness
   - TextDecorationStyle

📌 Practice Tasks:
   1. TextDecoration.none দিয়ে কোনো line ছাড়াই Text দেখাও।
   2. underline, overline ও lineThrough compare করো।
   3. TextDecoration.combine() দিয়ে underline ও overline একসঙ্গে ব্যবহার করো।
   4. contains() দিয়ে combined decoration পরীক্ষা করো।
   5. decorationColor ও decorationThickness পরিবর্তন করো।
   6. TextDecorationStyle-এর solid, dotted, dashed ও wavy values পরীক্ষা করো।

================================================================================
*/
