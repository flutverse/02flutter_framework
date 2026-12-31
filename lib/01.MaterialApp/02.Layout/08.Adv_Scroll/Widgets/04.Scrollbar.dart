import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        scrollbarTheme: const ScrollbarThemeData(
          thumbVisibility: WidgetStatePropertyAll(true),
          trackVisibility: WidgetStatePropertyAll(true),
          thickness: WidgetStatePropertyAll(6),
          radius: Radius.circular(8),
        ),
      ),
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
3. thumbVisibility: true scrollbar thumb visible রাখে।
4. trackVisibility: true scrollbar track visible রাখে।
5. interactive: true thumb drag করে scroll করতে দেয়।
6. radius ও thickness ScrollbarThemeData/Scrollbar properties দিয়ে configure করা হয়েছে।
7. dispose() method-এ ScrollController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SCROLLBAR
================================================================================

📌 Scrollbar-এর কাজ:
   - Scrollable content-এর current position ও scroll extent visual thumb দিয়ে দেখায়।
   - Interactive scrollbar হলে thumb drag করে scroll position পরিবর্তন করা যায়।
   - ListView, GridView, CustomScrollView ও SingleChildScrollView-এর সঙ্গে ব্যবহার হয়।

📌 Widget type:
   - Scrollbar একটি StatelessWidget; এর internal Material scrollbar implementation stateful হতে পারে।
   - এটি নিজে scrollable নয়; child-এর ScrollNotification/ScrollMetrics ব্যবহার করে।
   - Child সাধারণত Scrollable widget হতে হয়।

📌 Controller:
   1. Scrollbar ও child scrollable-এ একই ScrollController দিতে পারো।
   2. Scrollbar child-এর nearest Scrollable-এর ScrollNotification/metrics observe করে।
   3. Thumb drag-এর controller null হলে PrimaryScrollController ব্যবহার করার চেষ্টা করে।
   4. Mobile platform-এ vertical ScrollView controller না পেলে সাধারণত
      PrimaryScrollController inherit করে; desktop-এ explicit controller বা primary: true
      প্রয়োজন হতে পারে।
   5. Nested scrollable-এর জন্য আলাদা controller ব্যবহার করো।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child required।
   2. thumbVisibility null হলে theme value; সেটিও null হলে false।
   3. trackVisibility null হলে theme value; সেটিও null হলে false।
   4. interactive null হলে true; Android-এ default false।
   5. thickness null হলে Android-এ 4, iOS-এ CupertinoScrollbar.defaultThickness এবং
      অন্যান্য platform-এ 8 logical pixels।
   6. radius null হলে Android-এ radius প্রয়োগ হয় না, iOS-এ CupertinoScrollbar.defaultRadius
      এবং অন্যান্য platform-এ Radius.circular(8) ব্যবহার হয়।
   7. notificationPredicate null হলে defaultScrollNotificationPredicate ব্যবহার হয়।
   8. scrollbarOrientation null হলে scroll direction/Directionality অনুযায়ী placement হয়।
   9. App-wide style-এর জন্য ScrollbarThemeData ব্যবহার করো।
   10. thumbShape/trackShape-এর মতো low-level custom shape দরকার হলে RawScrollbar দেখো.

📌 Platform behavior:
   - Mobile-এ scroll করার সময় thumb দেখা যায় এবং পরে fade হতে পারে।
   - Desktop/web-এ pointer hover/scroll behavior অনুযায়ী scrollbar দেখা যায়।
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
  ScrollNotificationPredicate? notificationPredicate,
  bool? interactive,
  ScrollbarOrientation? scrollbarOrientation,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. child → Widget
   - Required।
   - ScrollNotification emit করে এমন Scrollable child।

3. controller → ScrollController?
   - Scroll position/metrics observe ও control করার controller।
   - null হলে thumb drag-এর জন্য PrimaryScrollController খোঁজে।
   - Mobile platform-এ vertical ScrollView সাধারণত PrimaryScrollController-এ
     automatically attach হয়; desktop-এ explicit controller বা primary: true লাগতে পারে।
   - Thumb display-এর metrics nearest descendant Scrollable-এর notification থেকে আসে।

4. thumbVisibility → bool?
   - true হলে thumb সবসময় visible থাকে।
   - এর জন্য Scrollbar-এর controller বা descendant ScrollView-এর PrimaryScrollController
     ব্যবহারযোগ্য হতে হবে।
   - false হলে scroll-এর সময় visible হয়ে পরে fade out করে।
   - null হলে theme value; সেটিও null হলে false।

5. trackVisibility → bool?
   - true হলে scrollbar track visible থাকে।
   - null হলে theme value; সেটিও null হলে false।

6. thickness → double?
   - Scrollbar-এর cross-axis thickness।
   - null হলে Android default 4, iOS CupertinoScrollbar.defaultThickness, অন্য platform-এ 8 logical pixels।

7. radius → Radius?
   - Thumb-এর corner radius।
   - null হলে Android-এ radius প্রয়োগ হয় না, iOS-এ CupertinoScrollbar.defaultRadius,
     অন্যান্য platform-এ Radius.circular(8) ব্যবহার হয়।

8. notificationPredicate → ScrollNotificationPredicate?
   - কোন ScrollNotification scrollbar গ্রহণ করবে তা নির্ধারণ করে।
   - null হলে defaultScrollNotificationPredicate ব্যবহার হয়।

9. interactive → bool?
   - true হলে thumb drag করে scroll করা যায়।
   - null হলে default true; Android-এ default false।

10. scrollbarOrientation → ScrollbarOrientation?
    - Scrollbar কোন edge-এ থাকবে তা নির্ধারণ করে।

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
🇧🇩 4.2 SCROLLBARTHEMEDATA – CONSTRUCTOR
================================================================================

ScrollbarThemeData({
  WidgetStateProperty<bool?>? thumbVisibility,
  WidgetStateProperty<double?>? thickness,
  WidgetStateProperty<bool?>? trackVisibility,
  Radius? radius,
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackBorderColor,
  double? crossAxisMargin,
  double? mainAxisMargin,
  double? minThumbLength,
  bool? interactive,
})

📌 Constructor Parameters:

1. thumbVisibility → WidgetStateProperty<bool?>?
   - State অনুযায়ী thumb visibility নির্ধারণ করে।

2. thickness → WidgetStateProperty<double?>?
   - State অনুযায়ী scrollbar thickness।

3. trackVisibility → WidgetStateProperty<bool?>?
   - State অনুযায়ী track visibility।

4. radius → Radius?
   - Thumb corner radius।

5. thumbColor → WidgetStateProperty<Color?>?
   - State অনুযায়ী thumb color।

6. trackColor → WidgetStateProperty<Color?>?
   - State অনুযায়ী track color।

7. trackBorderColor → WidgetStateProperty<Color?>?
   - State অনুযায়ী track border color।

8. crossAxisMargin → double?
   - Scrollbar-এর cross-axis margin।

9. mainAxisMargin → double?
   - Scrollbar-এর main-axis start/end margin।

10. minThumbLength → double?
    - Thumb-এর minimum length।

11. interactive → bool?
    - Thumb drag interaction enable করবে কি না।

📌 Important:
   - thumbShape ও trackShape ScrollbarThemeData/Scrollbar constructor parameter নয়।
   - Custom painter shape দরকার হলে RawScrollbar-এর API দেখো।

================================================================================
🇧🇩 4.3 SCROLLCONTROLLER – CONSTRUCTOR, PROPERTIES AND METHODS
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
   - Single attached position-এর current scroll offset।

2. position → ScrollPosition
   - Single attached scroll position।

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

7. RawScrollbar
   - Low-level scrollbar customization; thumbShape/trackShape support করে।

8. CupertinoScrollbar
   - iOS-style scrollbar।

9. ListView / GridView / CustomScrollView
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

📌 C. Custom colors using ScrollbarTheme

ScrollbarTheme(
  data: ScrollbarThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.deepPurple),
    trackColor: WidgetStatePropertyAll(Colors.deepPurple.shade50),
  ),
  child: Scrollbar(
    child: ListView(
      children: const [
        ListTile(title: Text('One')),
        ListTile(title: Text('Two')),
      ],
    ),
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
        SizedBox(width: 120, child: ColoredBox(color: Colors.teal)),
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
- RawScrollbar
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
9. Customize thumb and track colors using ScrollbarThemeData.
10. Configure ScrollbarThemeData for the whole app.
11. Compare Scrollbar and RawScrollbar.
12. Compare Material Scrollbar with CupertinoScrollbar.

================================================================================
*/
