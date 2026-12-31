import 'package:material_ui/material_ui.dart';

void main() => runApp(const ColorConstructorsApp());

class ColorConstructorsApp extends StatelessWidget {
  const ColorConstructorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color hexColor = Color(0xFF26A69A);
    const Color fromColor = Color.from(
      alpha: 1,
      red: 0.1490,
      green: 0.6510,
      blue: 0.6039,
    );
    const Color argbColor = Color.fromARGB(255, 38, 166, 154);
    const Color rgboColor = Color.fromRGBO(38, 166, 154, 1);

    const colors = [
      hexColor,
      fromColor,
      argbColor,
      rgboColor,
    ];

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Color Constructors Practice')),
        body: ListView.builder(
          itemCount: colors.length,
          itemBuilder: (context, index) {
            final color = colors[index];

            return ListTile(
              leading: CircleAvatar(backgroundColor: color),
              title: Text('Color constructor ${index + 1}'),
              subtitle: Text(
                'ARGB32: 0x${color.toARGB32().toRadixString(16).toUpperCase()}',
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
🇧🇩 1. COLOR – CONSTRUCTOR EXAMPLE BREAKDOWN
================================================================================

1. Color(0xFF26A69A) hexadecimal ARGB value থেকে Color তৈরি করে।
2. Color.from() floating-point alpha/red/green/blue channel ব্যবহার করে।
3. Color.fromARGB() integer ARGB channel ব্যবহার করে।
4. Color.fromRGBO() integer RGB channel ও opacity ব্যবহার করে।
5. একই color চারভাবে তৈরি করা হয়েছে।
6. toARGB32() explicit 32-bit ARGB representation দেয়।

================================================================================
🇧🇩 2. COLOR – CONSTRUCTORS
================================================================================

📌 A. Color(int value)

const Color color = Color(0xFF26A69A);

   - Lower 32 bits থেকে sRGB color তৈরি করে।
   - Format: 0xAARRGGBB।
   - AA = Alpha, RR = Red, GG = Green, BB = Blue।
   - Full 8 hexadecimal digits ব্যবহার করো।
   - 0xFFFFFF দিলে alpha byte 0 হওয়ায় color transparent হবে।
   - 0xFFFFFFFF দিলে fully opaque white হবে।

📌 B. Color.from()

const Color color = Color.from(
  alpha: 1.0,
  red: 0.1490,
  green: 0.6510,
  blue: 0.6039,
  colorSpace: ColorSpace.sRGB,
);

   - Floating-point channel values ব্যবহার করে।
   - alpha/red/green/blue-এর range 0.0–1.0।
   - colorSpace default ColorSpace.sRGB।
   - Wide-gamut color space প্রয়োজন হলে colorSpace নির্দিষ্ট করা যায়।

📌 C. Color.fromARGB()

const Color color = Color.fromARGB(255, 38, 166, 154);

   - চারটি integer channel নেয়।
   - Signature: Color.fromARGB(int a, int r, int g, int b)
   - প্রতিটি channel-এর lower 8 bits ব্যবহার হয়।
   - সাধারণ range: 0–255।

📌 D. Color.fromRGBO()

const Color color = Color.fromRGBO(38, 166, 154, 1.0);

   - Red, Green, Blue integer channel এবং Opacity double নেয়।
   - Signature: Color.fromRGBO(int r, int g, int b, double opacity)
   - RGB channel range: 0–255।
   - opacity range: 0.0–1.0।

================================================================================
🇧🇩 3. COLOR – IMPORTANT PROPERTIES
================================================================================

1. a → double
   - Current alpha channel; 0.0–1.0।

2. r → double
   - Current red channel; 0.0–1.0।

3. g → double
   - Current green channel; 0.0–1.0।

4. b → double
   - Current blue channel; 0.0–1.0।

5. colorSpace → ColorSpace
   - Color-এর color space।

6. alpha → int (deprecated)
   - Legacy 8-bit alpha channel; 0–255।

7. red → int (deprecated)
   - Legacy 8-bit red channel; 0–255।

8. green → int (deprecated)
   - Legacy 8-bit green channel; 0–255।

9. blue → int (deprecated)
   - Legacy 8-bit blue channel; 0–255।

10. opacity → double (deprecated)
    - Legacy alpha channel-এর 0.0–1.0 representation; a ব্যবহার করো।

11. value → int (deprecated)
    - Explicit 32-bit representation-এর জন্য toARGB32() ব্যবহার করো।

================================================================================

🇧🇩 4. COLOR – IMPORTANT METHODS
================================================================================

1. withValues({
     double? alpha,
     double? red,
     double? green,
     double? blue,
     ColorSpace? colorSpace,
   }) → Color
   - Selected color channel update করে নতুন Color ফেরত দেয়।
   - নতুন code-এ opacity/channel update-এর জন্য preferred method।

2. toARGB32() → int
   - Color-এর 32-bit ARGB representation ফেরত দেয়।

3. computeLuminance() → double
   - Relative brightness value 0.0–1.0 ফেরত দেয়।
   - Contrast/accessibility analysis-এ ব্যবহার হয়।

4. Color.alphaBlend(Color foreground, Color background) → Color
   - Transparent foreground color background-এর উপর blend করে।

5. Color.getAlphaFromOpacity(double opacity) → int
   - Opacity থেকে 8-bit alpha value হিসাব করে।

6. Color.lerp(Color? x, Color? y, double t) → Color?
   - দুইটি color-এর মধ্যে linear interpolation করে।

📌 Deprecated API:
   - withOpacity(double) deprecated → withValues(alpha: ...) ব্যবহার করো।
   - value 32-bit ARGB value দেয়; serialization-এর জন্য toARGB32() ব্যবহার করো।

📌 Channel update methods:
   - withAlpha(), withRed(), withGreen() ও withBlue() এখনো available।
   - Color space/channel precision বজায় রেখে একাধিক component update করতে withValues()
     ব্যবহার করা যায়।

================================================================================
🇧🇩 5. COLORSPACE – IMPORTANT ENUM VALUES
================================================================================

ColorSpace.sRGB
   - Standard RGB color space।
   - Color constructor ও from() constructor-এর default।

ColorSpace.extendedSRGB
   - Extended sRGB color space।

ColorSpace.displayP3
   - Display P3 wide-gamut color space।

📌 ColorSpace-এর available values SDK version অনুযায়ী যাচাই করো; এই list-কে complete
   enum inventory হিসেবে ধরো না।

================================================================================
🇧🇩 6. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Alpha transparency

const Color translucent = Color.fromARGB(128, 38, 166, 154);

📌 B. Change alpha withValues

final Color translucent = Colors.teal.withValues(alpha: 0.3);

📌 C. Change one channel

final Color customTeal = Colors.teal.withValues(
  red: 0.2,
  green: 0.4,
);

📌 D. Convert to ARGB32

final int argb32 = Colors.teal.toARGB32();

📌 E. Blend two colors

final Color blended = Color.alphaBlend(
  Colors.black.withValues(alpha: 0.2),
  Colors.white,
);

📌 F. Interpolate colors

final Color? middle = Color.lerp(
  Colors.teal.shade200,
  Colors.teal,
  0.5,
);

📌 G. Luminance

final double brightness = Colors.teal.computeLuminance();

📌 Practice Tasks:
   1. একই RGB color চারটি constructor দিয়ে তৈরি করো।
   2. 0xAARRGGBB format-এর প্রতিটি channel পরিবর্তন করো।
   3. Alpha 0, 128 ও 255 compare করো।
   4. Color.from() দিয়ে ColorSpace.sRGB color তৈরি করো।
   5. withValues() দিয়ে alpha ও RGB channel পরিবর্তন করো।
   6. value deprecated property-এর বদলে toARGB32() ব্যবহার করো।
   7. Color.alphaBlend() দিয়ে foreground/background blend করো।
   8. Color.lerp() দিয়ে animation-এর মাঝের color বের করো।
   9. computeLuminance() দিয়ে দুইটি color compare করো।

================================================================================
*/
