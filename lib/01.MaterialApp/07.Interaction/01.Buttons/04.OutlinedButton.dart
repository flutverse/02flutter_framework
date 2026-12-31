import 'package:material_ui/material_ui.dart';

void main() => runApp(const OutlinedButtonPracticeApp());

class OutlinedButtonPracticeApp extends StatelessWidget {
  const OutlinedButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const OutlinedButtonPracticePage(),
    );
  }
}

class OutlinedButtonPracticePage extends StatefulWidget {
  const OutlinedButtonPracticePage({super.key});

  @override
  State<OutlinedButtonPracticePage> createState() =>
      _OutlinedButtonPracticePageState();
}

class _OutlinedButtonPracticePageState extends State<OutlinedButtonPracticePage> {
  String _message = 'Choose an outlined action';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OutlinedButton Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_message),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => setState(() => _message = 'Edit selected'),
              child: const Text('Edit'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => setState(() => _message = 'Upload selected'),
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload'),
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
OutlinedButton ও OutlinedButton.icon দিয়ে border-সহ action দেখানো হয়েছে।
Tap করলে parent state-এর message update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp teal ColorScheme provide করে।
2. OutlinedButton সাধারণত transparent/low-emphasis surface ও border দেখায়।
3. OutlinedButton.icon icon ও label একসঙ্গে দেখায়।
4. onPressed tap callback।
5. style দিয়ে border, foreground, padding ও shape customize করা যায়।
6. onPressed null হলে button disabled হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – OUTLINEDBUTTON
================================================================================
- OutlinedButton হলো Material Design outlined action button।
- FilledButton-এর চেয়ে কম emphasis এবং TextButton-এর চেয়ে বেশি visual boundary দেয়।
- Secondary action বা form-এর alternative action-এর জন্য ব্যবহার করা যায়।
- এটি parent-controlled; callback নিজে business state store করে না।
- ButtonStyle-এর side ও shape দিয়ে outline customize করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
OutlinedButton({Key? key, required VoidCallback? onPressed,
  VoidCallback? onLongPress, ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange, ButtonStyle? style,
  FocusNode? focusNode, bool autofocus = false,
  Clip clipBehavior = Clip.none, WidgetStatesController? statesController,
  required Widget? child})

- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- onHover/onFocusChange: hover/focus callbacks।
- style: ButtonStyle?; visual configuration।
- focusNode/autofocus: keyboard focus management।
- clipBehavior: child clipping।
- statesController: Widget state controller।
- child: button content।

OutlinedButton.icon({required Widget icon, required Widget label, ...})
- icon: icon widget।
- label: button content।
- iconAlignment: icon ও label-এর relative position।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- OutlinedButton.styleFrom(): common ButtonStyle তৈরি করে।
- OutlinedButtonThemeData: app-wide outlined button theme।
- ButtonStyle: state-aware style configuration।
- BorderSide: outline color/width।
- OutlinedBorder: button shape।
- FilledButton/TextButton: alternative emphasis levels।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- styleFrom(side: ...) দিয়ে border color ও width পরিবর্তন করুন।
- shape দিয়ে StadiumBorder ও RoundedRectangleBorder তুলনা করুন।
- Disabled state পরীক্ষা করুন।
- OutlinedButton.icon দিয়ে icon alignment পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- OutlinedButton
- OutlinedButtonThemeData
- ButtonStyle
- BorderSide
- OutlinedBorder
- WidgetStateProperty
- FocusNode

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি Cancel button তৈরি করুন।
2. BorderSide দিয়ে 2px teal outline দিন।
3. Icon-সহ outlined action তৈরি করুন।
4. FilledButton ও OutlinedButton-এর emphasis তুলনা করুন।
*/
