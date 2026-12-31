import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PageViewBuilderPracticeApp());

class PageViewBuilderPracticeApp extends StatelessWidget {
  const PageViewBuilderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: PageViewBuilderPage(),
    );
  }
}

class PageViewBuilderPage extends StatefulWidget {
  const PageViewBuilderPage({super.key});

  @override
  State<PageViewBuilderPage> createState() => _PageViewBuilderPageState();
}

class _PageViewBuilderPageState extends State<PageViewBuilderPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PageView.builder Practice')),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: 20,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                final colors = [
                  Colors.teal,
                  Colors.teal,
                  Colors.teal,
                  Colors.teal,
                ];

                return ColoredBox(
                  color: colors[index % colors.length],
                  child: Center(
                    child: Text(
                      'Page ${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('Page ${_currentPage + 1} of 20'),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. PageViewBuilderPage একটি StatefulWidget; current page index state-এ রাখে।
2. PageController PageView-এর page position control করে।
3. itemCount: 20 মোট page সংখ্যা নির্ধারণ করে।
4. itemBuilder index অনুযায়ী page widget তৈরি করে।
5. Builder প্রয়োজন অনুযায়ী visible/cache area-র page তৈরি করে।
6. onPageChanged current centered page-এর index update করে।
7. dispose() method-এ PageController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PAGEVIEW.BUILDER
================================================================================

📌 PageView.builder-এর কাজ:
   - Page-based scrollable layout তৈরি করে, কিন্তু page widgets on demand তৈরি করে।
   - Large বা dynamic page collection-এর জন্য উপযোগী।
   - itemBuilder কেবল প্রয়োজনীয় page index-এর জন্য call হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. itemBuilder required।
   2. itemCount optional; জানা থাকলে নির্দিষ্ট করা উচিত।
   3. itemBuilder NullableIndexedWidgetBuilder; null ফেরত দিতে পারে।
   4. itemCount দিলে maximum scroll extent estimate করা সহজ হয়।
   5. findChildIndexCallback page reorder হলে existing child state map করতে সাহায্য করে।
   6. pageSnapping default true।
   7. allowImplicitScrolling default false।
   8. scrollCacheExtent default allowImplicitScrolling অনুযায়ী নির্ধারিত হয়।
   9. padEnds default true।
   10. cacheExtent parameter নেই; scrollCacheExtent ব্যবহার হয়।

📌 Performance:
   - অনেক page থাকলে PageView(children: ...) না দিয়ে PageView.builder ব্যবহার করো।
   - itemCount জানা থাকলে নির্দিষ্ট করো।
   - Page reorder হতে পারে এবং state ধরে রাখতে হলে stable Key ও
     findChildIndexCallback ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Lazy page creation বোঝা।
   - itemBuilder ও itemCount ব্যবহার করা।
   - PageController দিয়ে page control করা।
   - Reordering-এর সময় child state preserve করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PAGEVIEW.BUILDER
================================================================================

PageView.builder({
  Key? key,
  Axis scrollDirection = Axis.horizontal,
  bool reverse = false,
  PageController? controller,
  ScrollPhysics? physics,
  bool pageSnapping = true,
  ValueChanged<int>? onPageChanged,
  required NullableIndexedWidgetBuilder itemBuilder,
  ChildIndexGetter? findChildIndexCallback,
  int? itemCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool allowImplicitScrolling = false,
  ScrollCacheExtent? scrollCacheExtent,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
  ScrollBehavior? scrollBehavior,
  bool padEnds = true,
})

📌 Constructor Parameters:

1. scrollDirection → Axis
   - Default Axis.horizontal।

2. reverse → bool
   - Default false।

3. controller → PageController?
   - Page position read, jump ও animate করে।

4. physics → ScrollPhysics?
   - Default null।
   - User scroll behavior নির্ধারণ করে।

5. pageSnapping → bool
   - Default true।
   - Page-এর nearest boundary-তে snap করে।

6. onPageChanged → ValueChanged<int>?
   - Current centered page পরিবর্তিত হলে callback call হয়।

7. itemBuilder → NullableIndexedWidgetBuilder
   - Required।
   - BuildContext ও index নিয়ে page Widget? তৈরি করে।

8. findChildIndexCallback → ChildIndexGetter?
   - Default null।
   - Key থেকে reordered page-এর নতুন index খুঁজে দেয়।

9. itemCount → int?
   - Default null।
   - মোট page count নির্ধারণ করে।

10. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

11. allowImplicitScrolling → bool
    - Default false।
    - Accessibility implicit scrolling-এ next/previous page-এ যেতে দেয়।

12. scrollCacheExtent → ScrollCacheExtent?
    - Default internally allowImplicitScrolling অনুযায়ী নির্ধারিত হয়।
    - allowImplicitScrolling true হলে positive cache extent প্রয়োজন; false হলে zero।

13. restorationId → String?
    - Scroll position restoration identifier।

14. clipBehavior → Clip
    - Default Clip.hardEdge।

15. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

16. scrollBehavior → ScrollBehavior?
    - Default null।
    - এই PageView-এর scroll behavior override করে।

17. padEnds → bool
    - Default true।
    - viewportFraction 1.0-এর কম হলে first/last page center করতে end padding যোগ করে।

================================================================================
🇧🇩 4.1 ITEMBUILDER – CALLBACK
================================================================================

NullableIndexedWidgetBuilder:

Widget? Function(BuildContext context, int index)

📌 Parameters:
   1. context
      - Current page-এর BuildContext।

   2. index
      - Current page-এর zero-based index।

📌 Return:
   - Page widget অথবা null।
   - null ফেরত দিলে builder পরবর্তী page তৈরি করা বন্ধ করতে পারে।
   - itemCount নির্দিষ্ট করলে page range estimate করা সহজ হয়।

================================================================================
🇧🇩 4.2 FINDCHILDINDEXCALLBACK – STATE MAPPING
================================================================================

ChildIndexGetter:

int? Function(Key key)

📌 কাজ:
   - Key থেকে reordered page-এর নতুন index ফেরত দেয়।
   - Page order পরিবর্তিত হলে existing child state সঠিক page-এর সঙ্গে map করতে সাহায্য করে।
   - Stable Key ব্যবহার করা গুরুত্বপূর্ণ।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PageView
   - Explicit children list দিয়ে page-based scrollable layout তৈরি করে।

2. PageView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

3. PageController
   - Current page position control করে।

4. SliverChildBuilderDelegate
   - Page widget on demand তৈরি করে।

5. PageStorageKey
   - PageView scroll position disambiguate/preserve করতে সাহায্য করে।

6. TabBarView
   - TabController-এর সঙ্গে page-based content switching করে।

7. ScrollNotification
   - Page scroll event observe করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Large page collection

PageView.builder(
  itemCount: 100,
  itemBuilder: (context, index) {
    return Center(child: Text('Page $index'));
  },
);

📌 B. Vertical PageView

PageView.builder(
  scrollDirection: Axis.vertical,
  itemCount: 10,
  itemBuilder: (context, index) {
    return Center(child: Text('Page $index'));
  },
);

📌 C. Partial page view

PageView.builder(
  controller: PageController(viewportFraction: 0.85),
  itemCount: 10,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Page $index')));
  },
);

📌 D. Disable page snapping

PageView.builder(
  pageSnapping: false,
  itemCount: 10,
  itemBuilder: (context, index) {
    return Center(child: Text('Page $index'));
  },
);

📌 E. Preserve state after reorder

PageView.builder(
  itemCount: pages.length,
  findChildIndexCallback: (key) {
    final valueKey = key as ValueKey<String>;
    final index = pages.indexWhere((page) => page.id == valueKey.value);
    return index == -1 ? null : index;
  },
  itemBuilder: (context, index) {
    final page = pages[index];
    return PageContent(
      key: ValueKey(page.id),
      page: page,
    );
  },
);

📌 F. Programmatic page navigation

if (controller.hasClients) {
  controller.animateToPage(
    3,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PageView.builder
- PageView
- PageView.custom
- PageController
- NullableIndexedWidgetBuilder
- ChildIndexGetter
- SliverChildBuilderDelegate
- ScrollCacheExtent
- PageStorageKey
- TabBarView
- TabController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a 20-page PageView.builder.
2. Display the current page index with onPageChanged.
3. Change scrollDirection to Axis.vertical.
4. Use PageController.animateToPage().
5. Use viewportFraction 0.8 and padEnds true.
6. Compare pageSnapping true and false.
7. Create pages from a dynamic data list.
8. Add stable keys to page widgets.
9. Reorder pages and use findChildIndexCallback.
10. Dispose PageController correctly.

================================================================================
*/
