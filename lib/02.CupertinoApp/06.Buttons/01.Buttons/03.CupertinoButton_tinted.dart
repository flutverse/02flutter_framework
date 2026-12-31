// File: 03.CupertinoButton_tinted.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const TintedButtonApp());

class TintedButtonApp extends StatelessWidget {
  const TintedButtonApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: TintedButtonPage(),
  );
}

class TintedButtonPage extends StatelessWidget {
  const TintedButtonPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Tinted Button')),
    child: SafeArea(
      child: Center(
        child: CupertinoButton.tinted(
          onPressed: () => showCupertinoDialog<void>(
            context: context,
            builder: (dialogContext) => CupertinoAlertDialog(
              title: const Text('Action'),
              content: const Text('Tinted button pressed.'),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          minimumSize: const Size(44, 44),
          pressedOpacity: 0.75,
          borderRadius: BorderRadius.circular(14),
          child: const Text('Learn more'),
        ),
      ),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoButton.tinted দিয়ে tinted background-সহ iOS-style button তৈরি করা
হয়েছে। Tap করলে dialog দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. tinted constructor tinted button appearance দেয়।
2. onPressed tap action চালায়।
3. padding content-এর চারপাশে spacing দেয়।
4. minSize minimum height নির্ধারণ করে।
5. pressedOpacity press feedback-এর opacity নির্ধারণ করে।
6. borderRadius corner shape নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOBUTTON.TINTED
================================================================================
CupertinoButton.tinted হলো CupertinoButton-এর named constructor। এটি filled
button-এর তুলনায় হালকা tinted background দেয়, ফলে secondary বা less-emphasized
action-এর জন্য উপযোগী। Button-এর interaction standard CupertinoButton-এর মতো।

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
- autofocus: bool; initial focus।
- focusNode: FocusNode?; focus control।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoButton: standard button।
- CupertinoButton.filled: filled primary button।
- CupertinoDialogAction: alert dialog action।
- CupertinoAlertDialog: Cupertino alert surface।
- VoidCallback: callback type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- standard, filled ও tinted button পাশাপাশি রাখুন।
- button child-এ icon যোগ করুন।
- pressedOpacity পরিবর্তন করুন।
- disabled state পরীক্ষা করুন।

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
1. Tinted button-এর label পরিবর্তন করুন।
2. button-এ icon যোগ করুন।
3. তিন ধরনের CupertinoButton তুলনা করুন।
4. button চাপলে অন্য Cupertino page খুলুন।
================================================================================
*/
