import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextButtonPracticeApp());

class TextButtonPracticeApp extends StatelessWidget {
  const TextButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const TextButtonPracticePage(),
    );
  }
}

class TextButtonPracticePage extends StatefulWidget {
  const TextButtonPracticePage({super.key});

  @override
  State<TextButtonPracticePage> createState() => _TextButtonPracticePageState();
}

class _TextButtonPracticePageState extends State<TextButtonPracticePage> {
  String _message = 'Choose a text action';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextButton Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_message),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => setState(() => _message = 'Learn more selected'),
              child: const Text('Learn more'),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _message = 'Open selected'),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open'),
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
TextButton ও TextButton.icon দিয়ে low-emphasis action দেখানো হয়েছে। Tap করলে
message update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp teal ColorScheme provide করে।
2. TextButton সাধারণত transparent background-এ text action দেখায়।
3. TextButton.icon icon ও label একসঙ্গে দেখায়।
4. onPressed tap callback।
5. style দিয়ে foreground, text style, padding ও overlay customize করা যায়।
6. onPressed null হলে button disabled হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TEXTBUTTON
================================================================================
- TextButton হলো Material Design low-emphasis action button।
- যেখানে filled background বা prominent outline প্রয়োজন নেই, সেখানে ব্যবহার করো।
- Dialog action, secondary navigation বা compact inline action-এর জন্য উপযোগী।
- এটি parent-controlled; onPressed callback action trigger করে।
- ButtonStyle দিয়ে state-based foreground, overlay ও typography customize করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
TextButton({Key? key, required VoidCallback? onPressed,
  VoidCallback? onLongPress, ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange, ButtonStyle? style,
  FocusNode? focusNode, bool autofocus = false,
  Clip clipBehavior = Clip.none, WidgetStatesController? statesController,
  required Widget? child})

- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- onHover/onFocusChange: hover ও focus callbacks।
- style: ButtonStyle?; visual configuration।
- focusNode/autofocus: keyboard focus management।
- clipBehavior: child clipping।
- statesController: button state controller।
- child: button content।

TextButton.icon({required Widget icon, required Widget label, ...})
- icon: icon widget।
- label: button content।
- iconAlignment: icon ও label-এর relative position।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextButton.styleFrom(): common ButtonStyle তৈরি করে।
- TextButtonThemeData: app-wide text button theme।
- ButtonStyle: state-aware visual configuration।
- ButtonStyleButton: Material button base class।
- FilledButton/OutlinedButton: higher emphasis alternatives।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- styleFrom() দিয়ে foregroundColor ও padding পরিবর্তন করুন।
- Disabled state পরীক্ষা করুন।
- TextButton.icon দিয়ে leading icon যোগ করুন।
- WidgetStateProperty দিয়ে pressed/hovered style তৈরি করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- TextButton
- TextButtonThemeData
- ButtonStyle
- ButtonStyleButton
- WidgetStateProperty
- FocusNode
- WidgetStatesController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Dialog-এর জন্য Cancel TextButton তৈরি করুন।
2. TextButton.icon দিয়ে Help action তৈরি করুন।
3. Hover ও pressed overlay customize করুন।
4. একই action-কে FilledButton, OutlinedButton ও TextButton-এ তুলনা করুন।
*/
