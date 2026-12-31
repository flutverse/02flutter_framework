import 'package:material_ui/material_ui.dart';

void main() => runApp(const FilledButtonPracticeApp());

class FilledButtonPracticeApp extends StatelessWidget {
  const FilledButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const FilledButtonPracticePage(),
    );
  }
}

class FilledButtonPracticePage extends StatefulWidget {
  const FilledButtonPracticePage({super.key});

  @override
  State<FilledButtonPracticePage> createState() => _FilledButtonPracticePageState();
}

class _FilledButtonPracticePageState extends State<FilledButtonPracticePage> {
  String _message = 'Choose an action';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FilledButton Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_message),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() => _message = 'Filled action selected'),
              child: const Text('Continue'),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => setState(() => _message = 'Save action selected'),
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save'),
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
FilledButton ও FilledButton.icon দিয়ে Material 3-এর prominent filled action
দেখানো হয়েছে। Tap করলে parent state-এর message পরিবর্তিত হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp-এ teal ColorScheme seed দেওয়া হয়েছে।
2. FilledButton সাধারণ filled action button তৈরি করে।
3. FilledButton.icon icon ও label একসঙ্গে দেখায়।
4. onPressed tap হলে callback চালায়।
5. setState() message update করে UI rebuild করে।
6. onPressed null হলে button disabled হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FILLEDBUTTON
================================================================================
- FilledButton হলো Material 3-এর filled action button।
- এটি prominent/primary action-এর জন্য উপযুক্ত।
- এটি parent-controlled interaction widget; নিজের business state ধরে রাখে না।
- ButtonStyle দিয়ে foreground, background, padding, shape, elevation ও state
  appearance customize করা যায়।
- একই screen-এ action priority অনুযায়ী FilledButton, FilledButton.tonal,
  OutlinedButton ও TextButton নির্বাচন করা উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FilledButton({Key? key, required VoidCallback? onPressed, VoidCallback? onLongPress,
  ValueChanged<bool>? onHover, ValueChanged<bool>? onFocusChange,
  ButtonStyle? style, FocusNode? focusNode, bool autofocus = false,
  Clip clipBehavior = Clip.none, WidgetStatesController? statesController,
  required Widget? child})

- onPressed: VoidCallback?; tap callback, null হলে disabled।
- onLongPress: VoidCallback?; long-press callback।
- onHover/onFocusChange: pointer hover ও focus state callback।
- style: ButtonStyle?; button-এর visual configuration।
- focusNode/autofocus: keyboard focus control।
- clipBehavior: child clipping behavior।
- statesController: Widget state externally observe/control করার controller।
- child: Widget?; button content।

FilledButton.icon({required Widget icon, required Widget label, ...})
- icon: leading/trailing icon widget।
- label: button text/content।
- iconAlignment: icon ও label-এর relative position।

Useful methods:
- FilledButton.styleFrom(...): common ButtonStyle তৈরি করে।
- ButtonStyle.copyWith(...): selected style values override করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FilledButton.tonal: lower-emphasis filled action।
- OutlinedButton: outlined action।
- TextButton: low-emphasis text action।
- ButtonStyle: state-aware visual style।
- ButtonStyleButton: Material button base class।
- WidgetStateProperty: state অনুযায়ী property resolve করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- styleFrom() দিয়ে padding, shape ও foregroundColor পরিবর্তন করুন।
- onPressed null করে disabled state দেখুন।
- FilledButton.icon দিয়ে icon alignment পরীক্ষা করুন।
- WidgetStateProperty দিয়ে pressed/disabled state style করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- FilledButton
- ButtonStyle
- ButtonStyleButton
- WidgetStatesController
- WidgetStateProperty
- FocusNode
- FilledButtonThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি Submit FilledButton তৈরি করুন।
2. Submit button disabled/enabled state control করুন।
3. FilledButton.icon দিয়ে Download action তৈরি করুন।
4. ButtonStyle দিয়ে borderRadius ও padding customize করুন।
*/
