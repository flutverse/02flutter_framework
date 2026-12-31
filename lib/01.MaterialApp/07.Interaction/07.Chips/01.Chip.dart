import 'package:material_ui/material_ui.dart';

void main() => runApp(const ChipLessonApp());

class ChipLessonApp extends StatelessWidget {
  const ChipLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ChipLessonPage(),
      );
}

class ChipLessonPage extends StatelessWidget {
  const ChipLessonPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Chip')),
        body: const Center(
          child: Chip(
            avatar: Icon(Icons.tag),
            label: Text('Flutter'),
            backgroundColor: Color(0xFFE0F2F1),
            side: BorderSide(color: Colors.teal),
            padding: EdgeInsets.all(8),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Chip একটি compact label তৈরি করে। এখানে avatar, label, backgroundColor,
side ও padding দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. avatar leading icon/widget দেখায়।
2. label প্রধান content।
3. backgroundColor chip background।
4. side border configure করে।
5. padding content-এর চারপাশে spacing দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CHIP
================================================================================
Chip ছোট information label বা category tag দেখায়। এটি নিজে সাধারণত selection
state রাখে না। ActionChip action, ChoiceChip single selection, FilterChip filter
selection এবং InputChip input/removal behavior-এর জন্য ব্যবহৃত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Chip({
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Widget? deleteIcon,
  VoidCallback? onDeleted,
  Color? deleteIconColor,
  String? deleteButtonTooltipMessage,
  BorderSide? side,
  Color? color,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  BoxConstraints? avatarBoxConstraints,
  BoxConstraints? deleteIconBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  BorderSide? side,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ActionChip: action trigger।
- ChoiceChip: single choice selection।
- FilterChip: filter selection।
- InputChip: input item with actions।
- ChipThemeData: app-level chip styling।
- Wrap: multiple chips layout।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Wrap-এর মধ্যে একাধিক Chip রাখো।
- avatar হিসেবে CircleAvatar ব্যবহার করো।
- onDeleted দিয়ে removable tag তৈরি করো।
- labelStyle ও shape customize করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Chip
- ChipThemeData
- ActionChip
- ChoiceChip
- FilterChip
- InputChip
- Wrap

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি category Chip তৈরি করো।
2. Icon-এর বদলে CircleAvatar ব্যবহার করো।
3. Delete icon যোগ করে tag remove করো।
================================================================================
*/