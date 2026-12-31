import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ChipThemePracticeApp());

class ChipThemePracticeApp extends StatelessWidget {
  const ChipThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.teal.shade50,
          selectedColor: Colors.teal.shade100,
          labelStyle: const TextStyle(color: Colors.teal),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          shape: const StadiumBorder(),
          side: BorderSide(color: Colors.teal.shade200),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('ChipThemeData Practice')),
        body: Center(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Chip(label: Text('Information')),
              ActionChip(
                label: Text('Action'),
                onPressed: null,
              ),
              FilterChip(
                label: Text('Filter'),
                selected: true,
                onSelected: null,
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ChipThemeData হলো Chip family widgets-এর immutable visual configuration।
2. ThemeData.chipTheme-এ app-wide defaults দেওয়া হয়েছে।
3. backgroundColor unselected enabled chip-এর background color।
4. selectedColor selectable chip-এর selected background color।
5. labelStyle chip label-এর default text style।
6. padding ও shape chip content spacing/outline নির্ধারণ করে।
7. Chip, ActionChip, ChoiceChip, FilterChip ও InputChip ChipTheme inherit করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CHIPTHEMEDATA
================================================================================

📌 ChipThemeData কী?
   - Material Design chip widgets-এর color, shape, spacing ও text styles ধারণকারী immutable class।
   - ThemeData.chipTheme অথবা ChipTheme widget-এর মাধ্যমে provide হয়।
   - RawChip-based widgets যেমন Chip, ActionChip, ChoiceChip, FilterChip, InputChip এটি consume করে।

📌 Chip parts:
   1. Avatar: শুরুতে optional widget।
   2. Label: মূল text/content।
   3. Delete icon: deletable chip-এর trailing icon।
   4. Checkmark: selected/checkmark-capable chip-এর indicator।

📌 Important:
   1. ChipThemeData Widget নয়।
   2. ChipTheme হলো InheritedTheme widget।
   3. ChipThemeData constructor-এর values optional; null হলে Chip/ThemeData fallback values ব্যবহার হয়।
   4. color হলো WidgetStateProperty<Color?>; state অনুযায়ী color resolve করতে পারে।
   5. backgroundColor unselected enabled chip-এর background।
   6. selectedColor selectable chip-এর selected background।
   7. ChipTheme.of(context) nearest theme data ফেরত দেয়।
   8. copyWith() দিয়ে selected theme properties update করা যায়।

📌 শেখার লক্ষ্য:
   - ChipTheme ও ChipThemeData-এর পার্থক্য বোঝা।
   - Chip family widgets-এ common style apply করা।
   - State-based chip color configure করা।
   - copyWith/fromDefaults ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CHIPTHEMEDATA
================================================================================

📌 Constructor:

ChipThemeData({
  WidgetStateProperty<Color?>? color,
  Color? backgroundColor,
  Color? deleteIconColor,
  Color? disabledColor,
  Color? selectedColor,
  Color? secondarySelectedColor,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? selectedShadowColor,
  bool? showCheckmark,
  Color? checkmarkColor,
  EdgeInsetsGeometry? labelPadding,
  EdgeInsetsGeometry? padding,
  BorderSide? side,
  OutlinedBorder? shape,
  TextStyle? labelStyle,
  TextStyle? secondaryLabelStyle,
  Brightness? brightness,
  double? elevation,
  double? pressElevation,
  IconThemeData? iconTheme,
  BoxConstraints? avatarBoxConstraints,
  BoxConstraints? deleteIconBoxConstraints,
})

1. color → WidgetStateProperty<Color?>?
   - Chip state অনুযায়ী background color resolve করে।

2. backgroundColor → Color?
   - Unselected enabled chip background।

3. deleteIconColor → Color?
   - Delete icon color।

4. disabledColor → Color?
   - Disabled chip background।

5. selectedColor → Color?
   - Selected chip background।

6. secondarySelectedColor → Color?
   - ChoiceChip-এর secondary selected color।

7. shadowColor → Color?
   - Chip shadow color।

8. surfaceTintColor → Color?
   - Material 3 surface tint।

9. selectedShadowColor → Color?
   - Selected chip shadow color।

10. showCheckmark → bool?
    - Selected chip checkmark দেখাবে কি না।

11. checkmarkColor → Color?
    - Checkmark color।

12. labelPadding → EdgeInsetsGeometry?
    - Label-এর চারপাশের padding।

13. padding → EdgeInsetsGeometry?
    - Chip content ও outer shape-এর মাঝের padding।

14. side → BorderSide?
    - Chip outline border।

15. shape → OutlinedBorder?
    - Chip shape।

16. labelStyle → TextStyle?
    - Main label style।

17. secondaryLabelStyle → TextStyle?
    - ChoiceChip-এর secondary label style।

18. brightness → Brightness?
    - Chip-এর base material color choices-এর brightness।

19. elevation → double?
    - Chip material elevation।

20. pressElevation → double?
    - Press/tap down অবস্থায় elevation।

21. iconTheme → IconThemeData?
    - Chip-এর সব icons-এর theme।

22. avatarBoxConstraints → BoxConstraints?
    - Avatar-এর size constraints।

23. deleteIconBoxConstraints → BoxConstraints?
    - Delete icon-এর size constraints।

================================================================================
🇧🇩 4.1 CHIPTHEMEDATA – FACTORY AND METHODS
================================================================================

📌 A. ChipThemeData.fromDefaults()

ChipThemeData.fromDefaults({
  Brightness? brightness,
  Color? primaryColor,
  required Color secondaryColor,
  required TextStyle labelStyle,
})

   - Brightness, primary/secondary colors ও label style থেকে default chip theme তৈরি করে।

📌 B. copyWith({...}) → ChipThemeData
   - Selected properties override করে নতুন ChipThemeData তৈরি করে।

📌 C. ChipThemeData.lerp(
     ChipThemeData? a,
     ChipThemeData? b,
     double t,
   ) → ChipThemeData?
   - দুইটি chip theme-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.2 CHIPTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const ChipTheme({
  Key? key,
  required ChipThemeData data,
  required Widget child,
})

1. data → ChipThemeData
   - Required।
   - Descendant chip widgets-এর theme।

2. child → Widget
   - Required।
   - যে subtree chip theme inherit করবে।

📌 Static method:

ChipTheme.of(BuildContext context) → ChipThemeData
   - Nearest ChipTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Chip
   - Information/deletable chip।

2. ActionChip
   - Action trigger chip।

3. ChoiceChip
   - Single selection chip।

4. FilterChip
   - Filter selection chip।

5. InputChip
   - Entity/conversational input chip।

6. ChipTheme
   - ChipThemeData descendant widgets-এ provide করে।

7. ThemeData
   - App-wide chipTheme ধারণ করে।

8. WidgetStateProperty
   - Widget state অনুযায়ী property resolve করে।

9. OutlinedBorder
   - Chip outline/shape।

10. Wrap
    - Multiple chips wrap layout-এ সাজায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Local ChipTheme

ChipTheme(
  data: ChipTheme.of(context).copyWith(
    backgroundColor: Colors.teal.shade50,
  ),
  child: const Chip(label: Text('Local chip')),
);

📌 B. State-based color

ChipThemeData(
  color: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) return Colors.grey.shade200;
    if (states.contains(WidgetState.selected)) return Colors.teal.shade100;
    return Colors.teal.shade50;
  }),
);

📌 C. Chip variants
   - Chip, ActionChip, ChoiceChip, FilterChip ও InputChip compare করো।

📌 D. Checkmark
   - showCheckmark ও checkmarkColor দিয়ে FilterChip/ChoiceChip appearance configure করো।

📌 E. Avatar/delete constraints
   - avatarBoxConstraints ও deleteIconBoxConstraints পরিবর্তন করে layout observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ChipThemeData
- ChipTheme
- Chip
- RawChip
- ActionChip
- ChoiceChip
- FilterChip
- InputChip
- WidgetStateProperty
- WidgetState
- OutlinedBorder
- CircleAvatar
- Wrap

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect chip styling.
2. Change backgroundColor and selectedColor.
3. Configure color using WidgetStateProperty.
4. Change labelStyle and labelPadding.
5. Change shape and side.
6. Configure showCheckmark/checkmarkColor.
7. Create a local ChipTheme.
8. Compare Chip, ActionChip, ChoiceChip, FilterChip and InputChip.
9. Configure avatar/delete icon constraints.
10. Build a tag/filter row using one shared ChipThemeData.

================================================================================
*/
