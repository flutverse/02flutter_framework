// File: 03.CupertinoSliverRefreshControl.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: RefreshPage(),
      );
}

class RefreshPage extends StatefulWidget {
  const RefreshPage({super.key});

  @override
  State<RefreshPage> createState() => _RefreshPageState();
}

class _RefreshPageState extends State<RefreshPage> {
  int _refreshCount = 0;

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _refreshCount++);
  }

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Pull to Refresh'),
        ),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            CupertinoSliverRefreshControl(
              onRefresh: _refresh,
              refreshTriggerPullDistance: 100,
              refreshIndicatorExtent: 60,
              builder: (
                context,
                refreshState,
                pulledExtent,
                refreshTriggerPullDistance,
                refreshIndicatorExtent,
              ) =>
                  Center(
                child: CupertinoActivityIndicator.partiallyRevealed(
                  radius: 12,
                  color: CupertinoColors.systemTeal,
                  progress: (pulledExtent / refreshTriggerPullDistance)
                      .clamp(0.0, 1.0)
                      .toDouble(),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Refresh count: $_refreshCount',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Refresh item ${index + 1}'),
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
এই উদাহরণে CustomScrollView-এর শুরুতে CupertinoSliverRefreshControl বসিয়ে
pull-to-refresh interaction দেখানো হয়েছে। Refresh শেষ হলে counter বাড়ে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoSliverRefreshControl একটি sliver; তাই CustomScrollView-এর slivers
   তালিকায় রাখা হয়েছে।
2. onRefresh asynchronous refresh কাজ সম্পন্ন হলে Future শেষ করে।
3. refreshTriggerPullDistance refresh শুরু হওয়ার pull threshold নির্ধারণ করে।
4. refreshIndicatorExtent refresh indicator-এর জায়গা নির্ধারণ করে।
5. builder pulledExtent অনুযায়ী আংশিক indicator দেখায়।
6. AlwaysScrollableScrollPhysics ছোট content হলেও pull gesture অনুমোদন করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSLIVERREFRESHCONTROL
================================================================================
CupertinoSliverRefreshControl হলো iOS-style pull-to-refresh sliver। এটি
CustomScrollView-এর slivers তালিকার শুরুতে ব্যবহার করা হয়। User নির্দিষ্ট
দূরত্ব পর্যন্ত pull করলে onRefresh callback চলে। Callback-এর Future সম্পন্ন
হলে refresh interaction শেষ হয়। Refresh control নিজে data fetch করে না;
সেটি onRefresh callback-এ implement করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- onRefresh: RefreshCallback; refresh কাজের Future ফেরত দেওয়া callback।
- refreshTriggerPullDistance: double; refresh trigger হওয়ার pull distance।
- refreshIndicatorExtent: double; refresh indicator-এর extent।
- builder: RefreshControlIndicatorBuilder; refresh state অনুযায়ী indicator
  Widget তৈরি করে।
- RefreshIndicatorMode: inactive, drag, armed, refresh, done state নির্দেশ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CustomScrollView: sliver-based scroll container।
- SliverToBoxAdapter: সাধারণ Widget-কে sliver-এ রূপান্তর করে।
- SliverList: scrollable list content।
- CupertinoActivityIndicator: loading indicator।
- AlwaysScrollableScrollPhysics: content ছোট হলেও scroll gesture অনুমোদন করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- onRefresh-এ বাস্তব asynchronous data reload যুক্ত করুন।
- refreshState অনুযায়ী আলাদা indicator বা status text দেখান।
- pulledExtent ও refreshTriggerPullDistance দিয়ে progress অনুপাত হিসাব করুন।
- error handling এবং refresh ব্যর্থ হলে user feedback যোগ করুন।
- refresh চলাকালে duplicate request যেন না হয় তা বিবেচনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSliverRefreshControl
- RefreshCallback
- RefreshControlIndicatorBuilder
- RefreshIndicatorMode
- CustomScrollView
- SliverList
- SliverToBoxAdapter
- CupertinoActivityIndicator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Pull করে refresh count বাড়ান।
2. refreshTriggerPullDistance পরিবর্তন করে threshold তুলনা করুন।
3. refreshState অনুযায়ী text বা icon দেখান।
4. asynchronous refresh-এ error handling যোগ করুন।
================================================================================
*/