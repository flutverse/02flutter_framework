import 'package:material_ui/material_ui.dart';

void main() => runApp(const ColorSchemePracticeApp());

class ColorSchemePracticeApp extends StatelessWidget {
  const ColorSchemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
      dynamicSchemeVariant: DynamicSchemeVariant.tonalSpot,
      contrastLevel: 0,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: scheme,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('ColorScheme Practice')),
        body: Builder(
          builder: (context) {
            final colors = Theme.of(context).colorScheme;

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    color: colors.primaryContainer,
                    child: Text(
                      'Primary Container',
                      style: TextStyle(color: colors.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Primary action'),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: colors.surfaceContainerHighest,
                    child: Text(
                      'Surface Container',
                      style: TextStyle(color: colors.onSurface),
                    ),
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

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ColorScheme.fromSeed() একটি seedColor থেকে coordinated Material color roles তৈরি করে।
2. brightness light/dark palette নির্ধারণ করে।
3. dynamicSchemeVariant palette generation style নির্ধারণ করে।
4. contrastLevel generated contrast adjustment করে।
5. ThemeData.colorScheme-এ ColorScheme assign করা হয়।
6. Theme.of(context).colorScheme দিয়ে nearest theme-এর color roles পাওয়া যায়।
7. primaryContainer/onPrimaryContainer pair foreground/background contrast রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – COLORSCHEME
================================================================================

📌 ColorScheme কী?
   - Material Design color roles-এর immutable configuration object।
   - Primary, secondary, tertiary, error, surface, outline ও inverse colors define করে।
   - Widget-গুলো color name-এর বদলে semantic role ব্যবহার করতে পারে।

📌 Material 3 color role groups:
   1. Primary: primary, onPrimary, primaryContainer, onPrimaryContainer।
   2. Secondary: secondary, onSecondary, secondaryContainer, onSecondaryContainer।
   3. Tertiary: tertiary, onTertiary, tertiaryContainer, onTertiaryContainer।
   4. Error: error, onError, errorContainer, onErrorContainer।
   5. Surface: surface, onSurface, onSurfaceVariant, surface containers।
   6. Outline: outline, outlineVariant।
   7. Inverse: inverseSurface, onInverseSurface, inversePrimary।
   8. Fixed roles: primaryFixed, secondaryFixed, tertiaryFixed এবং তাদের on/fixedDim roles।

📌 Important:
   1. ColorScheme Widget নয়; এটি configuration object।
   2. fromSeed() recommended starting point for Material 3 schemes।
   3. on* colors সংশ্লিষ্ট background role-এর foreground color।
   4. Container roles stronger/lower-emphasis surfaces তৈরি করে।
   5. surfaceContainerLowest → surfaceContainerHighest tonal hierarchy তৈরি করে।
   6. Deprecated background/onBackground/surfaceVariant roles নতুন code-এ avoid করো।
   7. Contrast level generated palette-এর contrast adjust করে।
   8. DynamicSchemeVariant palette style নির্বাচন করে।
   9. Custom role override করতে fromSeed() parameters বা copyWith() ব্যবহার করো।
   10. App-এর components-এ raw Colors.* hardcode না করে semantic roles ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Color role groups বোঝা।
   - fromSeed() দিয়ে palette তৈরি করা।
   - on-color roles ব্যবহার করা।
   - Material 3 surface containers ও fixed roles বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORSCHEME
================================================================================

📌 Common constructors:

1. ColorScheme({
     required Brightness brightness,
     required Color primary,
     required Color onPrimary,
     required Color secondary,
     required Color onSecondary,
     required Color error,
     required Color onError,
     required Color surface,
     required Color onSurface,
     ...
   })
   - Explicit color roles দিয়ে ColorScheme তৈরি করে।

2. ColorScheme.fromSeed({
     required Color seedColor,
     Brightness brightness = Brightness.light,
     Color? primary,
     Color? onPrimary,
     Color? secondary,
     Color? onSecondary,
     Color? tertiary,
     Color? onTertiary,
     Color? error,
     Color? onError,
     DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
     double contrastLevel = 0.0,
     ...
   })
   - Seed color থেকে coordinated color roles generate করে।

3. ColorScheme.light({...})
   - Light color scheme তৈরি করে।

4. ColorScheme.dark({...})
   - Dark color scheme তৈরি করে।

5. ColorScheme.fromSwatch({...})
   - MaterialColor swatch থেকে scheme তৈরি করে; legacy style-এর জন্য।

6. ColorScheme.fromImageProvider({
     required ImageProvider provider,
     Brightness brightness = Brightness.light,
     DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
     double contrastLevel = 0.0,
     ...
   }) → Future<ColorScheme>
   - Image থেকে dominant color extract করে dynamic scheme তৈরি করে।

📌 Note:
   - Constructor-এ আরও অনেক role override parameters আছে; এখানে common parameters দেখানো হয়েছে।

================================================================================
🇧🇩 4.1 COLORSCHEME – IMPORTANT COLOR PROPERTIES
================================================================================

📌 Primary roles:
1. primary → Color
2. onPrimary → Color
3. primaryContainer → Color
4. onPrimaryContainer → Color
5. primaryFixed → Color
6. primaryFixedDim → Color
7. onPrimaryFixed → Color
8. onPrimaryFixedVariant → Color

📌 Secondary roles:
9. secondary → Color
10. onSecondary → Color
11. secondaryContainer → Color
12. onSecondaryContainer → Color
13. secondaryFixed → Color
14. secondaryFixedDim → Color
15. onSecondaryFixed → Color
16. onSecondaryFixedVariant → Color

📌 Tertiary roles:
17. tertiary → Color
18. onTertiary → Color
19. tertiaryContainer → Color
20. onTertiaryContainer → Color
21. tertiaryFixed → Color
22. tertiaryFixedDim → Color
23. onTertiaryFixed → Color
24. onTertiaryFixedVariant → Color

📌 Error roles:
25. error → Color
26. onError → Color
27. errorContainer → Color
28. onErrorContainer → Color

📌 Surface roles:
29. surface → Color
30. onSurface → Color
31. onSurfaceVariant → Color
32. surfaceDim → Color
33. surfaceBright → Color
34. surfaceContainerLowest → Color
35. surfaceContainerLow → Color
36. surfaceContainer → Color
37. surfaceContainerHigh → Color
38. surfaceContainerHighest → Color

📌 Other roles:
39. outline → Color
40. outlineVariant → Color
41. shadow → Color
42. scrim → Color
43. inverseSurface → Color
44. onInverseSurface → Color
45. inversePrimary → Color
46. brightness → Brightness

📌 Legacy/deprecated roles:
   - background
   - onBackground
   - surfaceVariant
   - Prefer surface/onSurface/surfaceContainer roles instead।

================================================================================
🇧🇩 4.2 COLORSCHEME – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → ColorScheme
   - Selected color roles override করে নতুন ColorScheme তৈরি করে।

2. ColorScheme.lerp(ColorScheme? a, ColorScheme? b, double t) → ColorScheme?
   - দুই ColorScheme-এর মধ্যে interpolation করে।

3. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic properties যোগ করে।

4. toString() → String
   - Scheme description ফেরত দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ThemeData
   - App-wide ThemeData-তে ColorScheme রাখে।

2. Theme
   - Theme.of(context).colorScheme access দেয়।

3. DynamicSchemeVariant
   - Seed-based palette generation style নির্বাচন করে।

4. Brightness
   - Light/dark palette mode।

5. Color
   - Individual color value।

6. MaterialColor
   - Legacy swatch color collection।

7. ThemeExtension
   - App-specific color roles যোগ করতে পারে।

8. ColorScheme.fromSeed
   - Material 3 palette generation।

9. ColorScheme.copyWith
   - Selected roles override করে।

10. ColorScheme.lerp
    - Animated theme transition-এ interpolate করে।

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

📌 C. Choose dynamic variant

final scheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
);

📌 D. Adjust contrast

final highContrast = ColorScheme.fromSeed(
  seedColor: Colors.teal,
  contrastLevel: 1.0,
);

📌 E. Override a role

final customScheme = ColorScheme.fromSeed(
  seedColor: Colors.teal,
).copyWith(
  primary: Colors.teal,
);

📌 F. Surface hierarchy
   - surface, surfaceContainerLow, surfaceContainer, surfaceContainerHigh,
     surfaceContainerHighest compare করো।

📌 G. On-color pairing
   - primary/onPrimary ও primaryContainer/onPrimaryContainer pair ব্যবহার করো।
   - Foreground/background contrast পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorScheme
- ThemeData
- Theme
- DynamicSchemeVariant
- Brightness
- Color
- MaterialColor
- ThemeExtension
- TextTheme
- IconThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect ColorScheme roles.
2. Create light and dark schemes from the same seed.
3. Change DynamicSchemeVariant.
4. Change contrastLevel.
5. Use primary/onPrimary correctly.
6. Compare all surfaceContainer roles.
7. Override one role with copyWith().
8. Harmonize a custom color with the scheme.
9. Animate between two ColorScheme objects using lerp().
10. Explain why semantic color roles are better than hardcoded colors.

================================================================================
*/
