import 'package:flutter/material.dart';

void main() => runApp(const ActionChipLessonApp());

class ActionChipLessonApp extends StatelessWidget {
  const ActionChipLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ActionChipLessonPage(),
      );
}

class ActionChipLessonPage extends StatefulWidget {
  const ActionChipLessonPage({super.key});

  @override
  State<ActionChipLessonPage> createState() => _ActionChipLessonPageState();
}

class _ActionChipLessonPageState extends State<ActionChipLessonPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('ActionChip')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ActionChip(
                avatar: const Icon(Icons.play_arrow),
                label: const Text('Run action'),
                onPressed: () => setState(() => _count++),
              ),
              const SizedBox(height: 12),
              Text('Action count: $_count'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
ActionChip press করলে counter বাড়ে। এটি একটি compact action button-এর মতো কাজ করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. label action-এর text।
2. avatar leading icon।
3. onPressed tap হলে callback চালায়।
4. setState counter update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ACTIONCHIP
================================================================================
ActionChip হলো Chip family-এর action-oriented widget। ছোট command বা contextual
action দেখাতে ব্যবহার হয়। বড় বা primary action-এর জন্য সাধারণ Button widget
বেশি উপযুক্ত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ActionChip({
  Widget? avatar,
  required Widget label,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  required VoidCallback? onPressed,
  double? pressElevation,
  String? tooltip,
  BorderSide? side,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  Color? color,
  Color? backgroundColor,
  Color? shadowColor,
  Color? surfaceTintColor,
  IconThemeData? iconTheme,
  BoxConstraints? avatarBoxConstraints,
  ChipAnimationStyle? chipAnimationStyle,
  MouseCursor? mouseCursor,
  EdgeInsetsGeometry? padding,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? materialTapTargetSize,
  BorderSide? side,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Chip: static label।
- InputChip: action plus delete/selection behavior।
- IconButton: icon-only action।
- FilledButton: prominent action।
- ChipThemeData: chip style।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- onPressed null করে disabled state দেখো।
- pressElevation customize করো।
- tooltip যোগ করো।
- ActionChip-এর বদলে FilledButton ব্যবহারের উপযুক্ততা compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- ActionChip
- Chip
- InputChip
- ChipThemeData
- VoidCallback
- Material

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Counter বাড়ানোর ActionChip তৈরি করো।
2. Icon ও tooltip যোগ করো।
3. Disabled state পরীক্ষা করো।
================================================================================
*/