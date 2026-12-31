// File: 01.CupertinoNavigationBar.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoNavigationBarApp());

class CupertinoNavigationBarApp extends StatelessWidget {
  const CupertinoNavigationBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
      home: NavigationBarPage(),
    );
  }
}

class NavigationBarPage extends StatelessWidget {
  const NavigationBarPage({super.key});

  void _showAddMessage(BuildContext context) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('New message'),
        content: const Text('The add action was pressed.'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        automaticallyImplyLeading: false,
        leading: const Icon(CupertinoIcons.mail),
        middle: const Text('Inbox'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => _showAddMessage(context),
          child: const Icon(CupertinoIcons.add),
        ),
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: const Border(
          bottom: BorderSide(
            color: CupertinoColors.separator,
            width: 0.5,
          ),
        ),
      ),
      child: const SafeArea(
        child: Center(
          child: Text(
            'Navigation bar with leading, middle and trailing.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoNavigationBar-এর leading, middle ও trailing অংশ দেখানো
হয়েছে। ডান পাশের add button চাপলে একটি CupertinoAlertDialog খুলবে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp হলো Cupertino application-এর root widget।
2. CupertinoPageScaffold page-এর মূল কাঠামো তৈরি করে।
3. navigationBar property-তে CupertinoNavigationBar বসানো হয়েছে।
4. leading বাম পাশে, middle মাঝখানে এবং trailing ডান পাশে content দেখায়।
5. CupertinoButton-এর onPressed callback dialog খোলে।
6. dialogContext ব্যবহার করে Navigator.pop() dialog বন্ধ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINONAVIGATIONBAR
================================================================================
CupertinoNavigationBar হলো iOS-ধাঁচের navigation bar। এটি সাধারণত
CupertinoPageScaffold-এর navigationBar property-তে ব্যবহার করা হয়।
এটি PreferredSizeWidget-এর পরিবর্তে ObstructingPreferredSizeWidget
interface implement করে, তাই page content-এর উপর bar-এর প্রভাবও জানাতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoNavigationBar-এর গুরুত্বপূর্ণ constructor parameters:

- leading: Widget?; বাম পাশের widget।
- middle: Widget?; সাধারণত page title।
- trailing: Widget?; ডান পাশের widget।
- backgroundColor: Color?; navigation bar-এর background।
- brightness: Brightness?; navigation bar-এর উপর system status-bar content-এর
  brightness নির্ধারণ করে।
- border: Border?; navigation bar-এর border।
- padding: EdgeInsetsDirectional?; leading ও trailing-এর horizontal padding।
- automaticallyImplyLeading: bool; route stack উপযুক্ত হলে leading back button
  স্বয়ংক্রিয়ভাবে দেখাবে কি না।
- transitionBetweenRoutes: bool; route transition-এর সময় navigation bar
  transition করবে কি না।
- heroTag: Object; route transition-এর Hero identity।
- previousPageTitle: String?; স্বয়ংক্রিয় back button-এর আগের page title।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoNavigationBarBackButton: Cupertino style-এর back button।
- CupertinoButton: Cupertino style-এর action button।
- CupertinoPageScaffold: navigation bar ও page content-এর scaffold।
- ObstructingPreferredSizeWidget: preferred size এবং content obstruction
  সম্পর্কে তথ্য দেয়।
- showCupertinoDialog(): Cupertino dialog দেখায়।
- Navigator.pop(): বর্তমান route বা dialog বন্ধ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- leading-এ Icon-এর বদলে CupertinoNavigationBarBackButton ব্যবহার করুন।
- middle-এ Text-এর বদলে অন্য widget বসিয়ে দেখুন।
- trailing-এ একাধিক action দেখাতে Row ব্যবহার করুন এবং width পরীক্ষা করুন।
- automaticallyImplyLeading true করে route stack-এ back button-এর আচরণ দেখুন।
- long title দিয়ে ছোট screen-এ layout পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoNavigationBar
- CupertinoNavigationBarBackButton
- CupertinoButton
- CupertinoPageScaffold
- CupertinoAlertDialog
- ObstructingPreferredSizeWidget
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. leading icon পরিবর্তন করুন।
2. middle title পরিবর্তন করে alignment দেখুন।
3. trailing-এ দ্বিতীয় action যোগ করুন।
4. dialog-এর title ও message পরিবর্তন করুন।
5. CupertinoPageRoute দিয়ে দ্বিতীয় page খুলে back navigation পরীক্ষা করুন।
================================================================================
*/
