import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RefreshIndicatorPracticeApp());

class RefreshIndicatorPracticeApp extends StatelessWidget {
  const RefreshIndicatorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const RefreshIndicatorPracticePage(),
    );
  }
}

class RefreshIndicatorPracticePage extends StatefulWidget {
  const RefreshIndicatorPracticePage({super.key});

  @override
  State<RefreshIndicatorPracticePage> createState() =>
      _RefreshIndicatorPracticePageState();
}

class _RefreshIndicatorPracticePageState
    extends State<RefreshIndicatorPracticePage> {
  final List<String> _items = List.generate(20, (index) => 'Item ${index + 1}');
  int _counter = 20;

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _counter++;
      _items.insert(0, 'New item $_counter');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RefreshIndicator Practice')),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: Colors.teal,
        backgroundColor: Colors.white,
        displacement: 40,
        edgeOffset: 0,
        strokeWidth: 3,
        triggerMode: RefreshIndicatorTriggerMode.onEdge,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _items.length,
          itemBuilder: (context, index) => ListTile(
            leading: const Icon(Icons.refresh),
            title: Text(_items[index]),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. RefreshIndicatorPracticePage একটি StatefulWidget।
2. _onRefresh() asynchronous operation চালায় এবং Future<void> ফেরত দেয়।
3. Future complete হওয়ার আগে setState দিয়ে list update করা হয়।
4. RefreshIndicator child হিসেবে vertical ListView.builder পেয়েছে।
5. AlwaysScrollableScrollPhysics content ছোট হলেও pull gesture allow করে।
6. color ও backgroundColor progress indicator-এর appearance নির্ধারণ করে।
7. displacement, edgeOffset ও strokeWidth indicator layout/style configure করে।
8. triggerMode: onEdge হলে scrollable edge-এ থাকা অবস্থায় pull শুরু করতে হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – REFRESHINDICATOR
================================================================================

📌 RefreshIndicator-এর কাজ:
   - Material pull-to-refresh interaction তৈরি করে।
   - Vertical scrollable overscroll করলে circular progress indicator দেখায়।
   - onRefresh callback-এর Future complete হলে indicator dismiss হয়।

📌 Widget type:
   - RefreshIndicator একটি StatefulWidget।
   - এটি vertical Scrollable descendant-এর ScrollNotification observe করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child required।
   2. onRefresh required এবং Future<void> ফেরত দিতে হবে।
   3. displacement default 40.0।
   4. edgeOffset default 0.0।
   5. strokeWidth default RefreshProgressIndicator.defaultStrokeWidth (2.0)।
   6. triggerMode default RefreshIndicatorTriggerMode.onEdge।
   7. elevation default 2.0।
   8. color null হলে ThemeData.colorScheme.primary ব্যবহার হয়।
   9. backgroundColor null হলে ThemeData.canvasColor ব্যবহার হয়।
   10. notificationPredicate default depth 0-এর scroll notification গ্রহণ করে।
   11. RefreshIndicator শুধুমাত্র vertical scroll view-এর সঙ্গে ব্যবহার করা যায়।
   12. Empty বা viewport-এর চেয়ে ছোট content-এ pull-to-refresh দেখাতে
       AlwaysScrollableScrollPhysics ব্যবহার করো।

📌 Trigger modes:
   - onEdge: Drag শুরু হওয়ার সময় scrollable edge-এ থাকতে হবে।
   - anywhere: Scrollable-এর যেকোনো অবস্থান থেকে overscroll drag trigger হতে পারে।

📌 শেখার লক্ষ্য:
   - Async refresh callback তৈরি করা।
   - Empty content-এ pull-to-refresh enable করা।
   - Trigger mode ও indicator appearance configure করা।
   - Programmatic refresh trigger করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – REFRESHINDICATOR
================================================================================

RefreshIndicator({
  Key? key,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  required RefreshCallback onRefresh,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate notificationPredicate =
      defaultScrollNotificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
  double elevation = 2.0,
  required Widget child,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. displacement → double
   - Default 40.0।
   - Refresh indicator settle হওয়ার target displacement।

3. edgeOffset → double
   - Default 0.0।
   - Scrollable edge থেকে indicator appearance শুরু হওয়ার offset।

4. onRefresh → RefreshCallback
   - Required।
   - Refresh operation চালায় এবং completion Future ফেরত দেয়।

5. color → Color?
   - Progress indicator-এর foreground color।
   - null হলে ColorScheme.primary ব্যবহার হয়।

6. backgroundColor → Color?
   - Indicator circle-এর background color।
   - null হলে ThemeData.canvasColor ব্যবহার হয়।

7. notificationPredicate → ScrollNotificationPredicate
   - Default defaultScrollNotificationPredicate।
   - কোন ScrollNotification handle হবে তা নির্ধারণ করে।

8. semanticsLabel → String?
   - Accessibility label।

9. semanticsValue → String?
   - Accessibility progress value।

10. strokeWidth → double
    - Default RefreshProgressIndicator.defaultStrokeWidth (2.0)।
    - Progress arc-এর line thickness।

11. triggerMode → RefreshIndicatorTriggerMode
    - Default RefreshIndicatorTriggerMode.onEdge।
    - Pull-to-refresh কোথা থেকে trigger হতে পারে তা নির্ধারণ করে।

12. elevation → double
    - Default 2.0।
    - Indicator-এর Material elevation।

13. child → Widget
    - Required।
    - Vertical scrollable descendant।

================================================================================
🇧🇩 4.1 REFRESHINDICATOR NAMED CONSTRUCTORS
================================================================================

📌 A. RefreshIndicator.adaptive

RefreshIndicator.adaptive({
  Key? key,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  required RefreshCallback onRefresh,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate notificationPredicate =
      defaultScrollNotificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
  double elevation = 2.0,
  required Widget child,
})

   - iOS/macOS-এ CupertinoActivityIndicator দেখায়।
   - অন্যান্য platform-এ Material circular progress indicator দেখায়।
   - Cupertino indicator ব্যবহৃত হলে backgroundColor, semanticsLabel,
     semanticsValue ও strokeWidth উপেক্ষিত হয়।

📌 B. RefreshIndicator.noSpinner

RefreshIndicator.noSpinner({
  Key? key,
  required RefreshCallback onRefresh,
  ValueChanged<RefreshIndicatorStatus?>? onStatusChange,
  ScrollNotificationPredicate notificationPredicate =
      defaultScrollNotificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
  double elevation = 2.0,
  required Widget child,
})

   - Circular spinner না দেখিয়ে pull-to-refresh trigger করে।
   - onStatusChange দিয়ে refresh status observe করা যায়।

================================================================================
🇧🇩 4.2 REFRESHINDICATORTRIGGERMODE – ENUM VALUES
================================================================================

1. RefreshIndicatorTriggerMode.onEdge
   - Drag শুরু হওয়ার সময় scrollable edge-এ থাকলে trigger করা যায়।
   - Default value।

2. RefreshIndicatorTriggerMode.anywhere
   - Scrollable-এর যেকোনো position থেকে overscroll drag trigger করা যায়।

================================================================================
🇧🇩 4.3 REFRESHINDICATORSTATE – METHOD
================================================================================

RefreshIndicatorState.show({bool atTop = true}) → Future<void>

📌 কাজ:
   - User pull gesture ছাড়াই programmatically refresh indicator দেখায়।
   - atTop true হলে top থেকে; false হলে bottom থেকে trigger করে।
   - GlobalKey<RefreshIndicatorState> দিয়ে state access করা যায়।

📌 RefreshCallback:

typedef RefreshCallback = Future<void> Function();

   - Refresh operation complete হলে Future complete করতে হবে।

================================================================================
🇧🇩 4.4 REFRESHINDICATORSTATUS – ENUM VALUES
================================================================================

1. RefreshIndicatorStatus.drag
   - Pointer down; user pull gesture শুরু করেছে।

2. RefreshIndicatorStatus.armed
   - যথেষ্ট drag হয়েছে; release করলে onRefresh run করবে।

3. RefreshIndicatorStatus.snap
   - Indicator final displacement position-এ animate করছে।

4. RefreshIndicatorStatus.refresh
   - onRefresh callback চলছে।

5. RefreshIndicatorStatus.done
   - Refresh complete; indicator fade out করছে।

6. RefreshIndicatorStatus.canceled
   - Refresh trigger হওয়ার আগেই gesture cancel; indicator fade out করছে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RefreshProgressIndicator
   - RefreshIndicator-এর circular progress visual তৈরি করে।

2. RefreshIndicatorState
   - Programmatic show() method সরবরাহ করে।

3. RefreshIndicatorTriggerMode
   - Refresh trigger behavior নির্ধারণ করে।

4. AlwaysScrollableScrollPhysics
   - Content ছোট হলেও user scroll gesture allow করে।

5. ScrollNotification
   - Scrollable-এর notification সরবরাহ করে।

6. ScrollNotificationPredicate
   - কোন notification গ্রহণ হবে তা নির্ধারণ করে।

7. CupertinoSliverRefreshControl
   - CustomScrollView-এর sliver-based iOS refresh control।

8. ListView / GridView / CustomScrollView
   - Vertical scrollable child হিসেবে ব্যবহার করা যায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Programmatic refresh

final refreshKey = GlobalKey<RefreshIndicatorState>();

RefreshIndicator(
  key: refreshKey,
  onRefresh: _onRefresh,
  child: ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: const [
      ListTile(title: Text('One')),
    ],
  ),
);

// Later:
refreshKey.currentState?.show();

📌 B. Empty list support

RefreshIndicator(
  onRefresh: _onRefresh,
  child: ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: const [],
  ),
);

📌 C. Trigger from anywhere

RefreshIndicator(
  triggerMode: RefreshIndicatorTriggerMode.anywhere,
  onRefresh: _onRefresh,
  child: ListView.builder(
    itemCount: 50,
    itemBuilder: (context, index) => ListTile(title: Text('Item $index')),
  ),
);

📌 D. Adaptive indicator

RefreshIndicator.adaptive(
  onRefresh: _onRefresh,
  child: ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
    ],
  ),
);

📌 E. No-spinner refresh

RefreshIndicator.noSpinner(
  onRefresh: _onRefresh,
  onStatusChange: (status) {
    debugPrint('Refresh status: $status');
  },
  child: ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
    ],
  ),
);

📌 F. Nested scroll notification

RefreshIndicator(
  notificationPredicate: (notification) => notification.depth == 1,
  onRefresh: _onRefresh,
  child: CustomScrollView(
    slivers: [
      SliverList(
        delegate: SliverChildListDelegate(
          const [
            ListTile(title: Text('One')),
            ListTile(title: Text('Two')),
          ],
        ),
      ),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RefreshIndicator
- RefreshIndicatorState
- RefreshIndicatorStatus
- RefreshIndicatorTriggerMode
- RefreshCallback
- RefreshProgressIndicator
- AlwaysScrollableScrollPhysics
- ScrollNotification
- ScrollNotificationPredicate
- CupertinoSliverRefreshControl
- GlobalKey
- ListView
- CustomScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Pull down to refresh a ListView.
2. Add a new item after the refresh Future completes.
3. Use AlwaysScrollableScrollPhysics with an empty list.
4. Compare onEdge and anywhere trigger modes.
5. Change displacement and edgeOffset.
6. Change color, backgroundColor and strokeWidth.
7. Trigger refresh with GlobalKey and show().
8. Use RefreshIndicator.adaptive().
9. Use RefreshIndicator.noSpinner() and observe status changes.
10. Compare RefreshIndicator with CupertinoSliverRefreshControl.

================================================================================
*/
