import 'package:flutter/material.dart';

void main() => runApp(const Material3ColorPracticeApp());

class Material3ColorPracticeApp extends StatelessWidget {
  const Material3ColorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
      dynamicSchemeVariant: DynamicSchemeVariant.tonalSpot,
    );

    final darkScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
      dynamicSchemeVariant: DynamicSchemeVariant.tonalSpot,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
      ),
      themeMode: ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(title: const Text('Material 3 Color Practice')),
        body: Builder(
          builder: (context) {
            final scheme = Theme.of(context).colorScheme;

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    color: scheme.primaryContainer,
                    child: Text(
                      'Primary container',
                      style: TextStyle(color: scheme.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Material 3 action'),
                  ),
                  const SizedBox(height: 24),
                  _ColorRolePreview(
                    label: 'Dark scheme preview',
                    color: darkScheme.surfaceContainerHighest,
                    foreground: darkScheme.onSurface,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ColorRolePreview extends StatelessWidget {
  const _ColorRolePreview({
    required this.label,
    required this.color,
    required this.foreground,
  });

  final String label;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: color,
      child: Text(label, style: TextStyle(color: foreground)),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ColorScheme.fromSeed() seedColor থেকে coordinated Material 3 color roles generate করে।
2. brightness light/dark palette নির্ধারণ করে।
3. dynamicSchemeVariant palette generation style নির্বাচন করে।
4. ThemeData.colorScheme-এ generated scheme assign করা হয়।
5. MaterialApp.theme ও darkTheme আলাদা brightness scheme provide করে।
6. Theme.of(context).colorScheme দিয়ে current theme-এর semantic colors access করা হয়।
7. primaryContainer/onPrimaryContainer pair foreground/background contrast দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATERIAL 3 DYNAMIC COLOR
================================================================================

📌 Material 3 color generation:
   - ColorScheme.fromSeed() একটি fixed seed color থেকে tonal palette generate করে।
   - Generated roles primary/secondary/tertiary/surface/error colors coordinate করে।
   - Light ও dark brightness-এর জন্য আলাদা scheme তৈরি করা যায়।

📌 Important distinction:
   1. ColorScheme.fromSeed() fixed seed color থেকে palette তৈরি করে।
   2. এটি নিজে device wallpaper/system accent color read করে না।
   3. Android wallpaper-based system dynamic color পেতে external dynamic_color package-এর
      DynamicColorBuilder ব্যবহার করা যায়।
   4. DynamicColorBuilder lightDynamic/darkDynamic ColorScheme দিতে পারে; unavailable হলে
      ColorScheme.fromSeed() fallback হিসেবে ব্যবহার করা যায়।
   5. ColorScheme.fromImageProvider() image থেকে dominant color extract করে scheme generate করে।

📌 DynamicSchemeVariant:
   - tonalSpot
   - fidelity
   - content
   - expressive
   - fruitSalad
   - monochrome
   - neutral
   - vibrant
   - rainbow

📌 Important:
   1. seedColor palette generation-এর starting point।
   2. brightness light/dark palette choose করে।
   3. contrastLevel contrast adjustment control করে।
   4. dynamicSchemeVariant palette style পরিবর্তন করে।
   5. fromSeed() optional role overrides support করে।
   6. Semantic roles যেমন primary/onPrimary ব্যবহার করো; raw Colors.* hardcode কমাও।
   7. Dynamic system color availability platform/device/package support-এর উপর নির্ভর করে।

📌 শেখার লক্ষ্য:
   - Seed-based palette generation বোঝা।
   - Wallpaper dynamic color ও seed color-এর পার্থক্য বোঝা।
   - DynamicSchemeVariant ও contrastLevel ব্যবহার করা।
   - Light/dark ColorScheme তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORSCHEME.FROMSEED
================================================================================

ColorScheme.fromSeed({
  required Color seedColor,
  Brightness brightness = Brightness.light,
  Color? primary,
  Color? onPrimary,
  Color? primaryContainer,
  Color? onPrimaryContainer,
  Color? secondary,
  Color? onSecondary,
  Color? secondaryContainer,
  Color? onSecondaryContainer,
  Color? tertiary,
  Color? onTertiary,
  Color? tertiaryContainer,
  Color? onTertiaryContainer,
  Color? error,
  Color? onError,
  Color? errorContainer,
  Color? onErrorContainer,
  Color? surface,
  Color? onSurface,
  Color? onSurfaceVariant,
  Color? outline,
  Color? outlineVariant,
  Color? shadow,
  Color? scrim,
  Color? inverseSurface,
  Color? onInverseSurface,
  Color? inversePrimary,
  DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
  double contrastLevel = 0.0,
  ...
})

📌 Note:
   - Additional Material 3 role overrides-ও supported।
   - এখানে commonly used parameters দেখানো হয়েছে; এটি full constructor signature নয়।

1. seedColor → Color
   - Required।
   - Palette generation-এর base color।

2. brightness → Brightness
   - Default Brightness.light।
   - Light/dark tonal palette select করে।

3. dynamicSchemeVariant → DynamicSchemeVariant
   - Default DynamicSchemeVariant.tonalSpot।
   - Generated palette-এর style নির্বাচন করে।

4. contrastLevel → double
   - Default 0.0।
   - Generated color roles-এর contrast adjust করে।

5. primary/secondary/tertiary
   - Main semantic accent roles।

6. onPrimary/onSecondary/onTertiary
   - সংশ্লিষ্ট background role-এর foreground colors।

7. primaryContainer/secondaryContainer/tertiaryContainer
   - Container surface roles।

8. error/errorContainer
   - Error state colors।

9. surface/onSurface/surfaceVariant roles
   - Surface ও content colors।

10. outline/outlineVariant
    - Border/divider colors।

11. inverseSurface/onInverseSurface/inversePrimary
    - Inverse surface/content roles।

================================================================================
🇧🇩 4.1 DYNAMICSCHEMEVARIANT – ENUM VALUES
================================================================================

1. tonalSpot
   - Default balanced Material tonal palette।

2. fidelity
   - Seed color-এর fidelity বেশি রাখে।

3. content
   - Source/content color-এর উপর বেশি নির্ভর করে।

4. expressive
   - More expressive palette variation।

5. fruitSalad
   - Strongly contrasting accent palette।

6. monochrome
   - Monochromatic palette।

7. neutral
   - Low-chroma neutral palette।

8. vibrant
   - Higher-chroma palette।

9. rainbow
   - Broad rainbow-like palette।

================================================================================
🇧🇩 4.2 COLORSCHEME.FROMIMAGEPROVIDER
================================================================================

ColorScheme.fromImageProvider({
  required ImageProvider provider,
  Brightness brightness = Brightness.light,
  DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
  double contrastLevel = 0.0,
  ...
}) → Future<ColorScheme>

1. provider → ImageProvider
   - Required; source image provider।

2. brightness → Brightness
   - Generated light/dark scheme।

3. dynamicSchemeVariant → DynamicSchemeVariant
   - Palette generation style।

4. contrastLevel → double
   - Contrast adjustment।

📌 Image provider থেকে prominent color extract করে coordinated scheme তৈরি করে।
📌 এটি asynchronous; Future<ColorScheme> ফেরত দেয়।

================================================================================
🇧🇩 4.3 OPTIONAL SYSTEM DYNAMIC COLOR – EXTERNAL PACKAGE
================================================================================

📌 DynamicColorBuilder Flutter Material core-এর class নয়।
   - এটি dynamic_color package থেকে আসে।
   - Package dependency add করতে হবে:
     dynamic_color

📌 Typical usage:

DynamicColorBuilder(
  builder: (lightDynamic, darkDynamic) {
    final lightScheme = lightDynamic ??
        ColorScheme.fromSeed(seedColor: Colors.teal);

    final darkScheme = darkDynamic ??
        ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        );

    return MaterialApp(
      theme: ThemeData(colorScheme: lightScheme, useMaterial3: true),
      darkTheme: ThemeData(colorScheme: darkScheme, useMaterial3: true),
    );
  },
);

📌 lightDynamic/darkDynamic null হলে fallback scheme ব্যবহার করো।
📌 Platform support ও system dynamic color availability package documentation অনুযায়ী যাচাই করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorScheme
   - Material 3 semantic color roles।

2. ThemeData
   - App-wide color scheme রাখে।

3. Theme
   - Theme.of(context).colorScheme access দেয়।

4. DynamicSchemeVariant
   - Seed-based palette style enum।

5. Brightness
   - Light/dark palette mode।

6. Color
   - Seed ও individual role color।

7. ColorScheme.fromImageProvider
   - Image-based palette generation।

8. ThemeMode
   - MaterialApp light/dark/system selection।

9. DynamicColorBuilder
   - dynamic_color package-এর system dynamic color builder।

10. ThemeExtension
    - Custom application color roles যোগ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Light scheme

final lightScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  brightness: Brightness.light,
);

📌 B. Dark scheme

final darkScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  brightness: Brightness.dark,
);

📌 C. Choose variant

final vibrantScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
);

📌 D. Increase contrast

final highContrast = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  contrastLevel: 1.0,
);

📌 E. Image-based scheme

final scheme = await ColorScheme.fromImageProvider(
  provider: const AssetImage('assets/images/sample.jpg'),
);

📌 F. Compare variants
   - tonalSpot, expressive, fidelity ও monochrome compare করো।

📌 G. Dynamic fallback
   - Device dynamic scheme unavailable হলে fromSeed() fallback দাও।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorScheme
- ThemeData
- Theme
- DynamicSchemeVariant
- Brightness
- Color
- ThemeMode
- ColorScheme.fromImageProvider
- DynamicColorBuilder (external package)
- ThemeExtension

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect generated color roles.
2. Create light and dark schemes from one seed.
3. Change DynamicSchemeVariant.
4. Change contrastLevel.
5. Override primary/secondary/tertiary roles.
6. Compare tonalSpot, expressive and monochrome.
7. Generate a scheme from an image.
8. Explain the difference between seed-based and wallpaper-based dynamic color.
9. Explore dynamic_color package and DynamicColorBuilder.
10. Add fallback behavior when system dynamic colors are unavailable.

================================================================================
*/
