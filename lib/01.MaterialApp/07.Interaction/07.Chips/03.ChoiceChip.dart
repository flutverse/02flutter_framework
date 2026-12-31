import 'package:material_ui/material_ui.dart';

void main() => runApp(const ChoiceChipLessonApp());

class ChoiceChipLessonApp extends StatelessWidget {
  const ChoiceChipLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ChoiceChipLessonPage(),
      );
}

class ChoiceChipLessonPage extends StatefulWidget {
  const ChoiceChipLessonPage({super.key});

  @override
  State<ChoiceChipLessonPage> createState() => _ChoiceChipLessonPageState();
}

class _ChoiceChipLessonPageState extends State<ChoiceChipLessonPage> {
  String _selected = 'Standard';

  @override
  Widget build(BuildContext context) {
    const options = ['Basic', 'Standard', 'Premium'];

    return Scaffold(
      appBar: AppBar(title: const Text('ChoiceChip')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 8,
              children: options.map((option) {
                return ChoiceChip(
                  label: Text(option),
                  selected: _selected == option,
                  onSelected: (selected) {
                    if (selected) setState(() => _selected = option);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Selected: $_selected'),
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
তিনটি ChoiceChip-এর মধ্যে একটিকে selected রাখা হয়। অন্য option tap করলে selected
value update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. label option text।
2. selected current selection state।
3. onSelected নতুন bool state দেয়।
4. parent state-এ selected option রাখা হয়।
5. Wrap chips-কে প্রয়োজনমতো পরের line-এ নেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CHOICECHIP
================================================================================
ChoiceChip সাধারণত mutually exclusive option থেকে একটি choice select করে।
একাধিক option-এর মধ্যে একটি selected রাখতে parent state দিয়ে selected property
control করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ChoiceChip({
  Widget? avatar,
  required Widget label,
  required bool selected,
  required ValueChanged<bool>? onSelected,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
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
  bool? showCheckmark,
  Color? checkmarkColor,
  ShapeBorder avatarBorder = const CircleBorder(),
  BoxConstraints? avatarBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FilterChip: multiple filter selection।
- Radio: mutually exclusive choice।
- SegmentedButton: compact segmented choice।
- Wrap: chip layout।
- ChipThemeData: global styling।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- avatar যোগ করো।
- selectedColor customize করো।
- ChoiceChip ও Radio-এর পার্থক্য বোঝো।
- Option list dynamic data থেকে তৈরি করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- ChoiceChip
- FilterChip
- Radio
- SegmentedButton
- Wrap
- ChipThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Plan নির্বাচন করার ChoiceChip তৈরি করো।
2. Selected value screen-এ দেখাও।
3. পাঁচটি option dynamic list থেকে তৈরি করো।
================================================================================
*/