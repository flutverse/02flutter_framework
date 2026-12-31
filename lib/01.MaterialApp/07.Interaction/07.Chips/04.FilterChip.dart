import 'package:material_ui/material_ui.dart';

void main() => runApp(const FilterChipLessonApp());

class FilterChipLessonApp extends StatelessWidget {
  const FilterChipLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const FilterChipLessonPage(),
      );
}

class FilterChipLessonPage extends StatefulWidget {
  const FilterChipLessonPage({super.key});

  @override
  State<FilterChipLessonPage> createState() => _FilterChipLessonPageState();
}

class _FilterChipLessonPageState extends State<FilterChipLessonPage> {
  final Set<String> _selected = {'Dart'};

  @override
  Widget build(BuildContext context) {
    const filters = ['Dart', 'Flutter', 'Firebase'];

    return Scaffold(
      appBar: AppBar(title: const Text('FilterChip')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 8,
              children: filters.map((filter) {
                return FilterChip(
                  label: Text(filter),
                  selected: _selected.contains(filter),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selected.add(filter);
                      } else {
                        _selected.remove(filter);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Filters: ${_selected.join(', ')}'),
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
FilterChip দিয়ে একাধিক filter select/deselect করা যায়। Selected filters Set-এ
রাখা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. label filter name।
2. selected Set-এ filter আছে কি না।
3. onSelected নতুন bool state দেয়।
4. selected হলে Set.add(), deselect হলে Set.remove()।
5. Wrap একাধিক chip layout করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FILTERCHIP
================================================================================
FilterChip হলো selectable chip যা সাধারণত filtering criteria select করতে ব্যবহৃত
হয়। ChoiceChip সাধারণত একটি choice represent করে; FilterChip একাধিক filter
একসঙ্গে selected রাখতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FilterChip({
  Widget? avatar,
  required Widget label,
  bool selected = false,
  required ValueChanged<bool>? onSelected,
  bool showCheckmark = true,
  Color? checkmarkColor,
  Color? selectedColor,
  Color? backgroundColor,
  Color? disabledColor,
  String? tooltip,
  BorderSide? side,
  Color? color,
  Color? shadowColor,
  double? elevation,
  double? pressElevation,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? materialTapTargetSize,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  Color? selectedShadowColor,
  ShapeBorder avatarBorder = const CircleBorder(),
  BoxConstraints? avatarBoxConstraints,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  String? deleteButtonTooltipMessage,
  BoxConstraints? deleteIconBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ChoiceChip: single choice selection।
- InputChip: selectable/actionable input item।
- Checkbox: independent boolean selection।
- Wrap: chip collection layout।
- ChipThemeData: chip styling।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- showCheckmark false করে compare করো।
- selectedColor ও checkmarkColor customize করো।
- selected Set থেকে filtered list তৈরি করো।
- FilterChip ও CheckboxListTile compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- FilterChip
- ChoiceChip
- InputChip
- ChipThemeData
- Set<T>
- Wrap

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একাধিক technology filter select করো।
2. Selected filter list display করো।
3. Filter অনুযায়ী sample list update করো।
================================================================================
*/