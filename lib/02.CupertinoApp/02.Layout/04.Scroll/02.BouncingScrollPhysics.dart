// File: 02.BouncingScrollPhysics.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: BouncingListPage(),
      );
}

class BouncingListPage extends StatelessWidget {
  const BouncingListPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('BouncingScrollPhysics'),
        ),
        child: SafeArea(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: 30,
            itemBuilder: (context, index) => Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CupertinoColors.secondarySystemGroupedBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('Bounce item ${index + 1}'),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
ListView-তে BouncingScrollPhysics ব্যবহার করে iOS-style bouncing overscroll
behavior দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ListView.builder item-গুলো lazily তৈরি করে।
2. physics property scroll gesture ও boundary behavior নিয়ন্ত্রণ করে।
3. BouncingScrollPhysics scroll extent-এর বাইরে drag করলে bounce effect দেয়।
4. SafeArea content-কে system UI-এর জায়গা থেকে দূরে রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – BOUNCINGSCROLLPHYSICS
================================================================================
BouncingScrollPhysics হলো ScrollPhysics-এর subclass। এটি iOS-ধাঁচের bouncing
overscroll behavior তৈরি করে। এটি Widget নয়; scrollable widget-এর physics
property-তে দেওয়া configuration object। Content ছোট হলেও scroll gesture
অনুমোদন করতে AlwaysScrollableScrollPhysics-এর সঙ্গে parent হিসেবে compose
করতে হতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
BouncingScrollPhysics constructor-এর প্রাসঙ্গিক parameter:
- parent: ScrollPhysics?; অন্য physics-এর সঙ্গে behavior compose করে।

প্রাসঙ্গিক inherited API:
- applyPhysicsToUserOffset: user drag offset-এ physics প্রয়োগ করে।
- applyBoundaryConditions: scroll boundary-তে movement সীমাবদ্ধ করে।
- createBallisticSimulation: release-এর পর scrolling simulation তৈরি করে।
- shouldAcceptUserOffset: user scroll গ্রহণ করা হবে কি না নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ScrollPhysics: scroll behavior-এর base class।
- ClampingScrollPhysics: boundary-তে clamped scroll behavior।
- AlwaysScrollableScrollPhysics: content ছোট হলেও scroll gesture গ্রহণ করে।
- ScrollBehavior: platform অনুযায়ী scroll behavior কনফিগার করে।
- ScrollConfiguration: subtree-এর scroll behavior নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- BouncingScrollPhysics ও ClampingScrollPhysics তুলনা করুন।
- parent হিসেবে AlwaysScrollableScrollPhysics যোগ করে দেখুন।
- Android ও iOS platform-এ একই physics-এর behavior পর্যবেক্ষণ করুন।
- physics এবং ScrollBehavior-এর পার্থক্য বুঝুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- BouncingScrollPhysics
- ScrollPhysics
- ClampingScrollPhysics
- AlwaysScrollableScrollPhysics
- ScrollBehavior
- ScrollConfiguration
- ListView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. BouncingScrollPhysics-এর বদলে ClampingScrollPhysics ব্যবহার করুন।
2. parent হিসেবে AlwaysScrollableScrollPhysics যোগ করুন।
3. অল্প item দিয়ে overscroll behavior পরীক্ষা করুন।
4. CustomScrollView-এ একই physics প্রয়োগ করুন।
================================================================================
*/