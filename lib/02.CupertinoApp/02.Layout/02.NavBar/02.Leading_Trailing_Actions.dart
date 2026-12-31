// File: 02.Leading_Trailing_Actions.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: ActionsHomePage(),
      );
}

class ActionsHomePage extends StatelessWidget {
  const ActionsHomePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text('Home')),
        child: SafeArea(
          child: Center(
            child: CupertinoButton.filled(
              onPressed: () => Navigator.of(context).push(
                CupertinoPageRoute<void>(builder: (_) => const ActionsPage()),
              ),
              child: const Text('Open profile actions'),
            ),
          ),
        ),
      );
}

class ActionsPage extends StatelessWidget {
  const ActionsPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Icon(CupertinoIcons.chevron_back),
          ),
          middle: const Text('Profile'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => showCupertinoDialog<void>(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: const Text('Search'),
                    content: const Text('Search action selected.'),
                    actions: [
                      CupertinoDialogAction(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                ),
                child: const Icon(CupertinoIcons.search),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => showCupertinoDialog<void>(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: const Text('More options'),
                    actions: [
                      CupertinoDialogAction(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
                child: const Icon(CupertinoIcons.ellipsis_circle),
              ),
            ],
          ),
        ),
        child: const SafeArea(
          child: Center(child: Text('Actions on both ends')),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoNavigationBar-এর leading ও trailing অংশে action button
দেখানো হয়েছে। Search ও more button চাপলে Cupertino dialog খোলে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ActionsPage একটি CupertinoPageScaffold তৈরি করে।
2. leading বাম পাশে back action দেখায়।
3. middle navigation bar-এর title দেখায়।
4. trailing-এর Row-তে দুটি action button রাখা হয়েছে।
5. CupertinoButton-এর onPressed callback-এ dialog দেখানো হয়েছে।
6. Navigator.maybePop বর্তমান route pop করা সম্ভব হলে pop করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LEADING AND TRAILING ACTIONS
================================================================================
CupertinoNavigationBar-এর leading সাধারণত back/menu action-এর জন্য এবং
trailing এক বা একাধিক action-এর জন্য ব্যবহৃত হয়। দুই property-ই Widget? নেয়।
একাধিক trailing action সাজাতে Row ব্যবহার করা যায়; mainAxisSize.min দিলে Row
শুধু প্রয়োজনীয় জায়গা নেয়। Action button-এ অর্থপূর্ণ callback দিতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- leading: Widget?; navigation bar-এর বাম পাশের widget।
- middle: Widget?; কেন্দ্রীয় title widget।
- trailing: Widget?; ডান পাশের widget।
- CupertinoButton.onPressed: VoidCallback?; button press callback।
- CupertinoButton.padding: button-এর ভিতরের padding।
- Navigator.maybePop: বর্তমান route pop করা সম্ভব হলে pop করে।
- showCupertinoDialog: Cupertino-style dialog দেখায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Row: child widgets horizontalভাবে সাজায়।
- MainAxisSize.min: Row-কে content-এর প্রয়োজনীয় width নিতে বলে।
- CupertinoAlertDialog: Cupertino-style alert dialog।
- CupertinoDialogAction: dialog-এর action button।
- Navigator: route navigation পরিচালনা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- trailing-এ দুইটির বেশি action যোগ করে spacing পরীক্ষা করুন।
- leading-এ menu button বসিয়ে drawer বা custom menu খুলুন।
- button-এর semantic label ও tooltip প্রয়োজন অনুযায়ী যোগ করুন।
- narrow screen-এ action-এর সংখ্যা সীমিত রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoNavigationBar
- CupertinoButton
- CupertinoPageScaffold
- CupertinoAlertDialog
- CupertinoDialogAction
- Row
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Search action-এর dialog-এর বদলে search page খুলুন।
2. trailing-এ একটি নতুন action যোগ করুন।
3. leading button দিয়ে আগের route-এ ফিরে যান।
4. ছোট screen-এ action group-এর layout পরীক্ষা করুন।
================================================================================
*/