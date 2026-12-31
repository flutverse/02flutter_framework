import 'package:material_ui/material_ui.dart';

void main() => runApp(const InputChipPracticeApp());

class InputChipPracticeApp extends StatelessWidget {
  const InputChipPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: InputChipPracticePage(),
    );
  }
}

class InputChipPracticePage extends StatefulWidget {
  const InputChipPracticePage({super.key});

  @override
  State<InputChipPracticePage> createState() => _InputChipPracticePageState();
}

class _InputChipPracticePageState extends State<InputChipPracticePage> {
  bool _selected = false;
  final List<String> _tags = ['Dart', 'Flutter', 'Material'];

  void _removeTag(String tag) {
    setState(() => _tags.remove(tag));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InputChip Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            InputChip(
              avatar: const CircleAvatar(child: Icon(Icons.code, size: 16)),
              label: const Text('Selectable'),
              selected: _selected,
              onSelected: (value) => setState(() => _selected = value),
            ),
            InputChip(
              avatar: const Icon(Icons.link),
              label: const Text('Pressable'),
              onPressed: () {},
            ),
            for (final tag in _tags)
              InputChip(
                label: Text(tag),
                onDeleted: () => _removeTag(tag),
                deleteButtonTooltipMessage: 'Remove $tag',
              ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. InputChip একটি StatelessWidget; selection state parent StatefulWidget-এ রাখা হয়েছে।
2. selected property current selection state নির্ধারণ করে।
3. onSelected নতুন bool value দেয়; parent setState() দিয়ে selected update করে।
4. onPressed chip-কে সাধারণ pressable action বানায়।
5. onDeleted delete icon tap হলে callback call করে।
6. avatar label-এর আগে icon/avatar দেখায়।
7. Wrap একাধিক chip-কে available width অনুযায়ী next line-এ নেয়।
8. onPressed ও onSelected একসঙ্গে দেওয়া যাবে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INPUTCHIP
================================================================================

📌 InputChip কী?
   - Material Design input chip; person/place/tag-এর মতো compact information represent করে।
   - Selectable, deletable অথবা pressable হতে পারে।
   - এটি StatelessWidget।
   - একটি Material ancestor প্রয়োজন।

📌 Important behavior:
   1. label required।
   2. avatar optional leading widget।
   3. selected/onSelected দিয়ে selection control হয়।
   4. onPressed দিয়ে chip tap action করা যায়।
   5. onDeleted দিলে delete icon/action available হয়।
   6. onPressed ও onSelected একসঙ্গে specify করা যাবে না।
   7. selected default false।
   8. isEnabled default true; কিন্তু action callbacks সব null হলে chip disabled থাকে।
   9. onSelected new selected value দেয়; parent rebuild না করলে visual selected state বদলায় না।
   10. Material 3 enabled থাকলে M3 InputChip defaults automatically apply হয়।

📌 শেখার লক্ষ্য:
   - Selectable/deletable/pressable chip behavior বোঝা।
   - selected/onSelected state control করা।
   - onDeleted দিয়ে chip remove করা।
   - Wrap দিয়ে chip collection layout করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INPUTCHIP
================================================================================

📌 Constructor:

InputChip({
  Key? key,
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  bool selected = false,
  bool isEnabled = true,
  ValueChanged<bool>? onSelected,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  String? deleteButtonTooltipMessage,
  VoidCallback? onPressed,
  double? pressElevation,
  Color? disabledColor,
  Color? selectedColor,
  String? tooltip,
  BorderSide? side,
  OutlinedBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  WidgetStateProperty<Color?>? color,
  Color? backgroundColor,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? materialTapTargetSize,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  Color? selectedShadowColor,
  bool? showCheckmark,
  Color? checkmarkColor,
  ShapeBorder avatarBorder = const CircleBorder(),
  BoxConstraints? avatarBoxConstraints,
  BoxConstraints? deleteIconBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
})

1. avatar → Widget?
   - Label-এর আগে leading avatar/icon।

2. label → Widget
   - Required; chip-এর primary content।

3. labelStyle → TextStyle?
   - Label text style।

4. labelPadding → EdgeInsetsGeometry?
   - Label-এর চারপাশের padding।

5. selected → bool
   - Default false; current selection state।

6. isEnabled → bool
   - Default true; chip interaction enable flag।

7. onSelected → ValueChanged<bool>?
   - Selection change callback।

8. deleteIcon → Widget?
   - Delete action icon।

9. onDeleted → VoidCallback?
   - Delete callback।

10. deleteIconColor → Color?
    - Delete icon color।

11. deleteButtonTooltipMessage → String?
    - Delete button tooltip/semantic message।

12. onPressed → VoidCallback?
    - Chip tap action callback।

13. pressElevation → double?
    - Press state elevation; non-negative হতে হবে।

14. disabledColor → Color?
    - Disabled chip background color।

15. selectedColor → Color?
    - Selected chip background color।

16. tooltip → String?
    - Chip body tooltip।

17. side → BorderSide?
    - Outline side।

18. shape → OutlinedBorder?
    - Chip shape।

19. clipBehavior → Clip
    - Default Clip.none।

20. focusNode/autofocus
    - Keyboard focus management।

21. color → WidgetStateProperty<Color?>?
    - Widget states অনুযায়ী chip color।

22. backgroundColor → Color?
    - Unselected enabled background color।

23. padding → EdgeInsetsGeometry?
    - Chip content-এর outer padding।

24. visualDensity → VisualDensity?
    - Compact/comfortable density।

25. materialTapTargetSize → MaterialTapTargetSize?
    - Minimum interaction target sizing।

26. elevation → double?
    - Chip elevation; non-negative হতে হবে।

27. shadowColor/surfaceTintColor
    - Shadow ও Material 3 surface tint।

28. iconTheme → IconThemeData?
    - Chip-এর icon theme।

29. selectedShadowColor → Color?
    - Selected chip shadow color।

30. showCheckmark → bool?
    - Selected state-এ checkmark show করবে কি না।

31. checkmarkColor → Color?
    - Checkmark color।

32. avatarBorder → ShapeBorder
    - Selected state-এ avatar highlight shape।

33. avatarBoxConstraints/deleteIconBoxConstraints
    - Avatar/delete icon constraints।

34. chipAnimationStyle → ChipAnimationStyle?
    - Chip animation duration configuration।

35. mouseCursor → MouseCursor?
    - Pointer cursor।

📌 Assertions:
   - onPressed ও onSelected একসঙ্গে non-null দেওয়া যাবে না।
   - pressElevation/elevation null বা non-negative হতে হবে।

================================================================================
🇧🇩 4.1 INPUTCHIP – IMPORTANT PROPERTIES AND CALLBACKS
================================================================================

📌 State:
1. selected → bool
2. isEnabled → bool
3. showCheckmark → bool?

📌 Content:
4. avatar → Widget?
5. label → Widget
6. labelStyle → TextStyle?
7. labelPadding → EdgeInsetsGeometry?

📌 Actions:
8. onSelected(bool selected)
9. onPressed()
10. onDeleted()

📌 Style:
11. color → WidgetStateProperty<Color?>?
12. backgroundColor → Color?
13. selectedColor → Color?
14. disabledColor → Color?
15. side → BorderSide?
16. shape → OutlinedBorder?
17. elevation → double?
18. pressElevation → double?

================================================================================
🇧🇩 4.2 INPUTCHIP – IMPORTANT RELATED INTERFACES
================================================================================

InputChip implements:

1. ChipAttributes
   - Shared chip content/style properties।

2. DeletableChipAttributes
   - deleteIcon, onDeleted, deleteIconColor, delete tooltip।

3. SelectableChipAttributes
   - selected, onSelected।

4. CheckmarkableChipAttributes
   - showCheckmark, checkmarkColor।

5. DisabledChipAttributes
   - isEnabled, disabledColor।

6. TappableChipAttributes
   - onPressed, pressElevation।

📌 InputChip-এর নিজস্ব public methods নেই; StatelessWidget হিসেবে build() করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Chip
   - Informational chip; delete support থাকতে পারে।

2. ChoiceChip
   - Related options থেকে single selection।

3. FilterChip
   - Filter/category selection।

4. ActionChip
   - Primary content-এর সঙ্গে related action।

5. RawChip
   - Chip family-এর low-level base widget।

6. ChipAttributes
   - Shared chip configuration interface।

7. CircleAvatar
   - Person/image/initial avatar।

8. ChipThemeData
   - Chip family theme defaults।

9. Wrap
   - Multiple chips wrap করে layout করে।

10. Material
    - Chip-এর required Material surface।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Selectable chip

InputChip(
  label: const Text('Flutter'),
  selected: selected,
  onSelected: (value) {
    setState(() => selected = value);
  },
);

📌 B. Deletable chip

InputChip(
  label: const Text('Dart'),
  onDeleted: () {
    setState(() => tags.remove('Dart'));
  },
);

📌 C. Pressable chip

InputChip(
  label: const Text('Open profile'),
  onPressed: () {},
);

📌 D. Avatar chip

InputChip(
  avatar: const CircleAvatar(child: Text('A')),
  label: const Text('Arif'),
  onPressed: () {},
);

📌 E. Callback constraint
   - onPressed ও onSelected একই InputChip-এ একসঙ্গে দেওয়া যাবে না।
   - Selectable behavior চাইলে onSelected ব্যবহার করো।

📌 F. Layout
   - Multiple InputChip-এর জন্য Wrap ব্যবহার করো।
   - Horizontal scrolling দরকার হলে horizontal ListView ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InputChip
- Chip
- ChoiceChip
- FilterChip
- ActionChip
- RawChip
- ChipAttributes
- DeletableChipAttributes
- SelectableChipAttributes
- CheckmarkableChipAttributes
- DisabledChipAttributes
- TappableChipAttributes
- CircleAvatar
- ChipThemeData
- Wrap
- Material

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and select/deselect the first chip.
2. Add a delete callback and remove a chip from the list.
3. Create a pressable chip with onPressed.
4. Add CircleAvatar to the chip.
5. Change selectedColor and backgroundColor.
6. Add showCheckmark and checkmarkColor.
7. Change shape and side.
8. Display 10 chips using Wrap.
9. Disable a chip with isEnabled false.
10. Explain the difference between onSelected and onPressed.

================================================================================
*/
