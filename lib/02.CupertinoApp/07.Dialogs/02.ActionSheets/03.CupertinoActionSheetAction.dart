// File: 03.CupertinoActionSheetAction.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const SheetActionApp());
class SheetActionApp extends StatelessWidget {
  const SheetActionApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SheetActionPage());
}
class SheetActionPage extends StatelessWidget {
  const SheetActionPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Action Sheet Action')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => showCupertinoModalPopup<void>(
          context: context,
          builder: (popupContext) => CupertinoActionSheet(
            title: const Text('Download options'),
            actions: [
              CupertinoActionSheetAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(popupContext),
                child: const Text('Download file'),
              ),
              CupertinoActionSheetAction(
                isDestructiveAction: true,
                onPressed: () => Navigator.pop(popupContext),
                child: const Text('Remove download'),
              ),
            ],
          ),
        ),
        child: const Text('Open sheet'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoActionSheetAction দিয়ে action sheet-এর Download ও Remove action
তৈরি করা হয়েছে। একটি default এবং অন্যটি destructive হিসেবে চিহ্নিত।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. child action-এর label।
2. onPressed action tap হলে চলে।
3. isDefaultAction default action appearance দেয়।
4. isDestructiveAction destructive appearance দেয়।
5. Navigator.pop(popupContext) modal sheet বন্ধ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOACTIONSHEETACTION
================================================================================
CupertinoActionSheetAction হলো CupertinoActionSheet-এর individual action
button। এটি সাধারণত action sheet-এর actions list-এর মধ্যে থাকে। Default action
এবং destructive action-এর semantic ও visual গুরুত্ব আলাদা করে বোঝাতে boolean
properties ব্যবহার করা হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- onPressed: VoidCallback?; action callback।
- child: Widget; button label/content।
- isDefaultAction: bool; default action style।
- isDestructiveAction: bool; destructive action style।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoActionSheet: action group container।
- showCupertinoModalPopup(): modal route show করে।
- CupertinoDialogAction: alert dialog-এর action।
- Navigator.pop(): modal route বন্ধ করে।
- VoidCallback: no-argument callback।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- default action ও destructive action তুলনা করুন।
- action callback-এ result ফেরত দিন।
- Cancel action আলাদা cancelButton হিসেবে যোগ করুন।
- action label দীর্ঘ হলে layout পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoActionSheetAction
- CupertinoActionSheet
- CupertinoDialogAction
- showCupertinoModalPopup
- Navigator
- VoidCallback

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Copy action যোগ করুন।
2. একটি action destructive করুন।
3. default action চিহ্নিত করুন।
4. action select করলে result ফেরত দিন।
================================================================================
*/