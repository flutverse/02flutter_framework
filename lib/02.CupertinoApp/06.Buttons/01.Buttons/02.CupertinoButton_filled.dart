// File: 02.CupertinoButton_filled.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const FilledButtonApp());

class FilledButtonApp extends StatelessWidget {
  const FilledButtonApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: FilledButtonPage(),
  );
}

class FilledButtonPage extends StatelessWidget {
  const FilledButtonPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Filled Button')),
    child: SafeArea(
      child: Center(
        child: CupertinoButton.filled(
          onPressed: () => showCupertinoDialog<void>(
            context: context,
            builder: (dialogContext) => CupertinoAlertDialog(
              title: const Text('Saved'),
              content: const Text('The filled button was pressed.'),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('OK'),
                ),
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          minimumSize: const Size(44, 44),
          pressedOpacity: 0.7,
          borderRadius: BorderRadius.circular(12),
          child: const Text('Save'),
        ),
      ),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoButton.filled দিয়ে filled iOS-style primary action তৈরি করা হয়েছে।
Tap করলে confirmation dialog দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. filled constructor filled button appearance দেয়।
2. onPressed tap action চালায়।
3. padding content-এর চারপাশে space দেয়।
4. minSize minimum height নির্ধারণ করে।
5. borderRadius button corner round করে।
6. pressedOpacity press feedback নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOBUTTON.FILLED
================================================================================
CupertinoButton.filled হলো CupertinoButton-এর named constructor। এটি primary
action-এর জন্য filled background style দেয়। Button-এর enabled state onPressed
callback-এর ওপর নির্ভর করে; callback null হলে button disabled হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; button content।
- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- padding: EdgeInsetsGeometry?; content padding।
- minSize: double?; minimum height।
- pressedOpacity: double; pressed opacity।
- borderRadius: BorderRadius?; corner radius।
- alignment: AlignmentGeometry; child alignment।
- autofocus: bool; initial focus request।
- focusNode: FocusNode?; focus control।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoButton: standard Cupertino button।
- CupertinoButton.tinted: tinted appearance।
- CupertinoDialogAction: dialog action button।
- showCupertinoDialog(): alert dialog show করে।
- VoidCallback: no-argument callback type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- button-এর child-এ icon ও label দিন।
- padding এবং minSize পরিবর্তন করুন।
- onPressed null করে disabled state দেখুন।
- long-press callback যোগ করে পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoButton
- CupertinoAlertDialog
- CupertinoDialogAction
- FocusNode
- BorderRadius
- VoidCallback

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Save-এর বদলে Submit label দিন।
2. button-এ save icon যোগ করুন।
3. disabled state পরীক্ষা করুন।
4. confirmation dialog-এর content পরিবর্তন করুন।
================================================================================
*/
