import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorsClassPracticeApp());

class ColorsClassPracticeApp extends StatelessWidget {
  const ColorsClassPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Colors Class Practice')),
        body: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemCount: Colors.primaries.length,
          itemBuilder: (context, index) {
            final color = Colors.primaries[index];

            return ColoredBox(
              color: color.shade500,
              child: Center(
                child: Text(
                  'Primary $index',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. COLORS CLASS – CONCEPT
================================================================================

📌 Colors class কী?
   - Flutter Material library-এর predefined Color ও ColorSwatch constants-এর collection।
   - এটি abstract final class; instance তৈরি করার জন্য নয়।
   - Colors.red, Colors.teal, Colors.black54 ইত্যাদি static constant সরবরাহ করে।

📌 Color palette:
   1. Primary swatches:
      - MaterialColor type।
      - সাধারণ shade: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900।
      - 50 সবচেয়ে light; 900 সবচেয়ে dark।
      - Base swatch color সাধারণত shade500।

   2. Accent swatches:
      - MaterialAccentColor type।
      - Shade: 100, 200, 400, 700।

   3. Blacks and whites:
      - Common opacity-সহ black/white constants।
      - যেমন black54 = black with 54% opacity।

📌 Important:
   - Colors.blue সরাসরি একটি Color হিসেবে ব্যবহার করা যায়।
   - Colors.blue.shade400 বা Colors.blue[400] দিয়ে নির্দিষ্ট shade নেওয়া যায়।
   - Colors.primaries-এ grey ও blueGrey-সহ Material primary swatches থাকে।
   - Colors.accents Material accent swatches দেয়।
   - Material component-এর semantic color-এর জন্য Theme.of(context).colorScheme
     ব্যবহার করা উত্তম।

================================================================================
🇧🇩 3. COLORS CLASS – STATIC CONSTANTS AND GETTERS
================================================================================

📌 A. Primary color swatches – MaterialColor

1. Colors.red
2. Colors.pink
3. Colors.purple
4. Colors.deepPurple
5. Colors.indigo
6. Colors.blue
7. Colors.lightBlue
8. Colors.cyan
9. Colors.teal
10. Colors.green
11. Colors.lightGreen
12. Colors.lime
13. Colors.yellow
14. Colors.amber
15. Colors.orange
16. Colors.deepOrange
17. Colors.brown
18. Colors.grey
19. Colors.blueGrey

📌 B. Accent color swatches – MaterialAccentColor

1. Colors.redAccent
2. Colors.pinkAccent
3. Colors.purpleAccent
4. Colors.deepPurpleAccent
5. Colors.indigoAccent
6. Colors.blueAccent
7. Colors.lightBlueAccent
8. Colors.cyanAccent
9. Colors.tealAccent
10. Colors.greenAccent
11. Colors.lightGreenAccent
12. Colors.limeAccent
13. Colors.yellowAccent
14. Colors.amberAccent
15. Colors.orangeAccent
16. Colors.deepOrangeAccent

📌 C. Black constants – Color

1. Colors.black
2. Colors.black87
3. Colors.black54
4. Colors.black45
5. Colors.black38
6. Colors.black26
7. Colors.black12

📌 D. White constants – Color

1. Colors.white
2. Colors.white70
3. Colors.white60
4. Colors.white54
5. Colors.white38
6. Colors.white30
7. Colors.white24
8. Colors.white12
9. Colors.white10

📌 E. Transparent

1. Colors.transparent
   - Fully transparent Color।

📌 F. Collection constants

1. Colors.primaries → List<MaterialColor>
   - Material primary color swatches; grey ও blueGrey-সহ।

2. Colors.accents → List<MaterialAccentColor>
   - Material accent color swatches।

================================================================================
🇧🇩 4. MATERIALCOLOR AND MATERIALACCENTCOLOR – SHADE ACCESS
================================================================================

📌 A. MaterialColor

MaterialColor
   - Primary color swatch।
   - Colors.red, Colors.teal ইত্যাদি এর উদাহরণ।

   Available shade accessors:
   - shade50
   - shade100
   - shade200
   - shade300
   - shade400
   - shade500
   - shade600
   - shade700
   - shade800
   - shade900

📌 B. MaterialAccentColor

MaterialAccentColor
   - Accent color swatch।
   - Colors.redAccent, Colors.tealAccent ইত্যাদি এর উদাহরণ।

   Available shade accessors:
   - shade100
   - shade200
   - shade400
   - shade700

📌 C. Index access

final Color selected = Colors.teal[400]!;

   - ColorSwatch index access nullable Color ফেরত দিতে পারে; valid shade-এর ক্ষেত্রে
     null assertion ব্যবহার করা যায়।

📌 D. Base color

final Color base = Colors.teal;
final Color shade = Colors.teal.shade500;

   - MaterialColor swatch নিজেও Color; এটি shade500-এর সমতুল্য।

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Use a base color

ColoredBox(
  color: Colors.teal,
  child: const Text('Teal'),
);

📌 B. Use a primary shade

ColoredBox(
  color: Colors.teal.shade100,
  child: const Text('Light teal'),
);

📌 C. Use an accent shade

ColoredBox(
  color: Colors.tealAccent.shade200,
  child: const Text('Teal accent'),
);

📌 D. Use a swatch list

final List<MaterialColor> palettes = Colors.primaries;

📌 E. Use black/white opacity constants

Container(
  color: Colors.black54,
  child: const Text(
    'Text on translucent black',
    style: TextStyle(color: Colors.white),
  ),
);

📌 F. Prefer semantic theme colors

final scheme = Theme.of(context).colorScheme;

Container(
  color: scheme.primaryContainer,
  child: Text(
    'Primary container',
    style: TextStyle(color: scheme.onPrimaryContainer),
  ),
);

📌 Practice Tasks:
   1. Display all Colors.primaries swatches.
   2. Display all Colors.accents swatches.
   3. Compare shade50, shade500 and shade900.
   4. Compare accent shades 100, 200, 400 and 700.
   5. Compare black54, black87 and white70.
   6. Use Colors.transparent to test transparent backgrounds.
   7. Compare absolute Colors constants with ColorScheme semantic roles.

================================================================================
*/
