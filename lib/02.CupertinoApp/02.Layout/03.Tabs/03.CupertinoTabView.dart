// File: 03.CupertinoTabView.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text('CupertinoTabView demo'),
          ),
          child: SafeArea(
            child: CupertinoTabView(
              builder: _buildTab,
            ),
          ),
        ),
      );

  static Widget _buildTab(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.folder_fill, size: 60),
            const SizedBox(height: 12),
            const Text(
              'Tab Content',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            CupertinoButton(
              onPressed: () => Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (context) => const DetailPage(),
                ),
              ),
              child: const Text('Open detail page'),
            ),
          ],
        ),
      );
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text('Detail'),
        ),
        child: Center(child: Text('Detail page')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTabView একটি tab-এর content ও নিজস্ব navigation stack তৈরি করে।
এখানে button চাপলে একই tab-এর Navigator দিয়ে DetailPage খোলে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. builder হলো required WidgetBuilder; এটি tab-এর root content ফেরত দেয়।
2. CupertinoTabView tab-এর জন্য Navigator সরবরাহ করে।
3. Navigator.push একটি CupertinoPageRoute push করে।
4. DetailPage একই tab-এর navigation stack-এর অংশ হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTABVIEW
================================================================================
CupertinoTabView সাধারণত CupertinoTabScaffold-এর tabBuilder থেকে ফেরত দেওয়া
হয়। এটি প্রতিটি tab-এর জন্য পৃথক Navigator এবং route history দেয়, যাতে এক tab
থেকে অন্য tab-এ গেলে আগের tab-এর navigation stack বজায় থাকে।
একা ব্যবহার করলেও এটি নিজস্ব nested navigation context তৈরি করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- builder: WidgetBuilder; tab-এর root widget তৈরি করে (required)।
- routes: Map<String, WidgetBuilder>; named route map।
- onGenerateRoute: RouteFactory?; route তৈরি করার callback।
- navigatorKey: GlobalKey<NavigatorState>?; nested Navigator-এর key।
- defaultTitle: String?; default route title।
- restorationScopeId: String?; state restoration scope identifier।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator: route push/pop করে।
- CupertinoPageRoute: Cupertino-style page transition।
- Route: navigation stack-এর route abstraction।
- WidgetBuilder: BuildContext নিয়ে Widget ফেরত দেয়।
- CupertinoTabScaffold: tab navigation scaffold।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- DetailPage থেকে Navigator.pop দিয়ে ফিরে আসুন।
- named routes ব্যবহার করে route navigation অনুশীলন করুন।
- প্রতিটি tab-এ আলাদা CupertinoTabView বসিয়ে independent stack তৈরি করুন।
- nested Navigator-এর back behavior পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabView
- CupertinoTabScaffold
- Navigator
- NavigatorState
- CupertinoPageRoute
- Route
- WidgetBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. DetailPage-এ back button যোগ করুন।
2. দ্বিতীয় detail route push করুন।
3. routes map দিয়ে named route তৈরি করুন।
4. tab change করার পর route history বজায় থাকে কি না পরীক্ষা করুন।
================================================================================
*/