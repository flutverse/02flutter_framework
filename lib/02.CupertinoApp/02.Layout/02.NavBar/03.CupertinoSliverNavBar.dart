// File: 03.CupertinoSliverNavBar.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: SliverNavigationPage(),
      );
}

class SliverNavigationPage extends StatelessWidget {
  const SliverNavigationPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        child: CustomScrollView(
          slivers: [
            const CupertinoSliverNavigationBar(
              largeTitle: Text('Messages'),
              leading: Icon(CupertinoIcons.back),
              middle: Text('Inbox'),
              trailing: Icon(CupertinoIcons.pen),
              backgroundColor: CupertinoColors.systemBackground,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Text('Message ${index + 1}'),
                ),
                childCount: 20,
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
CupertinoSliverNavigationBar একটি scroll-aware navigation header। CustomScrollView
scroll করলে large title compact navigation bar-এ collapse হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoPageScaffold page-এর outer structure দেয়।
2. CustomScrollView sliver children-কে একসঙ্গে scroll করে।
3. CupertinoSliverNavigationBar scroll-aware header তৈরি করে।
4. largeTitle বড় অবস্থার title এবং middle compact অবস্থার title।
5. SliverList scrollable list content তৈরি করে।
6. SliverChildBuilderDelegate প্রয়োজন অনুযায়ী list item তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSLIVERNAVIGATIONBAR
================================================================================
CupertinoSliverNavigationBar হলো sliver-based Cupertino navigation header।
এটি CustomScrollView-এর slivers তালিকায় বসাতে হয়; সাধারণ Column বা ListView-এর
সরাসরি child হিসেবে নয়। Scroll position অনুযায়ী large title collapse হয়।
এটি CupertinoPageScaffold-এর navigationBar property-তে ব্যবহৃত
CupertinoNavigationBar থেকে আলাদা।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- largeTitle: Widget; expanded অবস্থায় বড় title।
- middle: Widget?; collapsed অবস্থায় compact title।
- leading: Widget?; বাম পাশের content।
- trailing: Widget?; ডান পাশের content।
- backgroundColor: Color?; bar background।
- border: Border?; নিচের border।
- stretch: bool; overscroll-এর সময় header stretch হবে কি না।
- alwaysShowMiddle: bool; middle title-এর visibility behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CustomScrollView: sliver-based scroll view।
- SliverList: sliver list layout।
- SliverChildBuilderDelegate: list child lazily তৈরি করে।
- SliverToBoxAdapter: সাধারণ Widget-কে sliver-এ wrap করে।
- CupertinoPageScaffold: Cupertino page structure।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- largeTitle ও middle-এর title আলাদা করে পরিবর্তন করুন।
- leading ও trailing-এ CupertinoButton ব্যবহার করুন।
- SliverList-এর পরিবর্তে SliverGrid ব্যবহার করে দেখুন।
- দীর্ঘ list দিয়ে collapse behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSliverNavigationBar
- CupertinoPageScaffold
- CustomScrollView
- SliverList
- SliverChildBuilderDelegate
- SliverGrid
- SliverToBoxAdapter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. list item সংখ্যা বাড়িয়ে scroll করুন।
2. largeTitle ও middle-এর text পরিবর্তন করুন।
3. trailing action-এ CupertinoButton যোগ করুন।
4. SliverList-কে SliverGrid দিয়ে প্রতিস্থাপন করুন।
================================================================================
*/