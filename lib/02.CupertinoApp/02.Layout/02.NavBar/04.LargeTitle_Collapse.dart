// File: 04.LargeTitle_Collapse.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: LargeTitlePage(),
      );
}

class LargeTitlePage extends StatelessWidget {
  const LargeTitlePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        child: CustomScrollView(
          slivers: [
            const CupertinoSliverNavigationBar(
              largeTitle: Text('Library'),
              middle: Text('Books'),
              trailing: Icon(CupertinoIcons.book_fill),
              backgroundColor: CupertinoColors.systemBackground,
              stretch: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: CupertinoColors.secondarySystemGroupedBackground,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Book item ${index + 1}'),
                ),
                childCount: 24,
              ),
            ),
          ],
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoSliverNavigationBar-এর largeTitle collapse এবং stretch
behavior দেখানো হয়েছে। Scroll করলে বড় title compact navigation bar-এ পরিণত হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CustomScrollView sliver-based scrolling পরিচালনা করে।
2. CupertinoSliverNavigationBar expanded ও collapsed header দেখায়।
3. largeTitle expanded অবস্থার বড় title।
4. middle collapsed অবস্থার compact title।
5. stretch: true হলে scroll view-এর leading edge ছাড়িয়ে drag করলে header stretch
   করতে পারে।
6. SliverList বইয়ের item-গুলো lazyভাবে তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LARGE TITLE COLLAPSE
================================================================================
Large title collapse কোনো আলাদা widget নয়; এটি CupertinoSliverNavigationBar-এর
scroll-dependent behavior। Header-টি CustomScrollView-এর slivers তালিকায় থাকতে
হবে। Scroll position বদলালে expanded large title সংকুচিত হয়ে compact title
দেখায়। stretch property overscroll-এর সময় অতিরিক্ত stretch behavior নিয়ন্ত্রণ
করে; এটি collapse behavior-এর বিকল্প নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- largeTitle: Widget; expanded header-এর বড় title।
- middle: Widget?; compact header-এর title।
- stretch: bool; overscroll-এ header stretch হবে কি না।
- backgroundColor: Color?; header background।
- leading: Widget?; বাম পাশের content।
- trailing: Widget?; ডান পাশের content।
- border: Border?; header-এর নিচের border।
- alwaysShowMiddle: bool; middle title-এর visibility behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CustomScrollView: sliver scroll container।
- SliverList: vertical sliver list।
- SliverChildBuilderDelegate: lazy child builder।
- ScrollController: scroll position নিয়ন্ত্রণ ও পর্যবেক্ষণ করে।
- ScrollNotification: scroll activity সম্পর্কে notification দেয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- list-এর item সংখ্যা বাড়িয়ে collapse transition পর্যবেক্ষণ করুন।
- stretch false করে overscroll behavior তুলনা করুন।
- largeTitle-এর font ও content পরিবর্তন করুন।
- long title এবং narrow screen-এ overflow বা clipping পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSliverNavigationBar
- CustomScrollView
- SliverList
- SliverChildBuilderDelegate
- ScrollController
- ScrollNotification
- SliverGrid

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. stretch true ও false করে পার্থক্য লিখুন।
2. largeTitle এবং middle-এর title আলাদা করুন।
3. SliverList-এ অন্তত 30টি item দেখান।
4. ScrollController দিয়ে scroll position পর্যবেক্ষণ করুন।
================================================================================
*/