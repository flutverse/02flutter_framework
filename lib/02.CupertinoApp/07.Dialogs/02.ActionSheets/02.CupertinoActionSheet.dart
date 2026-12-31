// File: 02.CupertinoActionSheet.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const ActionSheetApp());
class ActionSheetApp extends StatelessWidget {
  const ActionSheetApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: ActionSheetPage());
}
class ActionSheetPage extends StatelessWidget {
  const ActionSheetPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Action Sheet')),
    child: SafeArea(child: Center(
      child: CupertinoButton(
        onPressed: () => showCupertinoModalPopup<void>(
          context: context,
          builder: (popupContext) => CupertinoActionSheet(
            title: const Text('Manage document'),
            message: const Text('Choose what you want to do.'),
            actions: [
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(popupContext),
                child: const Text('Rename'),
              ),
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(popupContext),
                isDestructiveAction: true,
                child: const Text('Delete'),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(popupContext),
              child: const Text('Cancel'),
            ),
          ),
        ),
        child: const Text('Show actions'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoActionSheet দিয়ে document management-এর action list দেখানো হয়েছে।
Rename, Delete ও Cancel action popup বন্ধ করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. title sheet-এর heading।
2. message action list-এর অতিরিক্ত ব্যাখ্যা।
3. actions-এ একাধিক CupertinoActionSheetAction থাকে।
4. cancelButton আলাদা cancel action দেখায়।
5. showCupertinoModalPopup sheet-কে modal route হিসেবে দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOACTIONSHEET
================================================================================
CupertinoActionSheet হলো iOS-style action menu surface, সাধারণত নিচ থেকে
modal popup হিসেবে আসে। এটি title, message, action list এবং optional cancel
button সমর্থন করে। Widget নিজে modal route তৈরি করে না; showCupertinoModalPopup
দিয়ে উপস্থাপন করা হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- title: Widget?; sheet heading।
- message: Widget?; explanatory message।
- actions: List<Widget>; primary action list।
- cancelButton: Widget?; separate cancel button।
- messageScrollController: ScrollController?; message scroll control।
- actionScrollController: ScrollController?; actions scroll control।
- clipBehavior: Clip; content clipping behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- showCupertinoModalPopup(): action sheet modal route-এ দেখায়।
- CupertinoActionSheetAction: sheet action row।
- Navigator.pop(): sheet dismiss করে।
- CupertinoPopupSurface: popup surface widget।
- ScrollController: scroll position control।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- cancelButton বাদ দিয়ে sheet দেখুন।
- destructive action-এর style পরীক্ষা করুন।
- actions অনেক হলে scrolling পরীক্ষা করুন।
- action নির্বাচন করে result ফেরত দিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoActionSheet
- CupertinoActionSheetAction
- showCupertinoModalPopup
- CupertinoPopupSurface
- ScrollController
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Share ও Copy action যোগ করুন।
2. Delete-কে destructive action করুন।
3. title ও message পরিবর্তন করুন।
4. cancel button-এর label পরিবর্তন করুন।
================================================================================
*/