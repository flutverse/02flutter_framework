import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorSchemePracticeApp());

class ColorSchemePracticeApp extends StatelessWidget {
  const ColorSchemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
      dynamicSchemeVariant: DynamicSchemeVariant.tonalSpot,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) {
          final scheme = Theme.of(context).colorScheme;

          return Scaffold(
            appBar: AppBar(title: const Text('ColorScheme Practice')),
            body: Center(
              child: Container(
                padding: const EdgeInsets.all(24),
                color: scheme.primaryContainer,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Primary container',
                      style: TextStyle(color: scheme.onPrimaryContainer),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Primary action'),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Surface variant',
                      style: TextStyle(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ColorScheme.fromSeed() একটি coordinated Material color palette তৈরি করে।
2. seedColor হলো palette generation-এর starting color।
3. brightness light/dark palette variant নির্বাচন করে।
4. dynamicSchemeVariant palette generation style নির্বাচন করে।
5. ThemeData.colorScheme scheme-টি app theme-এ সরবরাহ করে।
6. Theme.of(context).colorScheme দিয়ে descendant widget palette access করে।
7. primaryContainer/onPrimaryContainer-এর মতো paired roles foreground/background contrast বজায়
   রাখতে ব্যবহৃত হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – COLORSCHEME
================================================================================

📌 ColorScheme কী?
   - Material Design-এর semantic color roles-এর immutable collection।
   - শুধু primary/secondary color নয়; surface, container, outline, inverse ও fixed roles-ও ধারণ করে।
   - ThemeData.colorScheme-এর মাধ্যমে Material widgets-এ ব্যবহৃত হয়।

📌 Color role naming:
   - primary: Main brand/action color।
   - onPrimary: Primary background-এর উপর foreground content।
   - primaryContainer: Primary-related container background।
   - onPrimaryContainer: ওই container-এর foreground।
   - একই naming pattern secondary, tertiary, error ও surface roles-এ ব্যবহৃত হয়।

📌 Important:
   1. ColorScheme Widget নয়; configuration class।
   2. ColorScheme.fromSeed() recommended seed-based palette generator।
   3. Paired on* colors foreground contrast-এর জন্য।
   4. Surface roles card/dialog/menu/scaffold-like surfaces-এর জন্য।
   5. Material 3-এ surfaceContainer family বিভিন্ন elevation/surface levels represent করে।
   6. Deprecated background/onBackground/surfaceVariant roles-এর বদলে current surface roles ব্যবহার করো।
   7. Custom color দিলে corresponding on* foreground role-ও accessible contrast অনুযায়ী configure করো।

📌 শেখার লক্ষ্য:
   - Semantic color roles বোঝা।
   - Seed-based palette তৈরি করা।
   - Light/dark schemes তৈরি করা।
   - Surface/container/outline roles সঠিকভাবে ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORSCHEME
================================================================================

📌 A. ColorScheme.fromSeed()

ColorScheme.fromSeed({
  required Color seedColor,
  Brightness brightness = Brightness.light,
  DynamicSchemeVariant dynamicSchemeVariant =
      DynamicSchemeVariant.tonalSpot,
  double contrastLevel = 0.0,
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
  Color? surfaceTint,
})

1. seedColor → Color
   - Required।
   - Palette generation-এর starting color।

2. brightness → Brightness
   - Default Brightness.light।
   - Light/dark scheme generation।

3. dynamicSchemeVariant → DynamicSchemeVariant
   - Default tonalSpot।
   - Palette generation style।

4. contrastLevel → double
   - Default 0.0।
   - Generated palette-এর contrast adjustment।

5. Optional role overrides
   - Generated primary/secondary/tertiary/error/surface roles customize করতে পারে।
   - Related on* roles-ও contrast অনুযায়ী configure করো।

📌 B. Other constructors/factories:

1. ColorScheme.light(...)
   - Light scheme তৈরি করে।

2. ColorScheme.dark(...)
   - Dark scheme তৈরি করে।

3. ColorScheme.highContrastLight(...)
   - High-contrast light scheme।

4. ColorScheme.highContrastDark(...)
   - High-contrast dark scheme।

5. ColorScheme.fromSwatch(...)
   - MaterialColor swatch থেকে scheme তৈরি করার legacy-style factory।

================================================================================
🇧🇩 4.1 COLORSCHEME – PRIMARY/SECONDARY/TERTIARY ROLES
================================================================================

📌 Primary:
   - primary
   - onPrimary
   - primaryContainer
   - onPrimaryContainer
   - primaryFixed
   - primaryFixedDim
   - onPrimaryFixed
   - onPrimaryFixedVariant

📌 Secondary:
   - secondary
   - onSecondary
   - secondaryContainer
   - onSecondaryContainer
   - secondaryFixed
   - secondaryFixedDim
   - onSecondaryFixed
   - onSecondaryFixedVariant

📌 Tertiary:
   - tertiary
   - onTertiary
   - tertiaryContainer
   - onTertiaryContainer
   - tertiaryFixed
   - tertiaryFixedDim
   - onTertiaryFixed
   - onTertiaryFixedVariant

📌 Error:
   - error
   - onError
   - errorContainer
   - onErrorContainer

================================================================================
🇧🇩 4.2 COLORSCHEME – SURFACE AND OTHER ROLES
================================================================================

📌 Surface:
   - surface
   - onSurface
   - surfaceDim
   - surfaceBright
   - surfaceContainerLowest
   - surfaceContainerLow
   - surfaceContainer
   - surfaceContainerHigh
   - surfaceContainerHighest
   - onSurfaceVariant
   - surfaceTint

📌 Outline/inverse:
   - outline
   - outlineVariant
   - inverseSurface
   - onInverseSurface
   - inversePrimary

📌 Effects:
   - shadow
   - scrim

📌 Legacy/deprecated roles:
   - background
   - onBackground
   - surfaceVariant

   - Current Material 3 code-এ surface/surfaceContainer/onSurfaceVariant roles ব্যবহার করো।
   - Deprecated role-এর বদলে direct replacement context অনুযায়ী নির্বাচন করো।

================================================================================
🇧🇩 4.3 COLORSCHEME – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → ColorScheme
   - Selected color roles override করে নতুন scheme তৈরি করে।

2. ColorScheme.lerp(
     ColorScheme a,
     ColorScheme b,
     double t,
   ) → ColorScheme
   - দুইটি scheme-এর মধ্যে interpolation করে।

3. ColorScheme.harmonized(ColorScheme dynamic)
   - Dynamic color scheme-এর সঙ্গে color harmonize করে।

📌 API availability/parameter set Flutter SDK version অনুযায়ী যাচাই করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ThemeData
   - ColorScheme ThemeData.colorScheme property-তে থাকে।

2. Theme
   - Descendant context-এ ColorScheme access দেয়।

3. DynamicSchemeVariant
   - Seed-based dynamic palette style নির্বাচন করে।

4. Brightness
   - Light/dark scheme।

5. Color
   - Individual color value।

6. ColorScheme.fromSeed()
   - Seed-based coordinated palette generator।

7. ColorScheme.lerp()
   - Theme animation/interpolation।

8. ThemeExtension
   - App-specific additional theme tokens।

9. TextTheme
   - Typography color/style configuration।

10. Material 3 components
    - ColorScheme roles ব্যবহার করে component colors resolve করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read semantic colors

final scheme = Theme.of(context).colorScheme;

final primary = scheme.primary;
final onPrimary = scheme.onPrimary;
final surface = scheme.surface;
final onSurface = scheme.onSurface;

📌 B. Seed palette

final scheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  brightness: Brightness.dark,
);

📌 C. Change dynamic variant

ColorScheme.fromSeed(
  seedColor: Colors.teal,
  dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
);

📌 D. Override a role

ColorScheme.fromSeed(
  seedColor: Colors.teal,
  primary: Colors.teal,
  onPrimary: Colors.white,
);

📌 E. Surface containers
   - surfaceContainerLowest থেকে surfaceContainerHighest পর্যন্ত roles compare করো।
   - Different surface levels-এ cards/dialogs/sections configure করো।

📌 F. Light/dark schemes
   - একই seedColor দিয়ে light ও dark ColorScheme তৈরি করে compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorScheme
- DynamicSchemeVariant
- ThemeData
- Theme
- Brightness
- Color
- ThemeExtension
- TextTheme
- MaterialApp
- FilledButton
- Scaffold
- Material 3 components

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the generated scheme.
2. Change seedColor.
3. Compare light and dark brightness.
4. Compare tonalSpot and vibrant variants.
5. Change contrastLevel.
6. Use primary/onPrimary and primaryContainer/onPrimaryContainer pairs.
7. Compare surfaceContainer levels.
8. Override one role and its on* role.
9. Create a light/dark scheme pair from one seed.
10. Build a small screen using semantic ColorScheme roles only.

================================================================================
*/
