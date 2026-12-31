import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OnPageChangedPracticeApp());

class OnPageChangedPracticeApp extends StatelessWidget {
  const OnPageChangedPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: OnPageChangedPage(),
    );
  }
}

class OnPageChangedPage extends StatefulWidget {
  const OnPageChangedPage({super.key});

  @override
  State<OnPageChangedPage> createState() => _OnPageChangedPageState();
}

class _OnPageChangedPageState extends State<OnPageChangedPage> {
  int _currentPage = 0;

  static final List<Color> _colors = [
    Colors.teal.shade200,
    Colors.teal,
    Colors.teal.shade800,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('onPageChanged Practice')),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              children: [
                for (var index = 0; index < _colors.length; index++)
                  ColoredBox(
                    color: _colors[index],
                    child: Center(
                      child: Text(
                        'Page ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Current page: ${_currentPage + 1}'),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _colors.length,
                    (index) => Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.teal
                            : Colors.grey,
                      ),
                    ),
                  ),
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

1. OnPageChangedPage একটি StatefulWidget; কারণ current page index UI-তে দেখানো হয়।
2. PageView-এর children list-এ তিনটি page রাখা হয়েছে।
3. onPageChanged একটি callback; page পরিবর্তিত হলে নতুন zero-based index দেয়।
4. setState() দিয়ে _currentPage update করা হয়।
5. Text widget current page number দেখায়।
6. নিচের indicator row-তে selected page-এর dot আলাদা color পায়।
7. এখানে PageController ব্যবহার করা হয়নি; callback কাজ করার জন্য controller বাধ্যতামূলক নয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – PAGEVIEW.ONPAGECHANGED
================================================================================

📌 onPageChanged-এর কাজ:
   - PageView-এর current page index পরিবর্তিত হলে callback চালায়।
   - Callback-এর argument হলো নতুন page-এর zero-based int index।
   - Page indicator, title, progress বা selected tab update করতে ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. onPageChanged-এর type ValueChanged<int>?।
   2. Default value null; callback না দিলেও PageView কাজ করে।
   3. প্রথম page দেখানোর সময় callback-কে initial state setter হিসেবে ধরে নেওয়া যাবে না।
   4. Callback page change হলে চলে; প্রতিটি pixel scroll update-এ নয়।
   5. Callback-এর index 0 থেকে শুরু হয়।
   6. Callback-এর ভেতরে setState() করলে সংশ্লিষ্ট StatefulWidget rebuild হয়।
   7. শুধু current page দেখাতে চাইলে ScrollController listener-এর বদলে onPageChanged
      সাধারণত সহজ ও উপযুক্ত।

📌 শেখার লক্ষ্য:
   - ValueChanged<int> callback বোঝা।
   - Page index update করা।
   - Page indicator তৈরি করা।
   - onPageChanged ও PageController-এর দায়িত্ব আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ONPAGECHANGED
================================================================================

PageView({
  ValueChanged<int>? onPageChanged,
  ...
})

📌 onPageChanged

1. Type
   - ValueChanged<int>?

2. Default
   - null

3. Callback signature
   - void Function(int index)

4. index
   - Type: int
   - Zero-based current page index।

5. কাজ
   - PageView-এর current page পরিবর্তিত হলে নতুন index callback-এ পাঠায়।

📌 Callback typedef:

typedef ValueChanged<T> = void Function(T value);

================================================================================
🇧🇩 4.1 RELATED PAGEVIEW PARAMETERS
================================================================================

1. controller → PageController?
   - Page navigation programmatically control করে।
   - Default null; PageView নিজস্ব controller তৈরি করে।

2. children → List<Widget>
   - PageView-এর page widgets-এর list।

3. scrollDirection → Axis
   - Default Axis.horizontal।
   - Horizontal বা vertical page scrolling নির্ধারণ করে।

4. pageSnapping → bool
   - Default true।
   - Scroll শেষ হলে page boundary-তে snap করবে কি না।

5. reverse → bool
   - Default false।
   - Scroll direction reverse করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PageView
   - Page-based scrolling widget; onPageChanged callback গ্রহণ করে।

2. PageView.builder
   - itemBuilder দিয়ে page on demand তৈরি করে।

3. PageController
   - animateToPage(), jumpToPage(), nextPage() ও previousPage() দেয়।

4. ValueChanged<int>
   - একটি int value গ্রহণকারী void callback typedef।

5. StatefulWidget / State
   - Callback-এর result UI-তে দেখাতে state পরিচালনা করে।

6. PageStorageKey
   - PageView-এর scroll position restore করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Print the selected page index

PageView(
  onPageChanged: (index) {
    debugPrint('Selected page: $index');
  },
  children: const [
    Text('Page 1'),
    Text('Page 2'),
    Text('Page 3'),
  ],
);

📌 B. Update a title

PageView(
  onPageChanged: (index) {
    setState(() {
      _title = 'Page ${index + 1}';
    });
  },
  children: const [
    Text('First'),
    Text('Second'),
    Text('Third'),
  ],
);

📌 C. PageView.builder

PageView.builder(
  itemCount: 10,
  onPageChanged: (index) {
    setState(() => _currentPage = index);
  },
  itemBuilder: (context, index) {
    return Center(child: Text('Page ${index + 1}'));
  },
);

📌 D. Update a page indicator

PageView(
  onPageChanged: (index) {
    setState(() => _currentPage = index);
  },
  children: const [
    PageOne(),
    PageTwo(),
    PageThree(),
  ],
);

// In the same State's build method, use _currentPage
// to highlight the selected indicator.

📌 E. Use callback with PageController
   - PageController page change initiate করে।
   - onPageChanged নতুন selected page index জানায়।
   - দুই API-এর কাজ আলাদা; একে অপরের replacement নয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PageView
- PageController
- PageView.builder
- ValueChanged
- StatefulWidget
- State
- PageStorageKey
- PageMetrics

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a PageView with three pages.
2. Print the selected index using onPageChanged.
3. Display the current page number.
4. Create a dot indicator that updates with the page.
5. Change the page background color based on index.
6. Use PageView.builder with ten pages.
7. Combine onPageChanged with PageController.animateToPage().
8. Compare onPageChanged with a ScrollController listener.
9. Change scrollDirection to Axis.vertical and test the callback.

================================================================================
*/
