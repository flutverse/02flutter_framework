import 'package:material_ui/material_ui.dart';

void main() => runApp(const IconButtonPracticeApp());

class IconButtonPracticeApp extends StatelessWidget {
  const IconButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const IconButtonPracticePage(),
    );
  }
}

class IconButtonPracticePage extends StatefulWidget {
  const IconButtonPracticePage({super.key});

  @override
  State<IconButtonPracticePage> createState() => _IconButtonPracticePageState();
}

class _IconButtonPracticePageState extends State<IconButtonPracticePage> {
  bool _favorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IconButton Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: _favorite ? 'Remove favorite' : 'Add favorite',
              isSelected: _favorite,
              selectedIcon: const Icon(Icons.favorite),
              icon: const Icon(Icons.favorite_border),
              onPressed: () => setState(() => _favorite = !_favorite),
            ),
            const SizedBox(height: 12),
            Text(_favorite ? 'Added to favorites' : 'Not a favorite'),
            const SizedBox(height: 12),
            IconButton.filled(
              tooltip: 'Settings',
              onPressed: () {},
              icon: const Icon(Icons.settings),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
IconButton দিয়ে favorite state toggle এবং একটি filled settings icon action
দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. icon required; button-এর visual icon।
2. onPressed tap callback; null হলে button disabled।
3. tooltip hover/accessibility hint দেয়।
4. isSelected selected/unselected state জানায়।
5. selectedIcon selected state-এ alternate icon দেখায়।
6. setState() favorite state পরিবর্তন করে।
7. IconButton.filled filled background variant দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ICONBUTTON
================================================================================
- IconButton একটি compact icon-based Material action control।
- AppBar action, toolbar, favorite, settings ও small utility action-এর জন্য উপযুক্ত।
- icon ও onPressed required/optional behavior constructor অনুযায়ী নির্ধারিত।
- Tooltip দেওয়া উচিত, যাতে icon-only action-এর অর্থ বোঝা যায়।
- isSelected ও selectedIcon দিয়ে toggle-like icon state দেখানো যায়।
- Filled, filledTonal ও outlined variants visual emphasis পরিবর্তন করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
IconButton({Key? key, required Widget icon, VoidCallback? onPressed,
  ValueChanged<bool>? onHover, VoidCallback? onLongPress,
  double? iconSize, VisualDensity? visualDensity,
  EdgeInsetsGeometry? padding, AlignmentGeometry alignment = Alignment.center,
  double? splashRadius, Color? color, Color? focusColor, Color? hoverColor,
  Color? highlightColor, Color? splashColor, Color? disabledColor,
  MouseCursor? mouseCursor, FocusNode? focusNode, bool autofocus = false,
  String? tooltip, bool enableFeedback = true, BoxConstraints? constraints,
  ButtonStyle? style, bool? isSelected, Widget? selectedIcon,
  WidgetStatesController? statesController})

- icon: Widget; required icon content।
- onPressed: VoidCallback?; tap callback।
- onHover: ValueChanged<bool>?; pointer hover state callback।
- onLongPress: VoidCallback?; long-press callback।
- iconSize: double?; icon dimensions।
- padding: EdgeInsetsGeometry?; touch target padding।
- alignment: AlignmentGeometry; icon alignment।
- splashRadius: double?; splash radius।
- color: Color?; enabled icon color।
- disabledColor: Color?; disabled icon color।
- focusColor/hoverColor/highlightColor/splashColor: interaction overlay colors।
- mouseCursor: MouseCursor?; pointer cursor।
- visualDensity: VisualDensity?; compact/expanded layout density।
- isSelected: bool?; toggle selection state।
- selectedIcon: Widget?; selected state icon।
- statesController: WidgetStatesController?; widget states observe/control করার controller।
- tooltip: String?; action description।
- focusNode/autofocus: keyboard focus।
- style: ButtonStyle?; Material 3 visual style।

Named constructors:
- IconButton.filled(...)
- IconButton.filledTonal(...)
- IconButton.outlined(...)

Static helper:
- IconButton.styleFrom(...): ButtonStyle তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Icon: icon glyph widget।
- IconThemeData: inherited icon defaults।
- IconButtonThemeData: app-wide icon button style।
- ButtonStyle: state-aware button styling।
- Tooltip: action hint।
- WidgetStateProperty: state-based property resolver।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- filled, filledTonal ও outlined variants তুলনা করুন।
- isSelected ও selectedIcon দিয়ে bookmark toggle করুন।
- tooltip ও disabled state পরীক্ষা করুন।
- constraints/padding দিয়ে tap target পরিবর্তন করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- IconButton
- Icon
- IconThemeData
- IconButtonThemeData
- ButtonStyle
- Tooltip
- FocusNode

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Favorite IconButton তৈরি করুন।
2. isSelected true/false অনুযায়ী icon পরিবর্তন করুন।
3. একটি filledTonal settings action তৈরি করুন।
4. Tooltip ও disabled state পরীক্ষা করুন।
*/
