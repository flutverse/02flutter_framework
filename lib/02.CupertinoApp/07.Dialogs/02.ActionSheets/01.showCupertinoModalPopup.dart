// File: 01.showCupertinoModalPopup.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const ModalPopupApp());
class ModalPopupApp extends StatelessWidget {
  const ModalPopupApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: ModalPopupPage());
}
class ModalPopupPage extends StatelessWidget {
  const ModalPopupPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Modal Popup')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => showCupertinoModalPopup<String>(
          context: context,
          barrierDismissible: true,
          builder: (popupContext) => CupertinoActionSheet(
            title: const Text('Choose an option'),
            message: const Text('Select an action below.'),
            actions: [
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(popupContext, 'Save'),
                child: const Text('Save'),
              ),
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(popupContext, 'Edit'),
                child: const Text('Edit'),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(popupContext),
              child: const Text('Cancel'),
            ),
          ),
        ),
        child: const Text('Open action sheet'),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showCupertinoModalPopup() দিয়ে CupertinoActionSheet modal popup হিসেবে দেখানো
হয়েছে। Action নির্বাচন করলে popup route বন্ধ হয় এবং result ফেরত যেতে পারে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showCupertinoModalPopup() modal route push করে।
2. builder popup widget তৈরি করে।
3. barrierDismissible barrier tap-এ dismiss নিয়ন্ত্রণ করে।
4. CupertinoActionSheet action list ও cancel button দেখায়।
5. Navigator.pop(popupContext, result) popup বন্ধ করে result ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWCUPERTINOMODALPOPUP
================================================================================
showCupertinoModalPopup একটি function, widget নয়। এটি screen-এর নিচ থেকে
Cupertino-style modal popup route দেখায়। Builder callback popup content তৈরি
করে। এটি action sheet, custom menu বা compact modal content দেখাতে ব্যবহৃত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- context: BuildContext; Navigator lookup context, required।
- builder: WidgetBuilder; popup widget builder, required।
- barrierDismissible: bool; barrier tap-এ dismiss।
- filter: ImageFilter?; backdrop filter।
- barrierColor: Color?; modal barrier color।
- useRootNavigator: bool; root Navigator ব্যবহার করবে কি না।
- semanticsDismissible: bool; semantics tree-তে barrier dismissibility।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoActionSheet: action sheet widget।
- CupertinoActionSheetAction: action sheet button।
- Navigator.pop(): popup বন্ধ করে result দিতে পারে।
- Future<T?>: popup result-এর return type।
- showModalBottomSheet(): Material-style counterpart।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- barrierDismissible false করে পরীক্ষা করুন।
- barrierColor পরিবর্তন করুন।
- useRootNavigator false দিয়ে nested navigator-এ পরীক্ষা করুন।
- popup result await করে page state update করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- showCupertinoModalPopup
- CupertinoActionSheet
- CupertinoActionSheetAction
- Navigator
- BuildContext
- ImageFilter
- Future

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Share action যোগ করুন।
2. selected action result হিসেবে ফেরত দিন।
3. barrier dismiss বন্ধ করুন।
4. একটি custom popup surface তৈরি করুন।
================================================================================
*/