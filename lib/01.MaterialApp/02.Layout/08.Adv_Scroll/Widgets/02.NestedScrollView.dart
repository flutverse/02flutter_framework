import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const NestedScrollViewPracticeApp());

class NestedScrollViewPracticeApp extends StatelessWidget {
  const NestedScrollViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NestedScrollViewPracticePage(),
    );
  }
}

class NestedScrollViewPracticePage extends StatelessWidget {
  const NestedScrollViewPracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  pinned: true,
                  floating: true,
                  expandedHeight: 180,
                  forceElevated: innerBoxIsScrolled,
                  flexibleSpace: const FlexibleSpaceBar(
                    title: Text('Nested scrolling'),
                    background: ColoredBox(color: Colors.deepPurple),
                  ),
                  bottom: const TabBar(
                    tabs: [
                      Tab(text: 'One'),
                      Tab(text: 'Two'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: const TabBarView(
            children: [
              NestedTabList(tabKey: 'first'),
              NestedTabList(tabKey: 'second'),
            ],
          ),
        ),
      ),
    );
  }
}

class NestedTabList extends StatelessWidget {
  const NestedTabList({super.key, required this.tabKey});

  final String tabKey;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return CustomScrollView(
          key: PageStorageKey<String>(tabKey),
          slivers: [
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('$tabKey item ${index + 1}'),
                ),
                childCount: 30,
              ),
            ),
          ],
        );
      },
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. DefaultTabController দুটি tab-এর shared TabController সরবরাহ করে।
2. NestedScrollView outer header slivers ও inner body scrollables coordinate করে।
3. headerSliverBuilder-এ SliverAppBar এবং TabBar তৈরি করা হয়েছে।
4. SliverOverlapAbsorber outer header-এর overlap handle-এ record করে।
5. body-তে TabBarView দুটি inner CustomScrollView দেখায়।
6. প্রতিটি inner CustomScrollView-এর শুরুতে SliverOverlapInjector overlap space নেয়।
7. PageStorageKey প্রতিটি tab-এর inner scroll position আলাদা করে preserve করতে সাহায্য করে।
8. floatHeaderSlivers: true inner scroll থেকে ফিরে আসার সময় outer floating header-কে
   আগে respond করতে দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – NESTEDSCROLLVIEW
================================================================================

📌 NestedScrollView-এর কাজ:
   - Outer header slivers এবং inner body scrollables-এর scroll position coordinate করে।
   - TabBarView-এর প্রতিটি tab-এ আলাদা ListView/CustomScrollView থাকলেও outer
     SliverAppBar ও inner list এক coherent scroll experience দেয়।
   - Collapsing SliverAppBar + TabBarView + inner lists হলো সবচেয়ে common use case।

📌 Widget type:
   - NestedScrollView একটি StatefulWidget।
   - এটি outer এবং inner ScrollController coordinate করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. headerSliverBuilder required।
   2. body required; সাধারণত TabBarView বা অন্য scrollable content।
   3. controller outer scroll position control করে।
   4. scrollDirection ও reverse outer scroll view-এর জন্য প্রযোজ্য।
   5. physics outer scroll view-এ প্রযোজ্য; inner scrollable-এর physics আলাদাভাবে
      configure করতে হতে পারে।
   6. floatHeaderSlivers default false।
   7. clipBehavior default Clip.hardEdge।
   8. hitTestBehavior default HitTestBehavior.opaque।
   9. scrollBehavior null হলে inherited ScrollBehavior ব্যবহার হয়।
   10. body-এর inner scrollable-এ explicit controller না দিয়ে inherited
       PrimaryScrollController ব্যবহার করা উচিত, যদি coordinated scrolling প্রয়োজন হয়।

📌 Sliver overlap:
   - Pinned/floating SliverAppBar body-এর inner scroll view-এর উপর overlap করতে পারে।
   - SliverOverlapAbsorber ও SliverOverlapInjector এই overlap space synchronize করে।
   - Absorber headerSliverBuilder-এর মধ্যে থাকে।
   - Injector inner body-এর sliver list-এর শুরুতে থাকে।

📌 Floating behavior:
   - Outer SliverAppBar floating হলে inner scroll থেকে ফিরে আসার সময় header আগে
     respond করাতে floatHeaderSlivers: true ব্যবহার করো।
   - NestedScrollView একই সঙ্গে outer floating ও snapping support করে না।
   - Outer scrollable-এর stretch behavior support করে না।

📌 শেখার লক্ষ্য:
   - Outer ও inner scroll coordination বোঝা।
   - SliverOverlapAbsorber/Injector ব্যবহার করা।
   - TabBarView-এর সঙ্গে nested lists তৈরি করা।
   - floatHeaderSlivers-এর কাজ বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – NESTEDSCROLLVIEW
================================================================================

NestedScrollView({
  Key? key,
  ScrollController? controller,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollPhysics? physics,
  required NestedScrollViewHeaderSliversBuilder headerSliverBuilder,
  required Widget body,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool floatHeaderSlivers = false,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
  String? restorationId,
  ScrollBehavior? scrollBehavior,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. controller → ScrollController?
   - Default null।
   - Outer scroll view-এর scroll position control করে।

3. scrollDirection → Axis
   - Default Axis.vertical।
   - Outer header scroll axis নির্ধারণ করে।

4. reverse → bool
   - Default false।
   - Outer scroll direction reverse করে।

5. physics → ScrollPhysics?
   - Default null।
   - Outer scroll view-এর scroll behavior নির্ধারণ করে।
   - Inner scrollable-এর physics আলাদাভাবে configure করতে হতে পারে।

6. headerSliverBuilder → NestedScrollViewHeaderSliversBuilder
   - Required।
   - Inner body-এর আগে থাকা header slivers তৈরি করে।

7. body → Widget
   - Required।
   - Inner scrollable content; সাধারণত TabBarView।

8. dragStartBehavior → DragStartBehavior
   - Default DragStartBehavior.start।

9. floatHeaderSlivers → bool
   - Default false।
   - Inner scroll থেকে ফিরে আসার সময় outer floating header-কে আগে scroll করায়।

10. clipBehavior → Clip
    - Default Clip.hardEdge।

11. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

12. restorationId → String?
    - Scroll position restoration identifier।

13. scrollBehavior → ScrollBehavior?
    - Default null।
    - Outer ও inner scroll behavior configure করতে inherited ScrollBehavior-ও
      বিবেচনা করতে হয়।

================================================================================
🇧🇩 4.1 NESTEDSCROLLVIEWHEADERSLIVERSBUILDER – CALLBACK
================================================================================

typedef NestedScrollViewHeaderSliversBuilder =
    List<Widget> Function(
      BuildContext context,
      bool innerBoxIsScrolled,
    );

📌 Parameters:

1. context
   - Header slivers build করার BuildContext।

2. innerBoxIsScrolled
   - Inner body scroll position zero থেকে সরে গেছে কি না জানায়।
   - SliverAppBar.forceElevated configure করতে ব্যবহার করা যায়।

📌 Return:
   - Sliver widgets-এর List<Widget>।

================================================================================
🇧🇩 4.2 SLIVEROVERLAPABSORBER AND INJECTOR
================================================================================

📌 A. SliverOverlapAbsorber

SliverOverlapAbsorber({
  Key? key,
  required SliverOverlapAbsorberHandle handle,
  required Widget sliver,
})

1. handle
   - Outer NestedScrollView-এর overlap handle।

2. sliver
   - যে sliver-এর overlap absorb হবে; সাধারণত SliverAppBar।

📌 B. SliverOverlapInjector

SliverOverlapInjector({
  Key? key,
  required SliverOverlapAbsorberHandle handle,
})

1. handle
   - Matching SliverOverlapAbsorber-এর handle।

📌 C. Obtain the handle

NestedScrollView.sliverOverlapAbsorberHandleFor(context)
   - Nearest NestedScrollView-এর SliverOverlapAbsorberHandle ফেরত দেয়।

📌 Absorber এবং Injector একই handle ব্যবহার করবে।

================================================================================
🇧🇩 4.3 NESTEDSCROLLVIEWSTATE – CONTROLLERS
================================================================================

1. outerController → ScrollController
   - headerSliverBuilder-এর outer scroll view-এর controller।

2. innerController → ScrollController
   - body-এর inner scrollable-গুলোর coordinated controller।

📌 NestedScrollViewState পাওয়া যায় GlobalKey<NestedScrollViewState> দিয়ে।
   - Outer/inner controller সরাসরি প্রয়োজন না হলে সাধারণত ব্যবহার করার দরকার নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - Single scrollable viewport-এ sliver combine করে।

2. SliverAppBar
   - Expandable, pinned, floating header তৈরি করে।

3. SliverOverlapAbsorber
   - Header sliver-এর overlap handle-এ record করে।

4. SliverOverlapInjector
   - Inner scrollable-এ absorbed overlap space inject করে।

5. TabBarView
   - Tab অনুযায়ী inner scrollable page দেখায়।

6. PageStorageKey
   - Tab/page-এর scroll position আলাদা করে preserve করতে সাহায্য করে।

7. PrimaryScrollController
   - Inner scrollable-এ inherited controller সরবরাহ করে।

8. ScrollController
   - Outer/inner scroll position control করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic nested scrolling

NestedScrollView(
  headerSliverBuilder: (context, innerBoxIsScrolled) => [
    SliverAppBar(
      pinned: true,
      forceElevated: innerBoxIsScrolled,
      title: const Text('Header'),
    ),
  ],
  body: ListView.builder(
    itemCount: 50,
    itemBuilder: (context, index) {
      return ListTile(title: Text('Item $index'));
    },
  ),
);

📌 B. Floating header

NestedScrollView(
  floatHeaderSlivers: true,
  headerSliverBuilder: (context, innerBoxIsScrolled) => [
    const SliverAppBar(
      floating: true,
      title: Text('Floating header'),
    ),
  ],
  body: ListView(
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
    ],
  ),
);

📌 C. Overlap absorber/injector
   - Outer header-এ SliverOverlapAbsorber ব্যবহার করো।
   - Inner CustomScrollView-এর প্রথম sliver হিসেবে SliverOverlapInjector রাখো।
   - দুটিতে NestedScrollView.sliverOverlapAbsorberHandleFor(context) ব্যবহার করো।

📌 D. Tab-specific scroll position

TabBarView(
  children: const [
    NestedTabList(tabKey: 'first'),
    NestedTabList(tabKey: 'second'),
  ],
);

📌 E. Keep inner list under the coordinated controller
   - Inner ListView/CustomScrollView-এ explicit ScrollController দিও না, যদি
     NestedScrollView-এর coordination ব্যবহার করতে চাও।
   - প্রয়োজনে PrimaryScrollController-এর inherited controller ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- NestedScrollView
- NestedScrollViewState
- NestedScrollViewHeaderSliversBuilder
- SliverAppBar
- SliverOverlapAbsorber
- SliverOverlapInjector
- SliverOverlapAbsorberHandle
- TabBar
- TabBarView
- TabController
- CustomScrollView
- PrimaryScrollController
- ScrollController
- PageStorageKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create NestedScrollView with a pinned SliverAppBar.
2. Add TabBar in the header and TabBarView in the body.
3. Put a ListView.builder in each tab.
4. Use PageStorageKey to preserve each tab's scroll position.
5. Add SliverOverlapAbsorber and SliverOverlapInjector.
6. Enable floatHeaderSlivers and test a floating SliverAppBar.
7. Observe innerBoxIsScrolled and forceElevated.
8. Compare inner and outer scroll behavior.
9. Read outerController and innerController through NestedScrollViewState.
10. Build a profile screen with a collapsing header and tab-specific lists.

================================================================================
*/
