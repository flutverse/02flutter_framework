// File: 01.CupertinoButton.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const ButtonApp());
class ButtonApp extends StatelessWidget {
  const ButtonApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: ButtonPage());
}
class ButtonPage extends StatelessWidget {
  const ButtonPage({super.key});
  void _showMessage(BuildContext context) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('Button pressed'),
        content: const Text('CupertinoButton action executed.'),
        actions: [CupertinoDialogAction(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('OK'))],
      ),
    );
  }
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('CupertinoButton')),
    child: SafeArea(child: Center(
      child: CupertinoButton(
        onPressed: () => _showMessage(context),
        onLongPress: () => _showMessage(context),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        color: CupertinoColors.systemTeal,
        disabledColor: CupertinoColors.systemGrey3,
        pressedOpacity: 0.6, minimumSize: Size(44, 44),
        borderRadius: BorderRadius.circular(12),
        child: const Text('Publish'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoButton দিয়ে iOS-style action button তৈরি করা হয়েছে। Tap বা long press
করলে CupertinoAlertDialog দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. onPressed সাধারণ tap action।
2. onLongPress দীর্ঘক্ষণ press করলে callback চালায়।
3. color button background নির্ধারণ করে।
4. disabledColor callback null হলে disabled appearance নির্ধারণ করে।
5. minSize button-এর minimum height নির্ধারণ করে।
6. pressedOpacity press feedback-এর সময় opacity নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOBUTTON
================================================================================
CupertinoButton হলো iOS design-এর tappable button। সাধারণত text বা icon-এর
সঙ্গে action চালাতে ব্যবহৃত হয়। onPressed null হলে button disabled হয়।
এটি child গ্রহণ করে; child-এর size ও padding মিলিয়ে button-এর layout তৈরি হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; button content, required।
- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- padding: EdgeInsetsGeometry?; content padding।
- color: Color?; background color।
- disabledColor: Color?; disabled background।
- minSize: double?; minimum button height।
- pressedOpacity: double; pressed state opacity।
- borderRadius: BorderRadius?; corner radius।
- alignment: AlignmentGeometry; child alignment।
- focusNode: FocusNode?; keyboard focus।
- autofocus: bool; initial focus request।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoButton.filled: filled appearance-এর named constructor।
- CupertinoButton.tinted: tinted appearance-এর named constructor।
- CupertinoAlertDialog: Cupertino alert।
- VoidCallback: no-argument callback type।
- FocusNode: focus management।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- onPressed null করে disabled state পরীক্ষা করুন।
- padding ও minSize পরিবর্তন করুন।
- child হিসেবে Icon এবং Text একসঙ্গে দিন।
- borderRadius ও pressedOpacity পরিবর্তন করে দেখুন।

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
1. Button label পরিবর্তন করুন।
2. icon ও text একসঙ্গে দেখান।
3. disabled state পরীক্ষা করুন।
4. long press-এর জন্য আলাদা message দেখান।
================================================================================
*/