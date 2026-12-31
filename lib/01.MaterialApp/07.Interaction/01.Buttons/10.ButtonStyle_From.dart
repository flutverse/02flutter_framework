import 'package:flutter/material.dart';

void main() => runApp(const ButtonStylePracticeApp());

class ButtonStylePracticeApp extends StatelessWidget {
  const ButtonStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const ButtonStylePracticePage(),
    );
  }
}

class ButtonStylePracticePage extends StatelessWidget {
  const ButtonStylePracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    final explicitStyle = ButtonStyle(
      backgroundColor: const WidgetStatePropertyAll(Colors.teal),
      foregroundColor: const WidgetStatePropertyAll(Colors.white),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    final helperStyle = FilledButton.styleFrom(
      backgroundColor: Colors.teal.shade700,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('ButtonStyle Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              style: explicitStyle,
              onPressed: () {},
              child: const Text('ButtonStyle constructor'),
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: helperStyle,
              onPressed: () {},
              child: const Text('styleFrom helper'),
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
একটি FilledButton-এ ButtonStyle constructor এবং অন্যটিতে FilledButton.styleFrom()
ব্যবহার করা হয়েছে। দুই পদ্ধতিতে একই ধরনের teal appearance configure করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ButtonStyle একটি immutable button appearance configuration object।
2. WidgetStatePropertyAll একই property value সব widget state-এ দেয়।
3. backgroundColor ও foregroundColor surface/content color নির্ধারণ করে।
4. padding button content-এর inset নির্ধারণ করে।
5. shape button-এর outline geometry নির্ধারণ করে।
6. FilledButton.styleFrom() common ButtonStyle তৈরির helper।
7. ButtonStyle নিজে Widget নয়; button-এর style parameter-এ দেওয়া হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – BUTTONSTYLE
================================================================================
- ButtonStyle Material button-এর state-aware visual configuration।
- ButtonStyle-এর property অনেক ক্ষেত্রে WidgetStateProperty<T> type-এর হয়।
- Default, hovered, focused, pressed, selected ও disabled state অনুযায়ী value
  resolve করা যায়।
- WidgetStatePropertyAll একই value সব state-এ ব্যবহার করে।
- ButtonStyle constructor low-level control দেয়; styleFrom() common styling
  সহজ করে।
- Local button style এবং inherited button theme একসঙ্গে কাজ করে; local values
  theme defaults override করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ButtonStyle({
  WidgetStateProperty<TextStyle?>? textStyle,
  WidgetStateProperty<Color?>? backgroundColor,
  WidgetStateProperty<Color?>? foregroundColor,
  WidgetStateProperty<Color?>? overlayColor,
  WidgetStateProperty<Color?>? shadowColor,
  WidgetStateProperty<Color?>? surfaceTintColor,
  WidgetStateProperty<double?>? elevation,
  WidgetStateProperty<EdgeInsetsGeometry?>? padding,
  WidgetStateProperty<Size?>? minimumSize,
  WidgetStateProperty<Size?>? fixedSize,
  WidgetStateProperty<Size?>? maximumSize,
  WidgetStateProperty<Color?>? iconColor,
  WidgetStateProperty<double?>? iconSize,
  WidgetStateProperty<IconAlignment?>? iconAlignment,
  WidgetStateProperty<BorderSide?>? side,
  WidgetStateProperty<OutlinedBorder?>? shape,
  WidgetStateProperty<MouseCursor?>? mouseCursor,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? tapTargetSize,
  Duration? animationDuration,
  bool? enableFeedback,
  AlignmentGeometry? alignment,
  InteractiveInkFeatureFactory? splashFactory,
  WidgetStateProperty<Widget?>? backgroundBuilder,
  WidgetStateProperty<Widget?>? foregroundBuilder,
})

- backgroundColor/foregroundColor: button surface ও content colors।
- overlayColor: hover/focus/pressed overlay।
- elevation: Material elevation।
- padding: content inset।
- minimumSize/fixedSize/maximumSize: button dimensions।
- side: outline border।
- shape: button geometry।
- mouseCursor: pointer cursor।
- visualDensity: compact/comfortable density।
- tapTargetSize: interactive target size।
- animationDuration: state transition duration।
- alignment: child alignment।
- splashFactory: ink splash implementation।

Important methods:
- copyWith(...): selected style properties override করে।
- merge(ButtonStyle? style): non-null properties merge করে।
- ButtonStyle.lerp(a, b, t): দুই style-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- WidgetStateProperty<T>: state-based property abstraction।
- WidgetStatePropertyAll<T>: সব state-এ একই value দেয়।
- WidgetStateProperty.resolveWith<T>(): state অনুযায়ী value calculate করে।
- FilledButton.styleFrom(): FilledButton-এর style helper।
- OutlinedButton.styleFrom(): OutlinedButton-এর style helper।
- TextButton.styleFrom(): TextButton-এর style helper।
- ButtonStyleButton: Material button base class।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- WidgetStateProperty.resolveWith() দিয়ে disabled color দিন।
- overlayColor দিয়ে hover/pressed state customize করুন।
- minimumSize ও fixedSize-এর পার্থক্য পরীক্ষা করুন।
- ButtonStyle.merge() ও copyWith() তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- ButtonStyle
- WidgetStateProperty
- WidgetStatePropertyAll
- WidgetState
- ButtonStyleButton
- FilledButton
- OutlinedButton
- TextButton

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Hovered ও pressed state-এর overlayColor আলাদা করুন।
2. Disabled button-এর backgroundColor customize করুন।
3. ButtonStyle.copyWith() দিয়ে existing style update করুন।
4. styleFrom() ও direct ButtonStyle constructor তুলনা করুন।
*/
