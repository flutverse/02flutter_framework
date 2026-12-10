// File: 05.RefreshIndicator.dart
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
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
    home: const RefreshIndicatorDemo(),
  );
}

class RefreshIndicatorDemo extends StatefulWidget {
  const RefreshIndicatorDemo({super.key});
  @override
  State<RefreshIndicatorDemo> createState() => _RefreshIndicatorDemoState();
}

class _RefreshIndicatorDemoState extends State<RefreshIndicatorDemo> {
  final List<String> _items = List.generate(20, (i) => 'Item ${i + 1}');
  int _counter = 20;

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _counter++;
      _items.insert(0, 'New Item $_counter (refreshed)');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('05.RefreshIndicator Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: Colors.deepPurple,
        backgroundColor: Colors.white,
        displacement: 40.0,
        edgeOffset: 0.0,
        strokeWidth: 3.0,
        triggerMode: RefreshIndicatorTriggerMode.onEdge,
        child: ListView.builder(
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
লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RefreshIndicator)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ [ 🎯 RefreshIndicator ] ➔ ListView.builder ➔ ListTile

📌 RefreshIndicator-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Pull-to-refresh pattern প্রদান করে — ব্যবহারকারী নিচে টেনে (pull down) নতুন data load করতে পারে।
   - onRefresh callback-এ async operation (network fetch) করে Future return করতে হয়; Future complete হলে indicator বন্ধ হয়।
   - Material Design standard refresh indicator (circular progress)।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - onRefresh: RefreshCallback (Future<void> Function()) — অবশ্যই Future return করতে হবে।
   - color: indicator-এর foreground color (circular progress color)।
   - backgroundColor: indicator-এর background color (circle)।
   - displacement: 40.0 → indicator কতটা নিচে দেখাবে (top থেকে offset)।
   - edgeOffset: 0.0 → scroll view-এর edge থেকে indicator এর দূরত্ব।
   - strokeWidth: 3.0 → circular progress-এর রেখার প্রস্থ।
   - triggerMode: RefreshIndicatorTriggerMode.onEdge → কখন refresh trigger হবে (onEdge / anywhere)।
   - semanticsLabel: accessibility label।
   - semanticsValue: accessibility value।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Automatic pull-down detection।
   - Async refresh with Future handling।
   - Material 3 styling।
   - Customizable colors, displacement, stroke width।

4. Child Relationship:
   - child: যেকোনো Scrollable (ListView, GridView, CustomScrollView, SingleChildScrollView)।
   - Scrollable-এর physics অবশ্যই AlwaysScrollableScrollPhysics (default ListView physics ঠিক আছে) হতে হবে যাতে empty list-এও pull করা যায়।

5. State Management:
   - RefreshIndicator নিজে stateful (RefreshIndicatorState)।
   - State-এর show() method দিয়ে programmatic refresh trigger করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - onRefresh-এ Future return না করলে indicator বন্ধ হবে না।
   - Empty list-এ refresh কাজ করাতে physics: AlwaysScrollableScrollPhysics() দিন।
   - Nested scroll view-এ RefreshIndicator wrap করতে হবে সঠিকভাবে।
================================================================================
*/

/*
================================================================================
REFRESHINDICATOR – ALL CONSTRUCTOR PARAMETERS WITH DEFAULT VALUES
================================================================================
RefreshIndicator({
  Key? key,
  required Widget child,
  required RefreshCallback onRefresh,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate? notificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = 2.0,            // default varies; commonly 2.0/3.0
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
})
================================================================================
*/

/*
================================================================================
REFRESHINDICATORSTATE – ALL MAIN PROPERTIES / METHODS WITH DEFAULT VALUES
================================================================================
RefreshIndicatorState (State<RefreshIndicator>)

Main properties / methods:
  - Future<void> show({bool atTop = true})  // programmatic refresh trigger
  - bool _isRefreshing (internal)
  - void dispose()

RefreshCallback type:
  typedef RefreshCallback = Future<void> Function();

RefreshIndicatorTriggerMode enum:
  - onEdge   : scroll করে top edge-এ পৌঁছালে trigger (default)
  - anywhere : যেকোনো জায়গা থেকে pull করলে trigger

ScrollNotificationPredicate:
  defaultScrollNotificationPredicate (default) — ScrollUpdateNotification listen করে।

Common physics for empty list:
  physics: const AlwaysScrollableScrollPhysics()
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Programmatic refresh:
   final key = GlobalKey<RefreshIndicatorState>();
   RefreshIndicator(key: key, onRefresh: _onRefresh, child: ListView(...));
   // later:
   key.currentState?.show();

B. Empty list support:
   RefreshIndicator(
     onRefresh: _onRefresh,
     child: ListView(
       physics: const AlwaysScrollableScrollPhysics(),
       children: const [],
     ),
   )

C. Custom indicator color:
   RefreshIndicator(
     onRefresh: _onRefresh,
     color: Colors.white,
     backgroundColor: Colors.deepPurple,
     strokeWidth: 4.0,
     child: ListView(...),
   )

D. triggerMode anywhere:
   RefreshIndicator(
     triggerMode: RefreshIndicatorTriggerMode.anywhere,
     onRefresh: _onRefresh,
     child: ListView(...),
   )

📌 Related Widgets:
   - ListView, GridView, CustomScrollView, SingleChildScrollView
   - CircularProgressIndicator
   - CupertinoActivityIndicator (iOS)

📌 Practice Tasks:
   1. Pull-to-refresh দিয়ে list-এ নতুন item যোগ করুন।
   2. Empty list-এ refresh কাজ করান (AlwaysScrollableScrollPhysics)।
   3. GlobalKey দিয়ে programmatic refresh trigger করুন।
   4. triggerMode: anywhere ব্যবহার করুন।
   5. Custom color ও strokeWidth দিয়ে indicator customize করুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: RefreshIndicator)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 RefreshIndicator ]

📌 RefreshIndicator-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - RefreshIndicator কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `useMaterial3`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `seconds`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `onRefresh`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `displacement`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `edgeOffset`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `strokeWidth`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `triggerMode`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - নিজে stateful হলে controller/state lifecycle ও dispose করার নিয়ম মানতে হবে।
   - অন্যথায় parent state, callback বা controller-এর মাধ্যমে পরিবর্তন নিয়ন্ত্রণ করা হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - RefreshIndicator-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. REFRESHINDICATOR – API / CONFIGURATION REFERENCE
================================================================================

RefreshIndicator:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. useMaterial3: এই ফাইলে ব্যবহৃত named argument
  // 4. seconds: এই ফাইলে ব্যবহৃত named argument
  // 5. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. onRefresh: এই ফাইলে ব্যবহৃত named argument
  // 8. color: এই ফাইলে ব্যবহৃত named argument
  // 9. displacement: এই ফাইলে ব্যবহৃত named argument
  // 10. edgeOffset: এই ফাইলে ব্যবহৃত named argument
  // 11. strokeWidth: এই ফাইলে ব্যবহৃত named argument
  // 12. triggerMode: এই ফাইলে ব্যবহৃত named argument
  // 13. itemCount: এই ফাইলে ব্যবহৃত named argument
  // 14. itemBuilder: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – THEMEDATA
================================================================================

ThemeData:
  // এই ফাইলে শনাক্ত companion/configuration type: ThemeData
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `RefreshIndicator`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, useMaterial3, seconds, backgroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - RefreshIndicator, ThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে RefreshIndicator-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
