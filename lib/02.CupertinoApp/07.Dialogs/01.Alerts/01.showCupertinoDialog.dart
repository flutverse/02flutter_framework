// File: 01.showCupertinoDialog.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const DialogFunctionApp());
class DialogFunctionApp extends StatelessWidget {
  const DialogFunctionApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: DialogFunctionPage());
}
class DialogFunctionPage extends StatelessWidget {
  const DialogFunctionPage({super.key});
  Future<void> _showDialog(BuildContext context) {
    return showCupertinoDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('Confirm action'),
        content: const Text('Do you want to continue?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('showCupertinoDialog')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => _showDialog(context),
        child: const Text('Show dialog'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showCupertinoDialog() দিয়ে CupertinoAlertDialog modal route হিসেবে দেখানো
হয়েছে। Cancel বা Continue চাপলে dialog বন্ধ হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showCupertinoDialog() dialog route push করে।
2. context থেকে Navigator নির্ধারণ করা হয়।
3. builder dialog widget তৈরি করে।
4. barrierDismissible true হলে barrier tap করে dialog বন্ধ করা যায়।
5. dialogContext দিয়ে Navigator.pop() dialog route বন্ধ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWCUPERTINODIALOG
================================================================================
showCupertinoDialog একটি function, widget নয়। এটি Cupertino-style modal
dialog route push করে এবং Future<T?> ফেরত দেয়। Dialog-এর UI builder callback
দিয়ে তৈরি হয়। Dialog বন্ধ করতে dialog route-এর Navigator.pop() ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- context: BuildContext; Navigator ও theme lookup-এর context, required।
- builder: WidgetBuilder; dialog widget তৈরি করে, required।
- barrierDismissible: bool; barrier tap-এ dismiss হবে কি না।
- useRootNavigator: bool; root Navigator ব্যবহার করবে কি না।
- routeSettings: RouteSettings?; route metadata।
- anchorPoint: Offset?; display feature অনুযায়ী dialog placement anchor।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoAlertDialog: alert dialog widget।
- CupertinoDialogAction: dialog-এর action button।
- Navigator.pop(): dialog route বন্ধ করে।
- Future<T?>: dialog route result-এর asynchronous return type।
- showDialog(): Material-style dialog helper।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- barrierDismissible false করে পরীক্ষা করুন।
- useRootNavigator false দিয়ে nested Navigator-এ পরীক্ষা করুন।
- Navigator.pop(context, result) দিয়ে result ফেরত দিন।
- dialog content দীর্ঘ হলে scroll behavior পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- showCupertinoDialog
- CupertinoAlertDialog
- CupertinoDialogAction
- Navigator
- RouteSettings
- BuildContext
- Future

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Delete confirmation dialog তৈরি করুন।
2. barrierDismissible বন্ধ করুন।
3. Continue চাপলে true result ফেরত দিন।
4. dialog-এ title ও content পরিবর্তন করুন।
================================================================================
*/