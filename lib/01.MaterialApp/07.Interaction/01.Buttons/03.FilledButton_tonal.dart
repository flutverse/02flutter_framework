import 'package:material_ui/material_ui.dart';

void main() => runApp(const FilledButtonTonalPracticeApp());

class FilledButtonTonalPracticeApp extends StatelessWidget {
  const FilledButtonTonalPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const FilledButtonTonalPracticePage(),
    );
  }
}

class FilledButtonTonalPracticePage extends StatefulWidget {
  const FilledButtonTonalPracticePage({super.key});

  @override
  State<FilledButtonTonalPracticePage> createState() =>
      _FilledButtonTonalPracticePageState();
}

class _FilledButtonTonalPracticePageState extends State<FilledButtonTonalPracticePage> {
  String _message = 'No option selected';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FilledButton.tonal Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_message),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => setState(() => _message = 'Tonal action selected'),
              child: const Text('Secondary action'),
            ),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              onPressed: () => setState(() => _message = 'Share action selected'),
              icon: const Icon(Icons.share_outlined),
              label: const Text('Share'),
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
FilledButton.tonal ও FilledButton.tonalIcon দিয়ে কম emphasis-এর filled action
দেখানো হয়েছে। Button tap করলে message update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp teal ColorScheme ব্যবহার করে।
2. FilledButton.tonal tonal surface ও foreground color ব্যবহার করে।
3. FilledButton.tonalIcon icon এবং label একসঙ্গে দেখায়।
4. onPressed user tap-এর callback।
5. setState() selected action message update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FILLEDBUTTON.TONAL
================================================================================
- FilledButton.tonal হলো FilledButton-এর tonal variant।
- এটি FilledButton-এর চেয়ে সাধারণত কম visual emphasis দেয়।
- Secondary action বা related action-এর জন্য ব্যবহার করা যায়।
- এটি আলাদা widget class নয়; FilledButton-এর named constructor।
- ColorScheme-এর secondaryContainer/onSecondaryContainer tonal color roles
  default appearance নির্ধারণে ব্যবহৃত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FilledButton.tonal({Key? key, required VoidCallback? onPressed,
  VoidCallback? onLongPress, ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange, ButtonStyle? style,
  FocusNode? focusNode, bool autofocus = false,
  Clip clipBehavior = Clip.none, WidgetStatesController? statesController,
  required Widget? child})

- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- style: ButtonStyle?; visual configuration।
- focusNode/autofocus: keyboard focus।
- statesController: button states controller।
- child: button content।

FilledButton.tonalIcon({required Widget icon, required Widget label, ...})
- icon: icon widget।
- label: text/content widget।
- iconAlignment: icon position relative to label।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FilledButton: standard filled action।
- FilledButton.icon: filled action with icon।
- FilledButtonThemeData: app-wide filled button style।
- ButtonStyle: state-based style object।
- ColorScheme: tonal container/foreground roles।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- FilledButton ও FilledButton.tonal পাশাপাশি দেখুন।
- styleFrom() দিয়ে tonal button padding পরিবর্তন করুন।
- Disabled state পরীক্ষা করুন।
- Tonal icon button-এর iconAlignment পরিবর্তন করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- FilledButton
- ButtonStyle
- FilledButtonThemeData
- ColorScheme
- WidgetStateProperty
- FocusNode

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Cancel action-এর জন্য FilledButton.tonal তৈরি করুন।
2. FilledButton ও FilledButton.tonal-এর visual hierarchy তুলনা করুন।
3. একটি icon ও label-সহ tonal button তৈরি করুন।
4. Disabled state-এর style customize করুন।
*/
