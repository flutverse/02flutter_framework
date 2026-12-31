// File: 03.CupertinoDialogAction.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const DialogActionApp());
class DialogActionApp extends StatelessWidget {
  const DialogActionApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: DialogActionPage());
}
class DialogActionPage extends StatelessWidget {
  const DialogActionPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Dialog Action')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => showCupertinoDialog<void>(
          context: context,
          builder: (dialogContext) => CupertinoAlertDialog(
            title: const Text('Delete item?'),
            content: const Text('This action cannot be undone.'),
            actions: [
              CupertinoDialogAction(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              CupertinoDialogAction(
                isDestructiveAction: true,
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Delete'),
              ),
            ],
          ),
        ),
        child: const Text('Show dialog'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoDialogAction দিয়ে alert-এর Cancel ও Delete action তৈরি করা হয়েছে।
Delete action destructive হিসেবে চিহ্নিত।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. child action-এর label।
2. onPressed action tap হলে চলে।
3. isDefaultAction default action-এর emphasis দেয়।
4. isDestructiveAction destructive action-এর style দেয়।
5. action-গুলো CupertinoAlertDialog-এর actions list-এ থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINODIALOGACTION
================================================================================
CupertinoDialogAction হলো CupertinoAlertDialog-এর action button। এটি dialog
action-এর iOS-style typography ও interaction সরবরাহ করে। সাধারণত actions list-এর
ভিতরে ব্যবহার করা হয়; action callback থেকে Navigator.pop() দিয়ে dialog বন্ধ
করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; action label/content।
- onPressed: VoidCallback?; tap callback।
- isDefaultAction: bool; default action style।
- isDestructiveAction: bool; destructive action style।
- textStyle: TextStyle?; label text style।
- mouseCursor: MouseCursor?; pointer cursor behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoAlertDialog: action list-এর dialog।
- showCupertinoDialog(): modal dialog route show করে।
- CupertinoActionSheetAction: action sheet-এর action।
- Navigator.pop(): dialog বন্ধ করে।
- VoidCallback: callback type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- isDefaultAction true করে দেখুন।
- isDestructiveAction true করে destructive appearance দেখুন।
- textStyle পরিবর্তন করুন।
- action callback-এ result ফেরত দিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoDialogAction
- CupertinoAlertDialog
- CupertinoActionSheetAction
- CupertinoActionSheet
- Navigator
- VoidCallback

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Cancel ও Save action তৈরি করুন।
2. Delete action destructive করুন।
3. default action style প্রয়োগ করুন।
4. dialog close-এর আগে result ফেরত দিন।
================================================================================
*/