import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PageViewPracticeApp());

class PageViewPracticeApp extends StatelessWidget {
  const PageViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: PageViewPracticePage(),
    );
  }
}

class PageViewPracticePage extends StatefulWidget {
  const PageViewPracticePage({super.key});

  @override
  State<PageViewPracticePage> createState() => _PageViewPracticePageState();
}

class _PageViewPracticePageState extends State<PageViewPracticePage> {
  final PageController _controller = PageController(initialPage: 0);
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    if (!_controller.hasClients) return;

    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PageView Practice')),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (page) => setState(() => _currentPage = page),
              children: const [
                ColoredBox(
                  color: Colors.teal,
                  child: Center(
                    child: Text(
                      'Page 1',
                      style: TextStyle(color: Colors.white, fontSize: 28),
                    ),
                  ),
                ),
                ColoredBox(
                  color: Colors.teal,
                  child: Center(
                    child: Text(
                      'Page 2',
                      style: TextStyle(color: Colors.white, fontSize: 28),
                    ),
                  ),
                ),
                ColoredBox(
                  color: Colors.teal,
                  child: Center(
                    child: Text(
                      'Page 3',
                      style: TextStyle(color: Colors.white, fontSize: 28),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text('Current page: ${_currentPage + 1} / 3'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _currentPage > 0
                          ? () => _goToPage(_currentPage - 1)
                          : null,
                      child: const Text('Previous'),
                    ),
                    ElevatedButton(
                      onPressed: _currentPage < 2
                          ? () => _goToPage(_currentPage + 1)
                          : null,
                      child: const Text('Next'),
                    ),
                  ],
                ),
              ],
            ),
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

1. PageViewPracticePage একটি StatefulWidget; current page index state-এ রাখে।
2. PageController initialPage: 0 দিয়ে প্রথম page দেখায়।
3. PageView-এর children list-এ তিনটি full-page ColoredBox রয়েছে।
4. প্রতিটি page viewport-এর সমান size পায়।
5. onPageChanged current page index update করে।
6. Previous/Next button PageController.animateToPage() ব্যবহার করে page change করে।
7. dispose() method-এ PageController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PAGEVIEW
================================================================================

📌 PageView-এর কাজ:
   - Page-by-page scrollable layout তৈরি করে।
   - প্রতিটি child viewport-এর সমান size পায়।
   - Swipe gesture বা PageController দিয়ে page পরিবর্তন করা যায়।
   - Onboarding, image carousel, tutorial ও tab-like page navigation-এ ব্যবহার হয়।

📌 Widget type:
   - PageView একটি StatefulWidget।
   - এটি PageController ব্যবহার করে page-based scroll position পরিচালনা করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.horizontal।
   2. reverse default false।
   3. controller type PageController?।
   4. pageSnapping default true।
   5. onPageChanged current centered page-এর index জানায়।
   6. allowImplicitScrolling default false।
   7. clipBehavior default Clip.hardEdge।
   8. hitTestBehavior default HitTestBehavior.opaque।
   9. scrollBehavior null হলে ambient ScrollConfiguration ব্যবহার হয়।
   10. padEnds default true; viewportFraction 1.0-এর কম হলে first/last page center
       করার জন্য end padding যোগ করতে পারে।
   11. children constructor explicit list ব্যবহার করে; large/dynamic pages-এর জন্য
       PageView.builder ব্যবহার করো।
   12. PageController অবশ্যই dispose করতে হবে, যদি নিজে create করো।

📌 শেখার লক্ষ্য:
   - PageView ও PageController-এর সম্পর্ক বোঝা।
   - Swipe এবং programmatic page navigation করা।
   - pageSnapping ও viewportFraction বোঝা।
   - Controller lifecycle ও state update পরিচালনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PAGEVIEW
================================================================================

PageView({
  Key? key,
  Axis scrollDirection = Axis.horizontal,
  bool reverse = false,
  PageController? controller,
  ScrollPhysics? physics,
  bool pageSnapping = true,
  ValueChanged<int>? onPageChanged,
  List<Widget> children = const <Widget>[],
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
   - Horizontal বা vertical page scrolling নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Page scroll direction reverse করে।

3. controller → PageController?
   - Default null।
   - Current page read, jump ও animate করতে ব্যবহৃত হয়।

4. physics → ScrollPhysics?
   - Default null।
   - User scroll behavior নির্ধারণ করে।

5. pageSnapping → bool
   - Default true।
   - true হলে scroll শেষে nearest page-এ snap করে।
   - false হলে free scrolling behavior পাওয়া যায়।

6. onPageChanged → ValueChanged<int>?
   - Default null।
   - Center page পরিবর্তিত হলে callback call হয়।

7. children → List<Widget>
   - Default const empty list।
   - Explicit page widgets-এর list।

8. dragStartBehavior → DragStartBehavior
   - Default DragStartBehavior.start।
   - Drag gesture কখন শুরু হবে তা নির্ধারণ করে।

9. allowImplicitScrolling → bool
   - Default false।
   - Accessibility implicit scroll action-এ next/previous page-এ যেতে দেয়।

10. scrollCacheExtent → ScrollCacheExtent?
    - Default internally allowImplicitScrolling অনুযায়ী নির্ধারিত হয়।
    - Viewport-এর আগে/পরে page cache area নিয়ন্ত্রণ করে।
    - allowImplicitScrolling true হলে positive cache extent প্রয়োজন; false হলে zero।

11. restorationId → String?
    - Scroll position restoration identifier।

12. clipBehavior → Clip
    - Default Clip.hardEdge।

13. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।
    - Scrollable gesture detector-এর hit-test behavior।

14. scrollBehavior → ScrollBehavior?
    - Default null।
    - এই PageView-এর জন্য ScrollBehavior override করে।

15. padEnds → bool
    - Default true।
    - viewportFraction 1.0-এর কম হলে first ও last page-এর পাশে padding যোগ করে,
      যাতে start/end অবস্থায় page center-এ থাকে।

================================================================================
🇧🇩 4.1 PAGECONTROLLER – CONSTRUCTOR, PROPERTIES AND METHODS
================================================================================

PageController({
  int initialPage = 0,
  bool keepPage = true,
  double viewportFraction = 1.0,
  ScrollControllerCallback? onAttach,
  ScrollControllerCallback? onDetach,
})

📌 Constructor Parameters:

1. initialPage → int
   - Default 0।
   - প্রথমে কোন page দেখাবে তা নির্ধারণ করে।

2. keepPage → bool
   - Default true।
   - PageStorage-এ current page save/restore করে।

3. viewportFraction → double
   - Default 1.0।
   - প্রতিটি page viewport-এর কত fraction নেবে তা নির্ধারণ করে।
   - Positive value হতে হবে।

4. onAttach → ScrollControllerCallback?
   - ScrollPosition attach হলে callback।

5. onDetach → ScrollControllerCallback?
   - ScrollPosition detach হলে callback।

📌 Properties:

1. page → double?
   - Current page position।
   - PageView attach না থাকলে বা একাধিক PageView attach থাকলে read করা যাবে না।
   - আগে hasClients check করো।

2. initialPage → int
   - Initial page index।

3. keepPage → bool
   - PageStorage-এ page save/restore করবে কি না।

4. viewportFraction → double
   - Page size / viewport size ratio।

5. hasClients → bool
   - কোনো ScrollPosition attach আছে কি না।

📌 Methods:

1. nextPage({required Duration duration, required Curve curve}) → Future<void>
   - পরের page-এ animate করে।

2. previousPage({required Duration duration, required Curve curve}) → Future<void>
   - আগের page-এ animate করে।

3. animateToPage(
     int page, {
       required Duration duration,
       required Curve curve,
     }
   ) → Future<void>
   - নির্দিষ্ট page-এ animate করে।

4. jumpToPage(int page) → void
   - Animation ছাড়া নির্দিষ্ট page-এ যায়।

5. dispose() → void
   - Controller resource release করে।

📌 Inherited ScrollController methods:
   - addListener()
   - removeListener()
   - jumpTo()
   - animateTo()
   - dispose()

================================================================================
🇧🇩 4.2 PAGEVIEW SCROLL CONFIGURATION
================================================================================

1. PageScrollPhysics
   - Page snapping behavior প্রদান করে।

2. BouncingScrollPhysics
   - Boundary-তে bounce effect দেয়।

3. ClampingScrollPhysics
   - Boundary-তে content clamp করে।

4. NeverScrollableScrollPhysics
   - User swipe scrolling বন্ধ করে; controller দিয়ে page change করা যায়।

5. ScrollCacheExtent
   - PageView-এর আগে/পরে কতটা page cache হবে তা নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PageView.builder
   - Page widgets on demand তৈরি করে।

2. PageView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

3. PageController
   - Page position control করে।

4. PageStorageKey
   - PageView scroll position disambiguate/preserve করতে সাহায্য করে।

5. TabBarView
   - TabController-এর সঙ্গে page-based content switching করে।

6. AnimatedContainer / Row
   - PageView-এর current index অনুযায়ী custom page indicator তৈরি করতে ব্যবহার করা যায়।
   - Flutter-এর built-in PageIndicator widget নেই।

7. ScrollNotification
   - PageView scroll event observe করতে ব্যবহৃত হয়।

8. NotificationListener
   - Scroll notification listen করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Vertical PageView

PageView(
  scrollDirection: Axis.vertical,
  children: const [
    Center(child: Text('Page 1')),
    Center(child: Text('Page 2')),
    Center(child: Text('Page 3')),
  ],
);

📌 B. Disable page snapping

PageView(
  pageSnapping: false,
  children: const [
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
  ],
);

📌 C. Partial page view

PageView(
  controller: PageController(viewportFraction: 0.85),
  padEnds: true,
  children: const [
    Card(child: Center(child: Text('Page 1'))),
    Card(child: Center(child: Text('Page 2'))),
    Card(child: Center(child: Text('Page 3'))),
  ],
);

📌 D. Programmatic page change

if (controller.hasClients) {
  controller.animateToPage(
    2,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

📌 E. Jump to page

if (controller.hasClients) {
  controller.jumpToPage(0);
}

📌 F. Read current page safely

if (controller.hasClients) {
  final currentPage = controller.page;
  debugPrint('$currentPage');
}

📌 G. PageView with NeverScrollableScrollPhysics

PageView(
  physics: const NeverScrollableScrollPhysics(),
  controller: controller,
  children: const [
    PageOne(),
    PageTwo(),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PageView
- PageController
- PageScrollPhysics
- PageStorageKey
- ScrollPhysics
- ScrollCacheExtent
- ScrollBehavior
- ScrollNotification
- NotificationListener
- TabBarView
- TabController
- PageStorage

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a PageView with three horizontal pages.
2. Change scrollDirection to Axis.vertical.
3. Add onPageChanged and display current page index.
4. Use PageController.animateToPage().
5. Use nextPage() and previousPage().
6. Use jumpToPage() to move without animation.
7. Change viewportFraction to 0.8 and observe partial pages.
8. Compare pageSnapping true and false.
9. Disable user swiping with NeverScrollableScrollPhysics.
10. Dispose PageController correctly.
11. Test keepPage true and false.
12. Build a simple onboarding flow using PageView.

================================================================================
*/
