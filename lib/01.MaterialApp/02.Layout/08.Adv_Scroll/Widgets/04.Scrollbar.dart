import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ScrollbarPracticeApp());

class ScrollbarPracticeApp extends StatelessWidget {
  const ScrollbarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ScrollbarPracticePage(),
    );
  }
}

class ScrollbarPracticePage extends StatefulWidget {
  const ScrollbarPracticePage({super.key});

  @override
  State<ScrollbarPracticePage> createState() => _ScrollbarPracticePageState();
}

class _ScrollbarPracticePageState extends State<ScrollbarPracticePage> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scrollbar Practice')),
      body: Scrollbar(
        controller: _controller,
        thumbVisibility: true,
        trackVisibility: true,
        interactive: true,
        radius: const Radius.circular(8),
        thickness: 6,
        child: ListView.builder(
          controller: _controller,
          itemCount: 50,
          itemBuilder: (context, index) => ListTile(
            leading: const Icon(Icons.article),
            title: Text('Item ${index + 1}'),
            subtitle: const Text('Scroll to see the scrollbar'),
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

1. ScrollbarPracticePage একটি StatefulWidget।
2. ScrollController ListView ও Scrollbar-এর মধ্যে shared করা হয়েছে।
3. thumbVisibility: true scrollbar thumb সবসময় visible রাখে।
4. trackVisibility: true scrollbar-এর track visible রাখে।
5. interactive: true thumb drag করে scroll করতে দেয়।
6. radius thumb-এর corner round করে।
7. thickness scrollbar-এর cross-axis width নির্ধারণ করে।
8. dispose() method-এ ScrollController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SCROLLBAR
================================================================================

📌 Scrollbar-এর কাজ:
   - Scrollable content-এর current position ও scroll extent visual thumb দিয়ে দেখায়।
   - Interactive scrollbar হলে thumb drag করে scroll position পরিবর্তন করা যায়।
   - ListView, GridView, CustomScrollView ও SingleChildScrollView-এর সঙ্গে ব্যবহার হয়।

📌 Widget type:
   - Scrollbar একটি StatefulWidget।
   - এটি নিজে scrollable নয়; child Scrollable-এর notification/metrics ব্যবহার করে।

📌 Controller:
   1. Scrollbar ও child scrollable-এ একই ScrollController দিতে হবে, যদি explicit
      controller ব্যবহার করো।
   2. Controller না দিলে inherited PrimaryScrollController থেকে controller পাওয়া যেতে পারে।
   3. thumbVisibility true হলে scrollbar-এর scrollable position জানতে controller
      প্রয়োজন; primary controller ব্যবহার না হলে explicit controller দাও।
   4. Nested scrollable-এর জন্য আলাদা controller ব্যবহার করো।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child required।
   2. thumbVisibility null হলে theme/platform default behavior ব্যবহার হয়।
   3. trackVisibility null হলে theme/default behavior ব্যবহার হয়।
   4. interactive null হলে theme/platform default behavior ব্যবহার হয়।
   5. thickness ও radius null হলে ScrollbarThemeData/default style ব্যবহার হয়।
   6. scrollbarOrientation null হলে scroll direction ও TextDirection অনুযায়ী placement হয়।
   7. notificationPredicate default defaultScrollNotificationPredicate।
   8. ScrollbarThemeData দিয়ে app-wide appearance configure করা যায়।
   9. CupertinoScrollbar iOS-style scrollbar দেখায়।

📌 Platform behavior:
   - Mobile-এ scroll করার সময় thumb দেখা যায় এবং পরে fade হতে পারে।
   - Desktop-এ pointer hover/scroll behavior অনুযায়ী scrollbar দেখা যায়।
   - thumbVisibility true করলে thumb স্থায়ীভাবে visible থাকে।

📌 শেখার লক্ষ্য:
   - Scrollbar ও ScrollController synchronize করা।
   - Thumb, track ও orientation configure করা।
   - Interactive drag-to-scroll ব্যবহার করা।
   - ScrollbarThemeData দিয়ে consistent styling করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SCROLLBAR
================================================================================

Scrollbar({
  Key? key,
  required Widget child,
  ScrollController? controller,
  bool? thumbVisibility,
  bool? trackVisibility,
  double? thickness,
  Radius? radius,
  ScrollNotificationPredicate notificationPredicate =
      defaultScrollNotificationPredicate,
  bool? interactive,
  ScrollbarOrientation? scrollbarOrientation,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackBorderColor,
  WidgetStateProperty<Color?>? thumbColor,
  OutlinedBorder? trackShape,
  OutlinedBorder? thumbShape,
  double? crossAxisMargin,
  double? mainAxisMargin,
  double? minThumbLength,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. child → Widget
   - Required।
   - Scrollable child widget।

3. controller → ScrollController?
   - Scroll position/metrics observe ও control করার controller।

4. thumbVisibility → bool?
   - true হলে thumb সবসময় visible থাকে।
   - null হলে theme/platform default behavior।

5. trackVisibility → bool?
   - true হলে scrollbar track visible থাকে।
   - null হলে theme/default behavior।

6. thickness → double?
   - Scrollbar-এর cross-axis thickness।
   - null হলে theme/default thickness।

7. radius → Radius?
   - Thumb-এর corner radius।
   - null হলে theme/default radius।

8. notificationPredicate → ScrollNotificationPredicate
   - কোন ScrollNotification scrollbar গ্রহণ করবে তা নির্ধারণ করে।
   - Default defaultScrollNotificationPredicate।

9. interactive → bool?
   - true হলে thumb drag করে scroll করা যায়।
   - null হলে theme/platform default behavior।

10. scrollbarOrientation → ScrollbarOrientation?
    - Scrollbar কোন edge-এ থাকবে তা নির্ধারণ করে।

11. trackColor → WidgetStateProperty<Color?>?
    - Track-এর state-dependent color।

12. trackBorderColor → WidgetStateProperty<Color?>?
    - Track border-এর state-dependent color।

13. thumbColor → WidgetStateProperty<Color?>?
    - Thumb-এর state-dependent color।

14. trackShape → OutlinedBorder?
    - Track shape customize করে।

15. thumbShape → OutlinedBorder?
    - Thumb shape customize করে।

16. crossAxisMargin → double?
    - Scrollbar-এর cross-axis edge margin।

17. mainAxisMargin → double?
    - Scrollbar-এর main-axis start/end margin।

18. minThumbLength → double?
    - Thumb-এর minimum length।

📌 Important:
   - Scrollbar constructor-এ fadeDuration parameter নেই।
   - Fade behavior Scrollbar-এর internal animation/theme/platform behavior দ্বারা
     পরিচালিত হয়।

================================================================================
🇧🇩 4.1 SCROLLBARORIENTATION – ENUM VALUES
================================================================================

1. ScrollbarOrientation.left
   - Vertical scrollbar বাম পাশে।

2. ScrollbarOrientation.right
   - Vertical scrollbar ডান পাশে।

3. ScrollbarOrientation.top
   - Horizontal scrollbar উপরে।

4. ScrollbarOrientation.bottom
   - Horizontal scrollbar নিচে।

📌 Orientation scroll direction-এর সঙ্গে compatible হতে হবে।

================================================================================
🇧🇩 4.2 SCROLLCONTROLLER – CONSTRUCTOR, PROPERTIES AND METHODS
================================================================================

ScrollController({
  double initialScrollOffset = 0.0,
  bool keepScrollOffset = true,
  String? debugLabel,
  ScrollControllerCallback? onAttach,
  ScrollControllerCallback? onDetach,
})

📌 Constructor Parameters:

1. initialScrollOffset → double
   - Default 0.0।
   - Initial scroll offset।

2. keepScrollOffset → bool
   - Default true।
   - PageStorage-এ scroll offset save/restore করে।

3. debugLabel → String?
   - Debugging-এর জন্য controller label।

4. onAttach → ScrollControllerCallback?
   - ScrollPosition attach হলে callback।

5. onDetach → ScrollControllerCallback?
   - ScrollPosition detach হলে callback।

📌 Properties:

1. offset → double
   - Attached position-এর current scroll offset।
   - একাধিক position থাকলে read করা যায় না।

2. position → ScrollPosition
   - Single attached scroll position।
   - hasClients check করা উচিত।

3. positions → Iterable<ScrollPosition>
   - Attached scroll positions-এর iterable।

4. hasClients → bool
   - অন্তত একটি ScrollPosition attach আছে কি না।

5. initialScrollOffset → double
   - Initial offset value।

6. keepScrollOffset → bool
   - PageStorage-এ offset preserve করবে কি না।

📌 Methods:

1. jumpTo(double value) → void
   - Animation ছাড়া scroll position পরিবর্তন করে।

2. animateTo(
     double offset, {
       required Duration duration,
       required Curve curve,
     }
   ) → Future<void>
   - নির্দিষ্ট offset-এ animate করে।

3. attach(ScrollPosition position) → void
   - ScrollPosition attach করে; সাধারণত Scrollable internally করে।

4. detach(ScrollPosition position) → void
   - ScrollPosition detach করে; সাধারণত Scrollable internally করে।

5. dispose() → void
   - Controller resources release করে।

6. addListener(VoidCallback listener) / removeListener(...)
   - Scroll position পরিবর্তন observe করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ScrollbarTheme
   - Descendant Scrollbar-এর common style configure করে।

2. ScrollbarThemeData
   - Thumb, track, thickness, radius ও interaction style configure করে।

3. ScrollController
   - Scroll position read ও control করে।

4. ScrollPosition
   - Current scroll offset ও metrics ধারণ করে।

5. ScrollMetrics
   - Scroll extent ও viewport dimension সরবরাহ করে।

6. ScrollNotification
   - Scroll update notification সরবরাহ করে।

7. CupertinoScrollbar
   - iOS-style scrollbar।

8. ListView / GridView / CustomScrollView
   - Scrollable child widgets।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Minimal usage

Scrollbar(
  child: ListView.builder(
    itemCount: 30,
    itemBuilder: (context, index) {
      return ListTile(title: Text('Item $index'));
    },
  ),
);

📌 B. Always-visible and interactive

Scrollbar(
  thumbVisibility: true,
  trackVisibility: true,
  interactive: true,
  thickness: 8,
  radius: const Radius.circular(4),
  child: ListView.builder(
    itemCount: 50,
    itemBuilder: (context, index) {
      return ListTile(title: Text('Item $index'));
    },
  ),
);

📌 C. Custom colors

Scrollbar(
  thumbColor: WidgetStateProperty.all(Colors.deepPurple),
  trackColor: WidgetStateProperty.all(Colors.deepPurple.shade50),
  child: ListView(
    children: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
    ],
  ),
);

📌 D. Horizontal scrollbar

Scrollbar(
  scrollbarOrientation: ScrollbarOrientation.bottom,
  child: SizedBox(
    height: 100,
    child: ListView(
      scrollDirection: Axis.horizontal,
      children: const [
        SizedBox(width: 120, child: ColoredBox(color: Colors.teal)),
        SizedBox(width: 120, child: ColoredBox(color: Colors.orange)),
      ],
    ),
  ),
);

📌 E. Programmatic scrolling

if (_controller.hasClients) {
  _controller.animateTo(
    0,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

📌 F. App-wide scrollbar theme

ThemeData(
  scrollbarTheme: ScrollbarThemeData(
    thumbVisibility: const WidgetStatePropertyAll(true),
    thickness: const WidgetStatePropertyAll(6),
    radius: const Radius.circular(8),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Scrollbar
- ScrollbarTheme
- ScrollbarThemeData
- ScrollbarOrientation
- ScrollController
- ScrollPosition
- ScrollMetrics
- ScrollNotification
- ScrollPhysics
- CupertinoScrollbar
- ListView
- GridView
- CustomScrollView
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add Scrollbar to a ListView.
2. Compare thumbVisibility true and false.
3. Enable trackVisibility.
4. Drag the thumb with interactive true.
5. Change thickness and radius.
6. Place a horizontal scrollbar at the bottom.
7. Use a shared ScrollController for Scrollbar and ListView.
8. Animate the controller to the top.
9. Customize thumb and track colors.
10. Configure ScrollbarThemeData for the whole app.

================================================================================
*/
