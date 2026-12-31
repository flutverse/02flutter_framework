// File: 02.CupertinoAlertDialog.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const AlertDialogApp());
class AlertDialogApp extends StatelessWidget {
  const AlertDialogApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: AlertDialogPage());
}
class AlertDialogPage extends StatelessWidget {
  const AlertDialogPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Alert Dialog')),
    child: SafeArea(child: Center(
      child: CupertinoButton(
        onPressed: () => showCupertinoDialog<void>(
          context: context,
          builder: (dialogContext) => CupertinoAlertDialog(
            title: const Text('Update available'),
            content: const Text('Restart the app to finish updating.'),
            actions: [
              CupertinoDialogAction(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Later'),
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Restart'),
              ),
            ],
          ),
        ),
        child: const Text('Open alert'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoAlertDialog দিয়ে update confirmation alert দেখানো হয়েছে। Dialog-এ
title, content এবং দুটি action রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. title dialog-এর heading।
2. content message বা explanation দেখায়।
3. actions-এ CupertinoDialogAction list দেওয়া হয়।
4. isDefaultAction default action-এর visual emphasis দেয়।
5. Navigator.pop(dialogContext) dialog বন্ধ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOALERTDIALOG
================================================================================
CupertinoAlertDialog হলো iOS-style alert surface। এটি সাধারণত showCupertinoDialog
এর builder থেকে modal route হিসেবে দেখানো হয়। Dialog-এ title ও content optional,
কিন্তু user decision-এর জন্য actions দেওয়া হয়। দীর্ঘ content বা অনেক action
থাকলে dialog-এর built-in scroll behavior কাজে লাগে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- title: Widget?; dialog heading।
- content: Widget?; explanatory content।
- actions: List<Widget>; action buttons।
- scrollController: ScrollController?; content scroll control।
- actionScrollController: ScrollController?; actions scroll control।
- insetAnimationDuration: Duration; inset animation duration।
- insetAnimationCurve: Curve; inset animation curve।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- showCupertinoDialog(): dialog route show করে।
- CupertinoDialogAction: dialog action button।
- Navigator.pop(): dialog dismiss করে।
- ScrollController: scroll position control।
- CupertinoPopupSurface: popup surface styling।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- title বাদ দিয়ে dialog পরীক্ষা করুন।
- content-এ দীর্ঘ text দিয়ে scroll দেখুন।
- destructive action যোগ করুন।
- actions-এর সংখ্যা বাড়িয়ে layout পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoAlertDialog
- CupertinoDialogAction
- CupertinoPopupSurface
- showCupertinoDialog
- ScrollController
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Delete confirmation alert তৈরি করুন।
2. Cancel ও Delete action যোগ করুন।
3. isDestructiveAction ব্যবহার করুন।
4. content-এ multi-line explanation দিন।
================================================================================
*/