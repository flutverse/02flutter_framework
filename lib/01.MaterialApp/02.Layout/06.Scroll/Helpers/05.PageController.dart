import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PageControllerPracticeApp());

class PageControllerPracticeApp extends StatelessWidget {
  const PageControllerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: PageControllerPage(),
    );
  }
}

class PageControllerPage extends StatefulWidget {
  const PageControllerPage({super.key});

  @override
  State<PageControllerPage> createState() => _PageControllerPageState();
}

class _PageControllerPageState extends State<PageControllerPage> {
  final PageController _controller = PageController(
    initialPage: 0,
    keepPage: true,
    viewportFraction: 0.9,
  );

  int _currentPage = 0;

  static const int _pageCount = 3;

  void _goToPage(int page) {
    if (!_controller.hasClients) return;

    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PageController Practice')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Current page: ${_currentPage + 1} / $_pageCount',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              children: const [
                _PageCard(
                  title: 'Page 1',
                  color: Colors.teal,
                ),
                _PageCard(
                  title: 'Page 2',
                  color: Colors.teal,
                ),
                _PageCard(
                  title: 'Page 3',
                  color: Colors.teal,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _currentPage > 0
                      ? () => _controller.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          )
                      : null,
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: () => _goToPage(1),
                  child: const Text('Go to 2'),
                ),
                ElevatedButton(
                  onPressed: _currentPage < _pageCount - 1
                      ? () => _controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          )
                      : null,
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PageCard extends StatelessWidget {
  const _PageCard({
    required this.title,
    required this.color,
  });

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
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

1. PageControllerPracticeApp অ্যাপের root widget।
2. PageControllerPage একটি StatefulWidget; কারণ current page index UI-তে দেখানো হয়।
3. _controller PageController-এর একটি instance; এটি PageView নিয়ন্ত্রণ করে।
4. initialPage: 0 প্রথম page নির্ধারণ করে।
5. keepPage: true PageStorage-এ current page save ও restore করতে দেয়।
6. viewportFraction: 0.9 প্রতিটি page-কে viewport-এর 90% জায়গা দেয়।
7. PageView.controller-এ _controller দেওয়া হয়েছে।
8. onPageChanged callback page পরিবর্তিত হলে _currentPage update করে।
9. animateToPage(), nextPage() ও previousPage() button থেকে navigation করে।
10. dispose() lifecycle শেষে controller-এর resources release করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – PAGECONTROLLER
================================================================================

📌 PageController-এর কাজ:
   - PageView-এর current page ও page navigation নিয়ন্ত্রণ করে।
   - Pixel offset-এর বদলে page index দিয়ে navigation করা যায়।
   - PageView-এর page position read এবং programmatically change করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. PageController হলো ScrollController-এর subclass।
   2. এটি ChangeNotifier behavior inherit করে; listener যোগ করা যায়।
   3. initialPage default 0।
   4. keepPage default true; current page PageStorage-এ save করে।
   5. viewportFraction default 1.0; প্রতিটি page viewport-এর সমান হয়।
   6. viewportFraction অবশ্যই 0-এর বেশি হতে হবে।
   7. page property double?; animation চলাকালে fractional value হতে পারে।
   8. page পড়ার আগে controller-এর সঙ্গে ঠিক একটি PageView attach থাকা প্রয়োজন।
   9. Controller ব্যবহার শেষ হলে dispose() করতে হবে।
   10. একই PageController একাধিক PageView-তে attach করা যাবে না।

📌 keepPage বনাম initialPage:
   - প্রথমবার PageView তৈরি হলে initialPage ব্যবহৃত হয়।
   - keepPage true হলে পরবর্তী rebuild/recreation-এ PageStorage-এ saved page restore হয়।
   - Saved page পাওয়া গেলে initialPage আর ব্যবহৃত হয় না।
   - keepPage false হলে saved page restore হয় না; initialPage ব্যবহার হয়।

📌 শেখার লক্ষ্য:
   - PageController তৈরি ও dispose করা।
   - PageView-এর page index read করা।
   - animateToPage(), jumpToPage(), nextPage() ও previousPage() ব্যবহার করা।
   - viewportFraction দিয়ে partial-page/carousel layout তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PAGECONTROLLER
================================================================================

PageController({
  int initialPage = 0,
  bool keepPage = true,
  double viewportFraction = 1.0,
  ScrollControllerCallback? onAttach,
  ScrollControllerCallback? onDetach,
})

📌 Constructor Parameters:

1. initialPage
   - Type: int
   - Default: 0
   - PageView প্রথমবার তৈরি হলে কোন page দেখাবে তা নির্ধারণ করে।

2. keepPage
   - Type: bool
   - Default: true
   - Current page PageStorage-এ save ও restore করবে কি না নির্ধারণ করে।

3. viewportFraction
   - Type: double
   - Default: 1.0
   - প্রতিটি page viewport-এর কত fraction নেবে তা নির্ধারণ করে।
   - Value অবশ্যই 0-এর বেশি হতে হবে; 1-এর বেশি value-ও অনুমোদিত।

4. onAttach
   - Type: ScrollControllerCallback?
   - Default: null
   - ScrollPosition controller-এ attach হলে callback চালায়।
   - ScrollController থেকে inherited constructor parameter।

5. onDetach
   - Type: ScrollControllerCallback?
   - Default: null
   - ScrollPosition controller থেকে detach হলে callback চালায়।
   - ScrollController থেকে inherited constructor parameter।

📌 PageController Properties:

1. initialPage → int
   - Configured starting page index।

2. keepPage → bool
   - PageStorage-এ page save/restore করার setting।

3. viewportFraction → double
   - প্রতিটি page-এর viewport fraction।

4. page → double?
   - Current page position; animation চলাকালে fractional হতে পারে।
   - PageView attach না থাকলে বা একাধিক PageView attach থাকলে assertion হতে পারে।

================================================================================
🇧🇩 4.1 PAGE NAVIGATION METHODS
================================================================================

1. animateToPage(
     int page, {
       required Duration duration,
       required Curve curve,
     }
   ) → Future<void>
   - নির্দিষ্ট page-এ animation সহ যায়।

2. jumpToPage(int page) → void
   - Animation ছাড়া সরাসরি নির্দিষ্ট page-এ যায়।

3. nextPage({
     required Duration duration,
     required Curve curve,
   }) → Future<void>
   - পরবর্তী page-এ animation সহ যায়।

4. previousPage({
     required Duration duration,
     required Curve curve,
   }) → Future<void>
   - আগের page-এ animation সহ যায়।

5. dispose() → void
   - Controller-এর resources release করে; ScrollController থেকে inherited।

================================================================================
🇧🇩 4.2 INHERITED SCROLLCONTROLLER API
================================================================================

📌 Relevant Properties:

1. hasClients → bool
   - অন্তত একটি ScrollPosition attach আছে কি না জানায়।

2. positions → Iterable<ScrollPosition>
   - Attached ScrollPosition-গুলোর iterable।

3. position → ScrollPosition
   - Attached position ফেরত দেয়; exactly one position থাকা প্রয়োজন।

4. offset → double
   - Current scroll pixel offset।

5. initialScrollOffset → double
   - Initial pixel offset; PageController-এর initialPage-এর সঙ্গে এক নয়।

6. keepScrollOffset → bool
   - ScrollController-এর pixel offset PageStorage-এ save করবে কি না।

📌 Relevant Methods:

1. addListener(VoidCallback listener)
   - Controller পরিবর্তিত হলে listener call করে।

2. removeListener(VoidCallback listener)
   - Previously added listener সরায়।

3. animateTo(double offset, {required Duration duration, required Curve curve})
   - Pixel offset অনুযায়ী scroll animate করে।

4. jumpTo(double value)
   - Pixel offset-এ সরাসরি যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE – PAGEVIEW
================================================================================

PageView({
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

📌 Important PageView properties:

1. scrollDirection
   - Horizontal বা vertical page scrolling নির্ধারণ করে।

2. controller
   - PageController দিয়ে page navigation control করে।

3. pageSnapping
   - Scroll শেষ হলে page boundary-তে snap করবে কি না।

4. onPageChanged
   - Visible page index পরিবর্তিত হলে callback দেয়।

5. dragStartBehavior
   - Drag gesture কখন শুরু হবে তা নির্ধারণ করে; default DragStartBehavior.start।

6. allowImplicitScrolling
   - Accessibility-এর implicit scroll action পরের page-এ যেতে পারবে কি না।

7. scrollCacheExtent
   - Viewport-এর আগে/পরে কতটা page cache/layout হবে তা নির্ধারণ করে।
   - allowImplicitScrolling false হলে default viewport cache extent 0; true হলে 1।

8. hitTestBehavior
   - Scrollable-এর gesture hit-test behavior; default HitTestBehavior.opaque।

9. scrollBehavior
   - এই PageView-এর ScrollBehavior override করে।

10. padEnds
   - viewportFraction 1.0-এর কম হলে প্রথম/শেষ page-এর পাশে padding রাখবে কি না।

📌 Related classes:

- PageStorageKey: একই route-এ একাধিক scrollable-এর saved state আলাদা করতে সাহায্য করে।
- PageMetrics: PageView-এর page ও viewport metrics সরবরাহ করে।
- PageScrollPhysics: PageView-এর page snapping physics।
- ScrollController: PageController-এর superclass।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read the current page

if (_controller.hasClients) {
  final double? currentPage = _controller.page;
  debugPrint('Current page: $currentPage');
}

📌 B. Jump without animation

_controller.jumpToPage(2);

📌 C. Animate to a specific page

_controller.animateToPage(
  1,
  duration: const Duration(milliseconds: 400),
  curve: Curves.easeInOut,
);

📌 D. Carousel-style pages

final controller = PageController(
  viewportFraction: 0.8,
);

📌 E. Vertical PageView

PageView(
  scrollDirection: Axis.vertical,
  children: const [
    Center(child: Text('Page 1')),
    Center(child: Text('Page 2')),
  ],
);

📌 F. Disable page saving

final controller = PageController(
  initialPage: 1,
  keepPage: false,
);

📌 G. Controller attachment check

if (_controller.hasClients) {
  _controller.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

📌 H. Important lifecycle rule
   - State.dispose() method-এ PageController.dispose() call করো।
   - page property পড়ার আগে hasClients check করো।
   - একই controller একাধিক PageView-তে share করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PageController
- PageView
- PageStorage
- PageStorageKey
- PageMetrics
- PageScrollPhysics
- ScrollController
- ScrollPosition
- ScrollPhysics
- ScrollNotification
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. PageController দিয়ে তিনটি page তৈরি করো।
2. Button থেকে animateToPage() ব্যবহার করো।
3. jumpToPage() দিয়ে animation ছাড়া page change করো।
4. nextPage() ও previousPage() ব্যবহার করো।
5. onPageChanged callback দিয়ে page indicator update করো।
6. viewportFraction 0.8 দিয়ে carousel-style layout তৈরি করো।
7. scrollDirection Axis.vertical করে পরীক্ষা করো।
8. keepPage true ও false তুলনা করো।
9. page property read করার আগে hasClients check করো।
10. Controller dispose() না করলে lifecycle-এ কী সমস্যা হতে পারে তা ব্যাখ্যা করো।

================================================================================
*/
