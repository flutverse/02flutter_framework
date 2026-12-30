// File: 05.PageController.dart
import 'package:flutter/material.dart';

// ============================================================================
// Section 1: COMPLETE RUNNABLE EXAMPLE
// ============================================================================
void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const PageDemo(),
      );
}

class PageDemo extends StatefulWidget {
  const PageDemo({super.key});

  @override
  State<PageDemo> createState() => _PageDemoState();
}

class _PageDemoState extends State<PageDemo> {
  // 🏷️ PageController: page navigation control
  // 🔹 Default: initialPage 0, keepPage true, viewportFraction 1.0
  final PageController _controller = PageController(
    // 🏷️ initialPage: শুরুর page index
    // 🔹 Default: 0
    // 📋 Values: 0, 1, 2, ...
    initialPage: 0,
    // 🏷️ keepPage: scroll position save করবে কিনা (Route restore)
    // 🔹 Default: true
    // 📋 Values: true, false
    keepPage: true,
    // 🏷️ viewportFraction: প্রতি page-এর viewport fraction
    // 🔹 Default: 1.0
    // 📋 Values: 0.5 - 1.0
    viewportFraction: 1.0,
  );

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final p = _controller.page;
      if (p != null) {
        setState(() => _currentPage = p.round());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('05.PageController Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text('Current page: $_currentPage',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: PageView(
                // 🏷️ controller: PageController instance
                // 🔹 Default: null (internal controller)
                // 📋 Values: PageController instance
                controller: _controller,
                // 🏷️ scrollDirection: page scroll direction
                // 🔹 Default: Axis.horizontal
                // 📋 Values: Axis.horizontal, Axis.vertical
                scrollDirection: Axis.horizontal,
                // 🏷️ pageSnapping: page boundary-তে snap করবে কিনা
                // 🔹 Default: true
                // 📋 Values: true, false
                pageSnapping: true,
                // 🏷️ onPageChanged: page বদলালে callback
                // 🔹 Default: null
                // 📋 Values: (int) => void
                onPageChanged: (int index) {
                  // index → current page
                },
                children: const <Widget>[
                  Center(child: Text('Page 1', style: TextStyle(fontSize: 32))),
                  Center(child: Text('Page 2', style: TextStyle(fontSize: 32))),
                  Center(child: Text('Page 3', style: TextStyle(fontSize: 32))),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () => _controller.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: const Text('Prev'),
                  ),
                  ElevatedButton(
                    onPressed: () => _controller.animateToPage(
                      1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: const Text('Go to 2'),
                  ),
                  ElevatedButton(
                    onPressed: () => _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    child: const Text('Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: PageController)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Column ➔ [ 🎯 PageView (controller: PageController) ]

📌 PageController-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - PageView এর page navigation control করে।
   - animateToPage, jumpToPage, nextPage, previousPage method দেয়।
   - page property (double) দিয়ে current page (fractional) জানা যায়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - initialPage: শুরুর page index।
   - keepPage: scroll offset save করে Route এ (restoration)।
   - viewportFraction: প্রতি page কতটুকু viewport নেবে (0.8 দিলে side page দেখা যায়)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - page property: current page (double) — animation-এ fractional।
   - hasClients: controller attached কিনা।
   - listener যোগ করা যায় (ChangeNotifier)।
   - dispose() করতে হবে memory leak এড়াতে।

4. Child Relationship:
   - PageView.controller-এ ব্যবহৃত।

5. State Management:
   - PageController একটি ChangeNotifier; listener যোগ করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - dispose() না করলে memory leak।
   - PageView এর scrollDirection এর সাথে controller compatible হতে হবে।
   - viewportFraction < 1.0 দিলে carousel effect পাওয়া যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - PageController তৈরি ও dispose করা।
   - animateToPage / nextPage / previousPage ব্যবহার।
   - viewportFraction দিয়ে carousel effect।
   - onPageChanged callback ব্যবহার।
================================================================================
*/

/*
================================================================================
Section 3: PageController – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
PageController(
  initialPage: 0,                       // default: 0
  keepPage: true,                       // default: true
  viewportFraction: 1.0,                // default: 1.0
)

📋 Properties:
  page: double?                        // current page (fractional during animation)
  hasClients: bool                      // attached কিনা
  position: ScrollPosition              // underlying scroll position

📋 Methods:
  animateToPage(page, duration, curve)  // animated jump
  jumpToPage(page)                     // instant jump
  nextPage(duration, curve)             // next page
  previousPage(duration, curve)        // previous page
  dispose()                            // cleanup

================================================================================
*/

/*
================================================================================
Section 4: PageView – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
PageView(
  scrollDirection: Axis.horizontal,     // default: Axis.horizontal
  reverse: false,                       // default: false
  controller: null,                    // default: null (internal)
  physics: null,                       // default: null (platform default)
  pageSnapping: true,                  // default: true
  onPageChanged: null,                 // default: null
  children: const <Widget>[],          // default: empty
  allowImplicitScrolling: false,        // default: false
  restorationId: null,                 // default: null
  clipBehavior: Clip.hardEdge,          // default: Clip.hardEdge
  padEnds: true,                       // default: true
)

================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Carousel with viewportFraction:
   PageController(viewportFraction: 0.8)

B. Vertical PageView:
   PageView(scrollDirection: Axis.vertical, children: [...])

C. onPageChanged callback:
   PageView(onPageChanged: (i) => print(i))

D. ⚠️ Controller dispose করতে ভুলবেন না।

📌 Related Widgets:
   - PageView, ListView, TabBarView, PageController

📌 Practice Tasks:
   1. PageController দিয়ে button থেকে page change করুন।
   2. viewportFraction 0.8 দিয়ে carousel তৈরি করুন।
   3. onPageChanged এ indicator update করুন।
   4. Vertical PageView টেস্ট করুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: PageController)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 PageController ]

📌 PageController-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - PageController কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `PageController`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `initialPage`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Values`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `keepPage`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `viewportFraction`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `page`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - API / configuration বোঝা
   - Parent-child relationship ও constraints
   - Layout, rendering অথবা interaction-এর প্রভাব
   - Responsive behavior ও edge-case handling
   - Accessibility এবং performance বিবেচনা

4. Child Relationship:
   - এটি Widget হলে child/children গ্রহণ করে কি না তা constructor অনুযায়ী নির্ধারিত হয়।
   - Helper, enum বা controller হলে নিজে Widget tree-তে child node তৈরি করে না।
   - Parent widget-এর মাধ্যমে UI tree-তে ব্যবহার করা হয়।

5. State Management:
   - এটি state, controller বা layout configuration-এর সঙ্গে সম্পর্কিত হতে পারে।
   - Controller ব্যবহার করলে lifecycle শেষে `dispose()` করতে হবে; callback-এ state পরিবর্তন হলে parent rebuild হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - PageController-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. PAGECONTROLLER – API / CONFIGURATION REFERENCE
================================================================================

PageController:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. PageController: এই ফাইলে ব্যবহৃত named argument
  // 4. Default: এই ফাইলে ব্যবহৃত named argument
  // 5. initialPage: এই ফাইলে ব্যবহৃত named argument
  // 6. Values: এই ফাইলে ব্যবহৃত named argument
  // 7. keepPage: এই ফাইলে ব্যবহৃত named argument
  // 8. viewportFraction: এই ফাইলে ব্যবহৃত named argument
  // 9. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 10. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 11. padding: এই ফাইলে ব্যবহৃত named argument
  // 12. page: এই ফাইলে ব্যবহৃত named argument
  // 13. style: এই ফাইলে ব্যবহৃত named argument
  // 14. fontSize: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – PAGECONTROLLER
================================================================================

PageController:
  // এই ফাইলে শনাক্ত companion/configuration type: PageController
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `PageController`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, PageController, Default, initialPage` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - PageController, PageController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে PageController-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
