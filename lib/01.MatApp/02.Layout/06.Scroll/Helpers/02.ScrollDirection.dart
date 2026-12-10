// File: 02.ScrollDirection.dart
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;

// ============================================================================
// Section 1: COMPLETE RUNNABLE EXAMPLE
// ============================================================================
void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    // 🏷️ debugShowCheckedModeBanner: debug banner লুকায়
    // 🔹 Default: true
    // 📋 Values: true, false
    debugShowCheckedModeBanner: false,
    home: const ScrollDirectionDemo(),
  );
}

class ScrollDirectionDemo extends StatefulWidget {
  const ScrollDirectionDemo({super.key});

  @override
  State<ScrollDirectionDemo> createState() => _ScrollDirectionDemoState();
}

class _ScrollDirectionDemoState extends State<ScrollDirectionDemo> {
  // সর্বশেষ ScrollDirection — স্ক্রল করার সময় আপডেট হবে
  ScrollDirection _direction = ScrollDirection.idle;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('02.ScrollDirection Practice'),
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
    ),
    body: Column(
      children: <Widget>[
        // বর্তমান ScrollDirection প্রদর্শন
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'ScrollDirection: $_direction',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        // 🎯 NotificationListener দিয়ে ScrollNotification ধরে direction পড়া হয়
        Expanded(
          child: NotificationListener<ScrollNotification>(
            // 🏷️ onNotification: প্রতি scroll notification callback
            // 🔹 Default: null
            // 📋 Values: (ScrollNotification) => bool ; false = bubble হতে দাও
            onNotification: (ScrollNotification notification) {
              // UserScrollNotification.direction → ScrollDirection (forward / reverse / idle)
              // notification.metrics.axis → Axis (vertical / horizontal)
              if (notification is UserScrollNotification) {
                setState(() => _direction = notification.direction);
              }
              return false;
            },
            child: ListView(
              // 🏷️ scrollDirection: স্ক্রলের অক্ষ নির্ধারণ করে
              // 🔹 Default: Axis.vertical
              // 📋 Values: Axis.vertical, Axis.horizontal
              scrollDirection: Axis.vertical,
              children: const <Widget>[
                ListTile(title: Text('Vertical 1 — নিচে স্ক্রল করুন')),
                ListTile(title: Text('Vertical 2')),
                ListTile(title: Text('Vertical 3')),
                ListTile(title: Text('Vertical 4')),
                ListTile(title: Text('Vertical 5')),
                ListTile(title: Text('Vertical 6')),
                ListTile(title: Text('Vertical 7')),
                ListTile(title: Text('Vertical 8')),
              ],
            ),
          ),
        ),
        // 🎯 Horizontal ListView — Axis.horizontal
        SizedBox(
          // 🏷️ height: horizontal scroll-এর জন্য সীমিত height আবশ্যক
          // 🔹 Default: (required — না দিলে unbounded height error)
          // 📋 Values: 80.0, 100.0 ইত্যাদি
          height: 100,
          child: ListView(
            // 🏷️ scrollDirection: অনুভূমিক স্ক্রল
            // 🔹 Default: Axis.vertical
            // 📋 Values: Axis.vertical, Axis.horizontal
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              for (int i = 0; i < 6; i++)
                Container(
                  width: 90,
                  margin: const EdgeInsets.all(8),
                  color: Colors.deepPurple,
                  child: Center(
                    child: Text(
                      'H$i',
                      style: const TextStyle(color: Colors.white),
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

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ScrollDirection / Axis)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Column ➔ NotificationListener ➔ [ 🎯 ListView ]
                                                └➔ [ 🎯 ListView (horizontal) ]

📌 ScrollDirection-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose) / Purpose:
   - বাংলা: ScrollDirection হলো একটি enum যা বলে স্ক্রল কোন দিকে যাচ্ছে —
     সামনে (forward), পেছনে (reverse), নাকি স্থির (idle)।
   - English: ScrollDirection is an enum describing the direction of scrolling:
     forward, reverse, or idle. It is read from UserScrollNotification.direction.
   - Axis হলো এর companion enum যা বলে স্ক্রল কোন অক্ষে হচ্ছে (vertical/horizontal)।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - scrollDirection: Axis.vertical  → উপরে-নিচে স্ক্রল (default) / vertical scrolling
   - scrollDirection: Axis.horizontal → বামে-ডানে স্ক্রল / horizontal scrolling
   - UserScrollNotification.direction == ScrollDirection.forward → ব্যবহারকারী সামনে স্ক্রল করছে
   - UserScrollNotification.direction == ScrollDirection.reverse → পেছনে স্ক্রল করছে
   - UserScrollNotification.direction == ScrollDirection.idle → স্ক্রল বন্ধ / থামা অবস্থা

3. প্রধান বৈশিষ্ট্য (Key Features):
   - ListView, GridView, SingleChildScrollView, CustomScrollView, PageView
     সব scrollable widget-এই scrollDirection property আছে।
   - UserScrollNotification.direction দিয়ে runtime-এ direction জানা যায় —
     যেমন: উপরে স্ক্রল করলে AppBar লুকানো, scroll-to-top button দেখানো।
   - ScrollMetrics.axis দিয়ে কোন অক্ষে স্ক্রল হচ্ছে তাও জানা যায়।

4. Child Relationship:
   - ScrollDirection কোনো widget নয় — এটি একটি enum value।
   - NotificationListener<ScrollNotification> এর onNotification callback-এ পড়া হয়।

5. State Management:
   - নিজে state রাখে না। StatefulWidget-এ setState দিয়ে direction UI-তে দেখানো যায়।

6. গুরুত্বপূর্ণ বিষয় (Important):
   - ⚠️ Horizontal ListView-এর parent-এ সীমিত height দিতে হয় (SizedBox(height: ...)),
     নাহলে "unbounded height" error আসে।
   - GridView-তে scrollDirection বদলালে crossAxisCount-এর অর্থ বদলে যায়:
     vertical → প্রতি row-তে count; horizontal → প্রতি column-এ count।
   - PageView-তে scrollDirection: Axis.vertical দিলে পাতা উপর-নিচে বদলায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - ScrollDirection (forward/reverse/idle) বোঝা।
   - Axis.vertical বনাম Axis.horizontal পার্থক্য বোঝা।
   - NotificationListener দিয়ে scroll direction ধরা।
   - Horizontal ListView তৈরি করা (SizedBox height সহ)।
================================================================================
*/

/*
================================================================================
Section 3: ScrollDirection – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

ScrollDirection কোনো constructor/class নয় — এটি একটি enum:

enum ScrollDirection {
  forward,  // সামনের দিকে স্ক্রল (vertical: নিচে, horizontal: ডানে)
  reverse,  // পেছনের দিকে স্ক্রল (vertical: উপরে, horizontal: বামে)
  idle,     // স্ক্রল হচ্ছে না / থেমে গেছে
}

📋 কোথা থেকে পড়া যায় (Where to read it):
  UserScrollNotification.direction // ScrollDirection
  notification.metrics.axis      // Axis (vertical / horizontal)
  notification.metrics.axisDirection // AxisDirection (up/down/left/right)

📋 ব্যবহার (Usage):
  if (notification.direction == ScrollDirection.forward) { ... }
  if (notification.direction == ScrollDirection.reverse) { ... }
  if (notification.direction == ScrollDirection.idle) { ... }

Default: প্রযোজ্য নয় (enum) — স্ক্রল না হলে idle থাকে।

================================================================================
*/

/*
================================================================================
Section 4: Axis (enum) – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Axis হলো ScrollDirection-এর companion enum — scrollable widget-এর
scrollDirection property এই enum-এর মান নেয়।

enum Axis {
  vertical,    // উল্লম্ব অক্ষ (উপরে-নিচে) — default
  horizontal,  // অনুভূমিক অক্ষ (বামে-ডানে)
}

📋 Properties / Values:
  Axis.vertical      // default — ListView, GridView, SingleChildScrollView
  Axis.horizontal    // PageView-এর default
  Axis.values        // [Axis.vertical, Axis.horizontal]
  axis.index         // vertical = 0, horizontal = 1

📋 ব্যবহার (Usage):
  ListView(scrollDirection: Axis.vertical)       // default
  ListView(scrollDirection: Axis.horizontal)
  GridView(scrollDirection: Axis.vertical)
  SingleChildScrollView(scrollDirection: Axis.horizontal)
  PageView(scrollDirection: Axis.horizontal)     // PageView default horizontal

⚠️ সতর্কতা: horizontal scroll-এ cross-axis-এ সীমিত size দিন
   (ListView/GridView হলে height, অন্যথায় unbounded error)।

================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Direction দিয়ে AppBar লুকানো (সাধারণ use-case):
   NotificationListener<UserScrollNotification>(
     onNotification: (n) {
       if (n.direction == ScrollDirection.reverse) hideAppBar();
       if (n.direction == ScrollDirection.forward) showAppBar();
       return false;
     },
     child: ListView(...),
   )

B. Horizontal chips row:
   SizedBox(
     height: 50,
     child: ListView(
       scrollDirection: Axis.horizontal,
       children: const [Chip(label: Text('Food')), Chip(label: Text('Travel'))],
     ),
   )

C. Vertical PageView:
   PageView(scrollDirection: Axis.vertical, children: [...])

D. ⚠️ GridView horizontal হলে crossAxisCount = প্রতি column-এর item সংখ্যা।

📌 Related Widgets:
   - ListView, GridView, SingleChildScrollView, CustomScrollView, PageView
   - NotificationListener, ScrollController, ScrollNotification

📌 Practice Tasks:
   1. উপরের demo চালিয়ে forward/reverse/idle পরিবর্তন লক্ষ্য করুন।
   2. Horizontal GridView তৈরি করুন (scrollDirection: Axis.horizontal)।
   3. reverse স্ক্রলে একটি floating "top" button দেখান।
   4. PageView vertical করে দেখুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: ScrollDirection)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 ScrollDirection ]

📌 ScrollDirection-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ScrollDirection কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Values`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `ScrollDirection`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontWeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `onNotification`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - ScrollDirection-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SCROLLDIRECTION – API / CONFIGURATION REFERENCE
================================================================================

ScrollDirection:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. Default: এই ফাইলে ব্যবহৃত named argument
  // 4. Values: এই ফাইলে ব্যবহৃত named argument
  // 5. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. padding: এই ফাইলে ব্যবহৃত named argument
  // 8. ScrollDirection: এই ফাইলে ব্যবহৃত named argument
  // 9. style: এই ফাইলে ব্যবহৃত named argument
  // 10. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 11. fontWeight: এই ফাইলে ব্যবহৃত named argument
  // 12. onNotification: এই ফাইলে ব্যবহৃত named argument
  // 13. scrollDirection: এই ফাইলে ব্যবহৃত named argument
  // 14. height: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – TEXTSTYLE
================================================================================

TextStyle:
  // এই ফাইলে শনাক্ত companion/configuration type: TextStyle
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `ScrollDirection`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, Default, Values, backgroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - ScrollDirection, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে ScrollDirection-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
