import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorIntroApp());

class ColorIntroApp extends StatelessWidget {
  const ColorIntroApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Colors.deepPurple;
    final Color lightColor = Colors.deepPurple.shade100;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Color Introduction'),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ColoredBox(
            color: lightColor,
            child: const Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Color palette',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text('Primary, surface and text colors'),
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
🇧🇩 2. COLOR – CONCEPT AND BASICS
================================================================================

📌 Color কী?
   - Color Flutter UI-এর foreground, background, border, icon, text ও surface-এর
     visual appearance নির্ধারণ করে।
   - Flutter-এর Color একটি immutable value type।
   - Traditional color value-তে Alpha, Red, Green ও Blue channel থাকে।

📌 ARGB:
   - A (Alpha): Transparency/opacity।
   - R (Red): Red channel।
   - G (Green): Green channel।
   - B (Blue): Blue channel।
   - Alpha কম হলে color বেশি transparent হয়।

📌 Color কোথায় ব্যবহার হয়?
   1. TextStyle.color
   2. Icon.color
   3. Container/ColoredBox color
   4. BoxDecoration.color
   5. BorderSide.color
   6. ThemeData ও ColorScheme
   7. Material widget-এর background/foreground properties

📌 Color source:
   - Colors: Flutter-এর predefined Material color constants।
   - Color constructors: Custom color তৈরি।
   - MaterialColor: একটি primary color-এর shade swatch।
   - MaterialAccentColor: Accent shade swatch।
   - ColorScheme: Semantic Material color roles।

📌 Important:
   - শুধুমাত্র background color দেখাতে ColoredBox ব্যবহার করা যায়।
   - Layout, decoration, border বা অন্যান্য feature দরকার হলে Container/DecoratedBox
     ব্যবহার করো।
   - Material 3 app-এ semantic color role-এর জন্য ColorScheme ব্যবহার করা উত্তম।
   - Transparency পরিবর্তনে নতুন code-এ Color.withValues(alpha: ...) ব্যবহার করো;
     withOpacity() deprecated।

================================================================================
🇧🇩 3. COLOR – BASIC API REFERENCE
================================================================================

📌 A. Color

Color
   - Immutable color value type।
   - Color channel ও color space information ধারণ করে।
   - Constructor details পরবর্তী Color_Constructors lesson-এ দেখানো হবে।

📌 B. Colors

Colors
   - Flutter-এর predefined Material color constants।
   - Example:
       Colors.red
       Colors.green
       Colors.blue
       Colors.deepPurple
       Colors.teal
       Colors.transparent
       Colors.black
       Colors.white

📌 C. Color opacity

color.withValues(alpha: 0.5)

   - alpha 0.0 → Fully transparent।
   - alpha 1.0 → Fully opaque।
   - নতুন code-এ withOpacity() ব্যবহার না করে withValues(alpha: ...) ব্যবহার করো।

📌 D. Color swatches

1. MaterialColor
   - Primary shade swatch; যেমন Colors.deepPurple।

2. MaterialAccentColor
   - Accent shade swatch; যেমন Colors.deepPurpleAccent।

📌 E. ColorScheme

ColorScheme
   - Material UI-এর semantic color roles ধারণ করে।
   - primary, onPrimary, secondary, surface, error ইত্যাদি role সরবরাহ করে।
   - ColorScheme-এর বিস্তারিত পরবর্তী ColorScheme lesson-এ।

================================================================================
🇧🇩 4. COLOR USAGE – IMPORTANT NOTES
================================================================================

📌 Foreground বনাম Background:
   - backgroundColor: কোনো surface/container-এর background।
   - foregroundColor: Text, icon বা content-এর default foreground।
   - TextStyle.color: নির্দিষ্ট Text widget-এর color।
   - Icon.color: নির্দিষ্ট Icon widget-এর color।

📌 Shade:
   - MaterialColor-এর shade বিভিন্ন light/dark tone দেয়।
   - যেমন Colors.deepPurple.shade100 থেকে shade900।

📌 Contrast:
   - Text ও background-এর contrast পর্যাপ্ত রাখো।
   - শুধু color দিয়ে error/success/status বোঝানোর বদলে icon বা text label-ও দাও।
   - Accessibility ও readability বিবেচনা করো।

📌 Theme:
   - App-wide semantic color-এর জন্য ThemeData.colorScheme ব্যবহার করো।
   - Widget-specific color override করলে theme-এর consistency বজায় রাখো।

📌 Related lessons:
   - Colors_Class.dart: predefined Colors constants।
   - Color_Constructors.dart: custom Color তৈরি।
   - Material_Colors.dart: MaterialColor swatches।
   - MaterialAccentColor.dart: accent swatches।
   - ColorScheme.dart: semantic Material colors।

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Change a widget color

ColoredBox(
  color: Colors.teal,
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Teal background'),
  ),
);

📌 B. Use a shade

ColoredBox(
  color: Colors.teal.shade100,
  child: const Text('Light teal'),
);

📌 C. Use transparency

ColoredBox(
  color: Colors.teal.withValues(alpha: 0.25),
  child: const Text('Transparent teal'),
);

📌 D. Semantic theme color

final colorScheme = Theme.of(context).colorScheme;

Container(
  color: colorScheme.primaryContainer,
  child: Text(
    'Primary container',
    style: TextStyle(color: colorScheme.onPrimaryContainer),
  ),
);

📌 Practice Tasks:
   1. Colors.red, Colors.teal ও Colors.deepPurple দিয়ে ColoredBox তৈরি করো।
   2. একই MaterialColor-এর shade100, shade500 ও shade900 compare করো।
   3. Alpha 0.2, 0.5 ও 1.0 দিয়ে transparency পরীক্ষা করো।
   4. Text ও background color-এর contrast compare করো।
   5. Theme.of(context).colorScheme ব্যবহার করে semantic UI তৈরি করো।
   6. ColoredBox ও Container(color: ...) ব্যবহারের পার্থক্য পরীক্ষা করো।

================================================================================
*/
