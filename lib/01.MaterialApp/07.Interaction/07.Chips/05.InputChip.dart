import 'package:material_ui/material_ui.dart';

void main() => runApp(const InputChipLessonApp());

class InputChipLessonApp extends StatelessWidget {
  const InputChipLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const InputChipLessonPage(),
      );
}

class InputChipLessonPage extends StatefulWidget {
  const InputChipLessonPage({super.key});

  @override
  State<InputChipLessonPage> createState() => _InputChipLessonPageState();
}

class _InputChipLessonPageState extends State<InputChipLessonPage> {
  bool _visible = true;
  bool _selected = false;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('InputChip')),
        body: Center(
          child: _visible
              ? InputChip(
                  avatar: const Icon(Icons.link),
                  label: const Text('flutter.dev'),
                  selected: _selected,
                  onSelected: (value) => setState(() => _selected = value),
                  onDeleted: () => setState(() => _visible = false),
                  deleteIcon: const Icon(Icons.close),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Chip removed'),
                    TextButton(
                      onPressed: () => setState(() {
                        _visible = true;
                        _selected = false;
                      }),
                      child: const Text('Restore chip'),
                    ),
                  ],
                ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
InputChip press করলে selected state toggle হয়। Delete icon চাপলে chip remove হয়;
Restore button দিয়ে আবার দেখানো যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. avatar leading icon।
2. label chip text।
3. selected current selection state।
4. onSelected selection callback।
5. onPressed primary chip action।
6. onDeleted delete action।
7. _visible parent state chip show/hide করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INPUTCHIP
================================================================================
InputChip হলো Chip family-এর actionable input item। এটি selected state, press
action এবং delete action একসঙ্গে support করে। Tag, recipient, category বা
removable token দেখাতে ব্যবহার করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
InputChip({
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  bool selected = false,
  bool isEnabled = true,
  ValueChanged<bool>? onSelected,
  VoidCallback? onPressed,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  Color? selectedColor,
  Color? backgroundColor,
  Color? disabledColor,
  String? tooltip,
  BorderSide? side,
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
  bool? showCheckmark,
  Color? checkmarkColor,
  ShapeBorder avatarBorder = const CircleBorder(),
  BoxConstraints? avatarBoxConstraints,
  String? deleteButtonTooltipMessage,
  BoxConstraints? deleteIconBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Chip: informational label।
- ActionChip: action-oriented chip।
- ChoiceChip: single selection।
- FilterChip: multiple filter selection।
- DeleteIcon: delete affordance widget।
- Wrap: multiple input chips layout।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- onPressed ও onSelected-এর behavior compare করো।
- selectedColor customize করো।
- deleteIcon পরিবর্তন করো।
- TextField input থেকে dynamic InputChip তৈরি করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- InputChip
- Chip
- ActionChip
- ChoiceChip
- FilterChip
- Wrap
- ValueChanged<bool>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. InputChip selected/unselected করো।
2. Delete callback দিয়ে chip remove করো।
3. Restore action তৈরি করো।
4. TextField থেকে multiple tags তৈরি করো।
================================================================================
*/