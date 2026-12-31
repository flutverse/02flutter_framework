import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ColorPickerPracticeApp());

class ColorPickerPracticeApp extends StatelessWidget {
  const ColorPickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ColorPickerPracticePage(),
    );
  }
}

class ColorPickerPracticePage extends StatefulWidget {
  const ColorPickerPracticePage({super.key});

  @override
  State<ColorPickerPracticePage> createState() =>
      _ColorPickerPracticePageState();
}

class _ColorPickerPracticePageState extends State<ColorPickerPracticePage> {
  Color _selectedColor = Colors.teal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ColorPicker Practice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: _selectedColor,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              'Selected color',
              style: TextStyle(
                color:
                    ThemeData.estimateBrightnessForColor(_selectedColor) ==
                        Brightness.dark
                    ? Colors.white
                    : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ColorPicker(
            color: _selectedColor,
            onColorChanged: (color) {
              setState(() => _selectedColor = color);
            },
            pickersEnabled: const {
              ColorPickerType.primary: true,
              ColorPickerType.accent: true,
              ColorPickerType.wheel: true,
            },
            enableShadesSelection: true,
            enableOpacity: true,
            showColorName: true,
            showColorCode: true,
            width: 40,
            height: 40,
            borderRadius: 20,
            spacing: 8,
            runSpacing: 8,
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () async {
              final confirmed = await ColorPicker(
                color: _selectedColor,
                onColorChanged: (color) {
                  setState(() => _selectedColor = color);
                },
                pickersEnabled: const {
                  ColorPickerType.primary: true,
                  ColorPickerType.wheel: true,
                },
              ).showPickerDialog(context);

              if (!context.mounted) return;

              if (confirmed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Color selection confirmed')),
                );
              }
            },
            child: const Text('Open color picker dialog'),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. flex_color_picker package ColorPicker widget provide করে।
2. color current selected Color দেয়।
3. onColorChanged নতুন Color return করে।
4. setState() parent color state update করে।
5. pickersEnabled map দিয়ে primary/accent/wheel picker enable করা হয়েছে।
6. enableShadesSelection Material swatch shades select করতে দেয়।
7. enableOpacity opacity slider দেখায়।
8. showColorName/showColorCode selected color metadata দেখায়।
9. showPickerDialog(context) একই ColorPicker dialog-এ open করে।
10. ColorPicker widget নিজে StatefulWidget; parent selected color externally control করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – COLORPICKER
================================================================================

📌 ColorPicker কী?
   - flex_color_picker external package-এর customizable color selection widget।
   - Material primary/accent swatches, black/white, custom swatches ও HSV wheel provide করে।
   - এটি StatefulWidget।
   - Selected color parent state-এ store করে onColorChanged callback দিয়ে update করতে হয়।

📌 Important behavior:
   1. color initial/current selected color।
   2. onColorChanged required।
   3. color property update করে widget rebuild করলে selected color update হয়।
   4. pickersEnabled দিয়ে available picker types enable/disable করা যায়।
   5. enableShadesSelection Material shade selection control করে।
   6. enableTonalPalette Material 3 tonal palette picker show করে।
   7. enableOpacity alpha/opacity slider show করে।
   8. showColorPickerDialog convenience function dialog open করে; showPickerDialog widget method।
   9. showPickerDialog live selection callback দেয়; cancel হলে app নিজের previous color restore করতে পারে।
   10. Package v4.0 Flutter 3.47+ এ standalone material_ui/cupertino_ui imports ব্যবহার করে; এই repository-এর Flutter SDK imports preserve করতে v3.8.0 ব্যবহার করা হয়েছে।

📌 শেখার লক্ষ্য:
   - ColorPicker constructor ও picker types বোঝা।
   - onColorChanged দিয়ে state update করা।
   - HSV wheel, shades, opacity ও tonal palette ব্যবহার করা।
   - Dialog picker ও inline picker-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORPICKER
================================================================================

📌 Package:

flex_color_picker: ^3.8.0

📌 Import:

import 'package:flex_color_picker/flex_color_picker.dart';

📌 Constructor (important parameters):

ColorPicker({
  Key? key,
  Color color = Colors.blue,
  required ValueChanged<Color> onColorChanged,
  ValueChanged<Color>? onColorChangeStart,
  ValueChanged<Color>? onColorChangeEnd,
  Map<ColorPickerType, bool> pickersEnabled = const {...},
  bool enableShadesSelection = true,
  bool includeIndex850 = false,
  bool enableTonalPalette = false,
  bool enableOpacity = false,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  double width = 40,
  double height = 40,
  double spacing = 4,
  double runSpacing = 4,
  double? borderRadius,
  bool hasBorder = false,
  Color? borderColor,
  double wheelDiameter = 190,
  bool wheelHasBorder = false,
  Widget? title,
  Widget? heading,
  Widget? subheading,
  bool showColorName = false,
  bool showColorCode = false,
  bool showColorValue = false,
  bool showRecentColors = false,
  List<Color> recentColors = const [],
  ValueChanged<List<Color>>? onRecentColorsChanged,
  ...
})

📌 Note:
   - Constructor-এ আরও অনেক layout, wheel, copy/paste, dialog ও label parameters আছে।
   - এখানে frequently used parameters দেখানো হয়েছে; এটি full signature নয়।

1. color → Color
   - Default Colors.blue।
   - Current selected color।

2. onColorChanged → ValueChanged<Color>
   - Required।
   - User color select করলে callback।

3. onColorChangeStart → ValueChanged<Color>?
   - Selection interaction start হলে previous/current color দেয়।

4. onColorChangeEnd → ValueChanged<Color>?
   - Wheel/opacity interaction end হলে final color দেয়।

5. pickersEnabled → Map<ColorPickerType, bool>
   - Enabled picker types।

6. enableShadesSelection → bool
   - Material color shades select করা যাবে কি না।

7. enableTonalPalette → bool
   - Material 3 tonal palette enable করে।

8. enableOpacity → bool
   - Opacity slider enable করে।

9. width/height → double
   - Color indicator item size।

10. spacing/runSpacing → double
    - Horizontal/vertical item spacing।

11. borderRadius → double?
    - Indicator item corner radius।

12. hasBorder/borderColor
    - Indicator/wheel border appearance।

13. wheelDiameter → double
    - HSV wheel diameter।

14. title/heading/subheading
    - Picker title ও headings।

15. showColorName/showColorCode/showColorValue
    - Selected color information show করে।

16. showRecentColors/recentColors
    - Recent color history show/initialize করে।

17. onRecentColorsChanged
    - Recent color list change callback।

================================================================================
🇧🇩 4.1 COLORPICKERTYPE – ENUM
================================================================================

1. ColorPickerType.primary
   - Material primary swatches।

2. ColorPickerType.accent
   - Material accent swatches।

3. ColorPickerType.both
   - Primary ও accent combined।

4. ColorPickerType.bw
   - Near black/white shades।

5. ColorPickerType.custom
   - Custom swatch page।

6. ColorPickerType.customSecondary
   - Second custom swatch page।

7. ColorPickerType.wheel
   - HSV color wheel; any color select করা যায়।

================================================================================
🇧🇩 4.2 COLORPICKER – IMPORTANT METHODS
================================================================================

1. createState() → State<ColorPicker>
   - StatefulWidget state তৈরি করে।

2. showPickerDialog(
     BuildContext context,
     {...}
   ) → Future<bool>
   - Current ColorPicker dialog-এ open করে।
   - Confirm/cancel result bool হিসেবে দেয়।

📌 showPickerDialog live selection callback দেয়; Cancel হলে parent state নিজে restore করো।

================================================================================
🇧🇩 4.3 COLORPICKERACTIONBUTTONS – DIALOG ACTION CONFIGURATION
================================================================================

ColorPickerActionButtons({
  bool dialogActionButtons = true,
  bool dialogActionOnlyOkButton = false,
  bool okButton = false,
  bool closeButton = false,
  bool dialogOkButton = true,
  bool dialogCancelButton = true,
  ...
})

📌 কাজ:
   - Dialog OK/Cancel/Close action buttons configure করে।
   - Toolbar ও dialog bottom action placement/style control করে।

================================================================================
🇧🇩 4.4 COLORPICKERCOPYPASTEBEHAVIOR – COPY/PASTE CONFIGURATION
================================================================================

ColorPickerCopyPasteBehavior({
  bool copyButton = false,
  bool pasteButton = false,
  bool longPressMenu = true,
  bool secondaryOnDesktopLongOnDevice = false,
  bool secondaryOnDesktopLongOnDeviceAndWeb = false,
  bool editFieldCopyButton = true,
  ColorPickerCopyFormat copyFormat = ColorPickerCopyFormat.dartCode,
  ...
})

📌 কাজ:
   - Color code copy/paste buttons ও context menu configure করে।
   - Desktop keyboard shortcuts ও platform-specific behavior control করে।

📌 ColorPickerCopyFormat:
   - dartCode
   - hexRRGGBB
   - hexAARRGGBB
   - numHexRRGGBB
   - numHexAARRGGBB

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorPickerType
   - Picker page selection enum।

2. ColorPickerActionButtons
   - Dialog action button configuration।

3. ColorPickerCopyPasteBehavior
   - Color code copy/paste behavior।

4. ColorPickerCopyFormat
   - Color string output format।

5. ColorIndicator
   - Selected color swatch display widget।

6. ColorWheelPicker
   - HSV color wheel widget।

7. ColorTools
   - Color conversion/swatch helper utilities।

8. showColorPickerDialog()
   - Convenience dialog function।

9. Color
   - Flutter color value।

10. ColorScheme.fromSeed()
    - Material 3 color scheme generation from a selected seed color।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic inline picker

ColorPicker(
  color: selectedColor,
  onColorChanged: (color) {
    setState(() => selectedColor = color);
  },
);

📌 B. Enable HSV wheel

ColorPicker(
  color: selectedColor,
  onColorChanged: onColorChanged,
  pickersEnabled: const {
    ColorPickerType.primary: true,
    ColorPickerType.wheel: true,
  },
);

📌 C. Enable tonal palette

ColorPicker(
  color: selectedColor,
  onColorChanged: onColorChanged,
  enableTonalPalette: true,
);

📌 D. Enable opacity

ColorPicker(
  color: selectedColor,
  onColorChanged: onColorChanged,
  enableOpacity: true,
);

📌 E. Show recent colors

ColorPicker(
  color: selectedColor,
  onColorChanged: onColorChanged,
  showRecentColors: true,
  recentColors: recentColors,
  onRecentColorsChanged: (colors) {
    setState(() => recentColors = colors);
  },
);

📌 F. Open built-in dialog

await ColorPicker(
  color: selectedColor,
  onColorChanged: (color) => setState(() => selectedColor = color),
).showPickerDialog(context);

📌 G. Dialog result
   - Confirm/cancel result check করো।
   - Cancel হলে original color restore করো, যদি live updates apply করে থাকো।

📌 H. Version compatibility
   - flex_color_picker 3.8.0 Flutter 3.38+ support করে।
   - v4.0.0 requires Flutter 3.47+ and standalone material_ui/cupertino_ui migration।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorPicker
- ColorPickerType
- ColorPickerActionButtons
- ColorPickerCopyPasteBehavior
- ColorPickerCopyFormat
- ColorIndicator
- ColorWheelPicker
- ColorTools
- showColorPickerDialog
- Color
- ColorScheme
- ColorSwatch

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and select a Material primary color.
2. Enable the HSV wheel.
3. Enable opacity selection.
4. Enable Material 3 tonal palette.
5. Show selected color name and HEX code.
6. Change indicator width, height and borderRadius.
7. Enable custom swatches.
8. Store recent colors in state.
9. Open ColorPicker in a dialog and handle cancel.
10. Convert selected color into a ColorScheme using ColorScheme.fromSeed().

================================================================================
*/
