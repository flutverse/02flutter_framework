import 'package:material_ui/material_ui.dart';

void main() => runApp(const ColorSchemePracticeApp());

class ColorSchemePracticeApp extends StatelessWidget {
  const ColorSchemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
      ),
      home: const ColorSchemePracticePage(),
    );
  }
}

class ColorSchemePracticePage extends StatelessWidget {
  const ColorSchemePracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ColorScheme Practice'),
        backgroundColor: scheme.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ColorRoleTile(
            title: 'Primary',
            color: scheme.primary,
            foreground: scheme.onPrimary,
          ),
          _ColorRoleTile(
            title: 'Primary container',
            color: scheme.primaryContainer,
            foreground: scheme.onPrimaryContainer,
          ),
          _ColorRoleTile(
            title: 'Secondary',
            color: scheme.secondary,
            foreground: scheme.onSecondary,
          ),
          _ColorRoleTile(
            title: 'Tertiary',
            color: scheme.tertiary,
            foreground: scheme.onTertiary,
          ),
          _ColorRoleTile(
            title: 'Surface',
            color: scheme.surface,
            foreground: scheme.onSurface,
          ),
          _ColorRoleTile(
            title: 'Error',
            color: scheme.error,
            foreground: scheme.onError,
          ),
        ],
      ),
    );
  }
}

class _ColorRoleTile extends StatelessWidget {
  const _ColorRoleTile({
    required this.title,
    required this.color,
    required this.foreground,
  });

  final String title;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(color: foreground),
        ),
        subtitle: Text(
          'on-color role',
          style: TextStyle(color: foreground),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COLORSCHEME – EXAMPLE BREAKDOWN
================================================================================

1. ColorScheme.fromSeed() seedColor থেকে complete Material 3 palette generate করে।
2. Brightness.light light color scheme নির্ধারণ করে।
3. ThemeData.colorScheme app-wide semantic color roles সরবরাহ করে।
4. ColorScheme.of(context) nearest ThemeData-এর ColorScheme ফেরত দেয়।
5. primary/onPrimary, surface/onSurface ও error/onError paired roles ব্যবহার করা হয়েছে।
6. _ColorRoleTile background ও foreground pair দেখায়।

================================================================================
🇧🇩 2. COLORSCHEME – CONCEPT
================================================================================

📌 ColorScheme কী?
   - Material Design-এর semantic color roles-এর immutable collection।
   - ThemeData.colorScheme-এর মাধ্যমে Material components-এর default color configure হয়।
   - ColorScheme একটি Widget নয়; এটি color configuration class।

📌 Semantic roles:
   1. primary: গুরুত্বপূর্ণ action ও selected state।
   2. secondary: তুলনামূলক কম prominent accent।
   3. tertiary: অতিরিক্ত contrasting accent।
   4. error: Error state।
   5. surface: Background, card, sheet ও অন্যান্য surface।
   6. outline: Border/divider-এর মতো low-emphasis boundary।

📌 on-color roles:
   - primary-এর উপর content → onPrimary।
   - primaryContainer-এর উপর content → onPrimaryContainer।
   - secondary-এর উপর content → onSecondary।
   - surface-এর উপর content → onSurface।
   - error-এর উপর content → onError।
   - on-color role matching background-এর সঙ্গে readable contrast দেওয়ার জন্য।

📌 Material 3:
   - Material 3 color system tone-based।
   - Surface roles-এ surfaceDim, surfaceBright ও surfaceContainer family আছে।
   - primaryFixed/secondaryFixed/tertiaryFixed roles light/dark theme পরিবর্তনেও fixed tone রাখে।
   - ColorScheme.fromSeed() tonal palette generate করে।

📌 শেখার লক্ষ্য:
   - Semantic color role বোঝা।
   - on-color pair ব্যবহার করা।
   - Seed color থেকে light/dark scheme তৈরি করা।
   - Deprecated Material color roles-এর replacement জানা।

================================================================================
🇧🇩 3. COLORSCHEME – CONSTRUCTORS
================================================================================

📌 A. ColorScheme({...})

ColorScheme({
  required Brightness brightness,
  required Color primary,
  required Color onPrimary,
  Color? primaryContainer,
  Color? onPrimaryContainer,
  Color? primaryFixed,
  Color? primaryFixedDim,
  Color? onPrimaryFixed,
  Color? onPrimaryFixedVariant,
  required Color secondary,
  required Color onSecondary,
  Color? secondaryContainer,
  Color? onSecondaryContainer,
  Color? secondaryFixed,
  Color? secondaryFixedDim,
  Color? onSecondaryFixed,
  Color? onSecondaryFixedVariant,
  Color? tertiary,
  Color? onTertiary,
  Color? tertiaryContainer,
  Color? onTertiaryContainer,
  Color? tertiaryFixed,
  Color? tertiaryFixedDim,
  Color? onTertiaryFixed,
  Color? onTertiaryFixedVariant,
  required Color error,
  required Color onError,
  Color? errorContainer,
  Color? onErrorContainer,
  required Color surface,
  required Color onSurface,
  Color? surfaceDim,
  Color? surfaceBright,
  Color? surfaceContainerLowest,
  Color? surfaceContainerLow,
  Color? surfaceContainer,
  Color? surfaceContainerHigh,
  Color? surfaceContainerHighest,
  Color? onSurfaceVariant,
  Color? outline,
  Color? outlineVariant,
  Color? shadow,
  Color? scrim,
  Color? inverseSurface,
  Color? onInverseSurface,
  Color? inversePrimary,
  Color? surfaceTint,
  @Deprecated('Use surface instead.') Color? background,
  @Deprecated('Use onSurface instead.') Color? onBackground,
  @Deprecated('Use surfaceContainerHighest instead.') Color? surfaceVariant,
})

   - Fully custom semantic ColorScheme তৈরি করে।
   - Required roles: brightness, primary/onPrimary, secondary/onSecondary,
     error/onError, surface/onSurface।

📌 B. ColorScheme.light({...})

   - Light brightness-এর default color scheme তৈরি করে।
   - brightness default Brightness.light; primary/secondary/error/surface-এর baseline
     Material 2 values ব্যবহার করে।
   - নির্দিষ্ট color role override করা যায়।

📌 C. ColorScheme.dark({...})

   - Dark brightness-এর default color scheme তৈরি করে।
   - brightness default Brightness.dark; dark baseline Material 2 values ব্যবহার করে।
   - নির্দিষ্ট color role override করা যায়।

📌 D. ColorScheme.highContrastLight({...}) / ColorScheme.highContrastDark({...})

   - High-contrast light/dark preset ColorScheme তৈরি করে।
   - brightness যথাক্রমে Brightness.light ও Brightness.dark।

📌 E. ColorScheme.fromSeed({...})

ColorScheme.fromSeed({
  required Color seedColor,
  Brightness brightness = Brightness.light,
  DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
  double contrastLevel = 0.0,
  Color? primary,
  Color? onPrimary,
  Color? primaryContainer,
  Color? onPrimaryContainer,
  Color? primaryFixed,
  Color? primaryFixedDim,
  Color? onPrimaryFixed,
  Color? onPrimaryFixedVariant,
  Color? secondary,
  Color? onSecondary,
  Color? secondaryContainer,
  Color? onSecondaryContainer,
  Color? secondaryFixed,
  Color? secondaryFixedDim,
  Color? onSecondaryFixed,
  Color? onSecondaryFixedVariant,
  Color? tertiary,
  Color? onTertiary,
  Color? tertiaryContainer,
  Color? onTertiaryContainer,
  Color? tertiaryFixed,
  Color? tertiaryFixedDim,
  Color? onTertiaryFixed,
  Color? onTertiaryFixedVariant,
  Color? error,
  Color? onError,
  Color? errorContainer,
  Color? onErrorContainer,
  Color? outline,
  Color? outlineVariant,
  Color? surface,
  Color? onSurface,
  Color? surfaceDim,
  Color? surfaceBright,
  Color? surfaceContainerLowest,
  Color? surfaceContainerLow,
  Color? surfaceContainer,
  Color? surfaceContainerHigh,
  Color? surfaceContainerHighest,
  Color? onSurfaceVariant,
  Color? inverseSurface,
  Color? onInverseSurface,
  Color? inversePrimary,
  Color? shadow,
  Color? scrim,
  Color? surfaceTint,
  @Deprecated('Use surface instead.') Color? background,
  @Deprecated('Use onSurface instead.') Color? onBackground,
  @Deprecated('Use surfaceContainerHighest instead.') Color? surfaceVariant,
})

   - seedColor থেকে tonal palette generate করে।
   - brightness light/dark mode নির্ধারণ করে।
   - dynamicSchemeVariant generated palette style নির্ধারণ করে।
   - contrastLevel default 0.0; -1.0 lowest, 0.0 normal, 1.0 highest contrast।
   - Optional color parameter দিয়ে generated role override করা যায়।
   - seedColor generated scheme-এর কোনো role-এর সঙ্গে exact match নাও করতে পারে।

📌 F. ColorScheme.fromSwatch({...})

ColorScheme.fromSwatch({
  MaterialColor primarySwatch = Colors.blue,
  Color? accentColor,
  Color? cardColor,
  Color? backgroundColor,
  Color? errorColor,
  Brightness brightness = Brightness.light,
})

   - MaterialColor swatch থেকে legacy ColorScheme তৈরি করে।
   - Material 3-এ ThemeData default scheme তৈরির জন্য এটি ব্যবহার করে না।
   - Material 3 project-এ ColorScheme.fromSeed() ব্যবহার করো।

================================================================================
🇧🇩 4. COLORSCHEME – IMPORTANT PROPERTIES
================================================================================

📌 A. Primary roles

1. primary
2. onPrimary
3. primaryContainer
4. onPrimaryContainer
5. primaryFixed
6. primaryFixedDim
7. onPrimaryFixed
8. onPrimaryFixedVariant

📌 B. Secondary roles

9. secondary
10. onSecondary
11. secondaryContainer
12. onSecondaryContainer
13. secondaryFixed
14. secondaryFixedDim
15. onSecondaryFixed
16. onSecondaryFixedVariant

📌 C. Tertiary roles

17. tertiary
18. onTertiary
19. tertiaryContainer
20. onTertiaryContainer
21. tertiaryFixed
22. tertiaryFixedDim
23. onTertiaryFixed
24. onTertiaryFixedVariant

📌 D. Error roles

25. error
26. onError
27. errorContainer
28. onErrorContainer

📌 E. Surface roles

29. surface
30. onSurface
31. surfaceDim
32. surfaceBright
33. surfaceContainerLowest
34. surfaceContainerLow
35. surfaceContainer
36. surfaceContainerHigh
37. surfaceContainerHighest
38. onSurfaceVariant

📌 F. Other roles

39. outline
40. outlineVariant
41. shadow
42. scrim
43. inverseSurface
44. onInverseSurface
45. inversePrimary
46. surfaceTint

📌 G. Brightness

47. brightness → Brightness
   - ColorScheme light না dark তা জানায়।

📌 Deprecated properties:

1. background
   - Deprecated; surface ব্যবহার করো।

2. onBackground
   - Deprecated; onSurface ব্যবহার করো।

3. surfaceVariant
   - Deprecated; surfaceContainerHighest ব্যবহার করো।

================================================================================
🇧🇩 5. COLORSCHEME – IMPORTANT METHODS
================================================================================

1. ColorScheme.of(BuildContext context) → ColorScheme
   - Nearest ThemeData-এর colorScheme ফেরত দেয়।
   - Theme.of(context).colorScheme-এর equivalent।

2. copyWith({...}) → ColorScheme
   - Selected color roles পরিবর্তন করে নতুন ColorScheme তৈরি করে।

3. ColorScheme.lerp(ColorScheme a, ColorScheme b, double t) → ColorScheme
   - দুইটি ColorScheme-এর মধ্যে linear interpolation করে।

📌 Related enum:
   - Brightness.light
   - Brightness.dark
   - DynamicSchemeVariant.tonalSpot
   - DynamicSchemeVariant.fidelity
   - DynamicSchemeVariant.content
   - DynamicSchemeVariant.monochrome
   - DynamicSchemeVariant.neutral
   - DynamicSchemeVariant.vibrant
   - DynamicSchemeVariant.expressive
   - DynamicSchemeVariant.rainbow
   - DynamicSchemeVariant.fruitSalad

================================================================================
🇧🇩 6. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Generate a light teal scheme

final lightScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  brightness: Brightness.light,
);

📌 B. Generate a dark teal scheme

final darkScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  brightness: Brightness.dark,
);

📌 C. Configure MaterialApp

MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: lightScheme,
  ),
  darkTheme: ThemeData(
    useMaterial3: true,
    colorScheme: darkScheme,
  ),
);

📌 D. Read semantic roles

final scheme = ColorScheme.of(context);

Container(
  color: scheme.primaryContainer,
  child: Text(
    'Primary container',
    style: TextStyle(color: scheme.onPrimaryContainer),
  ),
);

📌 E. Override one role

final customScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
).copyWith(
  primary: Colors.teal,
  onPrimary: Colors.white,
);

📌 F. Replace deprecated roles

// Old:
scheme.background;
scheme.onBackground;
scheme.surfaceVariant;

// Current:
scheme.surface;
scheme.onSurface;
scheme.surfaceContainerHighest;

📌 Practice Tasks:
   1. Generate light and dark ColorScheme from the same teal seed.
   2. Display primary/onPrimary and primaryContainer/onPrimaryContainer pairs.
   3. Compare secondary and tertiary roles.
   4. Explore surfaceDim, surfaceBright and surfaceContainer family.
   5. Use ColorScheme.of(context).
   6. Override primary with copyWith().
   7. Compare DynamicSchemeVariant values.
   8. Replace deprecated background/onBackground/surfaceVariant roles.
   9. Check text contrast on every matching on-color role.
   10. Migrate ThemeData(primarySwatch: ...) to ColorScheme.fromSeed().

================================================================================
*/
