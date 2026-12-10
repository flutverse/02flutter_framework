// File: 04.Scrollbar.dart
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
    home: const ScrollbarDemo(),
  );
}

class ScrollbarDemo extends StatefulWidget {
  const ScrollbarDemo({super.key});
  @override
  State<ScrollbarDemo> createState() => _ScrollbarDemoState();
}

class _ScrollbarDemoState extends State<ScrollbarDemo> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('04.Scrollbar Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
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
            subtitle: Text('Scroll to see the scrollbar in action'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Scrollbar)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ [ 🎯 Scrollbar ] ➔ ListView.builder ➔ ListTile

📌 Scrollbar-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Scrollable content (ListView, GridView, CustomScrollView, SingleChildScrollView)-এর
     পাশে একটি scrollbar thumb প্রদর্শন করে ব্যবহারকারীকে scroll position বুঝতে সাহায্য করে।
   - scrollbar-এর thumb drag করে দ্রুত scroll করা যায় (interactive mode)।
   - Material Design এবং Cupertino style-এর scrollbar support করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - controller: ScrollController — scrollbar ও scrollable widget-এর মধ্যে sync রাখে (required for interactive/thumbVisibility)।
   - thumbVisibility: true → scrollbar সবসময় visible থাকে (default: false, hover/scroll এ দেখা যায়)।
   - trackVisibility: true → scrollbar-এর track (পেছনের রেখা) visible থাকে।
   - interactive: true → thumb drag করে scroll করা যায়।
   - thickness: 6.0 → scrollbar-এর প্রস্থ।
   - radius: Radius.circular(8) → scrollbar thumb-এর corner radius।
   - notificationPredicate: default → ScrollUpdateNotification; কোন notification-এ scrollbar দেখাবে তা নিয়ন্ত্রণ।
   - scrollbarOrientation: null → auto; ScrollbarOrientation.left/right/top/bottom।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Auto fade in/out animation (default behavior)।
   - Interactive drag-to-scroll।
   - Custom thickness, radius, color (via theme)।
   - Material 3 support।

4. Child Relationship:
   - child: যেকোনো Scrollable widget (ListView, GridView, CustomScrollView, SingleChildScrollView)।
   - controller অবশ্যই child-এর controller-এর সাথে match হতে হবে (same instance)।

5. State Management:
   - Scrollbar নিজে stateless; ScrollController-এর scroll offset listen করে।
   - ScrollController dispose করতে হবে।

6. গুরুত্বপূর্ণ বিষয়:
   - controller না দিলে scrollbar automatic controller খুঁজে নেয় (primary scroll controller)।
   - thumbVisibility: true হলে scrollbar সবসময় দেখা যায় (mobile-এ UX-এর জন্য সতর্ক হন)।
   - interactive: true হলে thumb drag করা যায় — বড় list-এ সুবিধাজনক।
================================================================================
*/

/*
================================================================================
SCROLLBAR – ALL CONSTRUCTOR PARAMETERS WITH DEFAULT VALUES
================================================================================
Scrollbar({
  Key? key,
  required Widget child,
  ScrollController? controller,
  bool? thumbVisibility,            // default: false (null → theme default)
  bool? trackVisibility,           // default: false (null → theme default)
  double? thickness,               // default: 8.0 (null → theme default)
  Radius? radius,                  // default: null (theme default)
  ScrollNotificationPredicate? notificationPredicate, // default: defaultScrollNotificationPredicate
  bool? interactive,               // default: null (theme default)
  ScrollbarOrientation? scrollbarOrientation, // default: null (auto)
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackBorderColor,
  WidgetStateProperty<Color?>? thumbColor,
  OutlinedBorder? trackShape,
  OutlinedBorder? thumbShape,
  double? crossAxisMargin,         // default: 0.0
  double? mainAxisMargin,          // default: 0.0
  double? minThumbLength,           // default: 18.0
  bool? fadeDuration,              // handled via animation
})
================================================================================
*/

/*
================================================================================
SCROLLCONTROLLER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
ScrollController({
  double initialScrollOffset = 0.0,
  bool keepScrollOffset = true,
  String? debugLabel,
  double? viewportDimension,       // internal
  ScrollPosition? initialPosition, // internal
})

Main properties / methods:
  - offset: double (current scroll offset)
  - position: ScrollPosition (current position)
  - positions: Iterable<ScrollPosition>
  - hasClients: bool
  - jumpTo(double value)
  - animateTo(double offset, {required Duration duration, required Curve curve})
  - dispose()
  - addListener(VoidCallback)
  - removeListener(VoidCallback)

Common ScrollPhysics:
  - AlwaysScrollableScrollPhysics()
  - NeverScrollableScrollPhysics()
  - BouncingScrollPhysics()
  - ClampingScrollPhysics()
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Minimal usage:
   Scrollbar(
     child: ListView.builder(
       itemCount: 30,
       itemBuilder: (c, i) => ListTile(title: Text('Item $i')),
     ),
   )

B. Always-visible + interactive:
   Scrollbar(
     thumbVisibility: true,
     interactive: true,
     thickness: 8,
     radius: Radius.circular(4),
     child: ListView(...),
   )

C. Custom colors (Material 3):
   Scrollbar(
     thumbColor: WidgetStateProperty.all(Colors.deepPurple),
     trackColor: WidgetStateProperty.all(Colors.deepPurple.shade50),
     child: ListView(...),
   )

D. Horizontal scrollbar:
   Scrollbar(
     scrollbarOrientation: ScrollbarOrientation.bottom,
     child: ListView(
       scrollDirection: Axis.horizontal,
       children: [...],
     ),
   )

📌 Related Widgets:
   - ListView, GridView, CustomScrollView, SingleChildScrollView
   - ScrollController, ScrollPhysics
   - CupertinoScrollbar (iOS style)

📌 Practice Tasks:
   1. thumbVisibility true/false এর মধ্যে পার্থক্য দেখুন।
   2. interactive: true দিয়ে thumb drag করে scroll করুন।
   3. ScrollController-এর animateTo দিয়ে programmatic scroll করুন।
   4. Horizontal ListView-এ scrollbar যোগ করুন।
   5. Material 3 theme color দিয়ে scrollbar customize করুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Scrollbar)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Scrollbar ]

📌 Scrollbar-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Scrollbar কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `useMaterial3`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `controller`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `thumbVisibility`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `trackVisibility`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `interactive`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `radius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `thickness`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `itemCount`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Scrollbar-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SCROLLBAR – API / CONFIGURATION REFERENCE
================================================================================

Scrollbar:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. useMaterial3: এই ফাইলে ব্যবহৃত named argument
  // 4. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. controller: এই ফাইলে ব্যবহৃত named argument
  // 7. thumbVisibility: এই ফাইলে ব্যবহৃত named argument
  // 8. trackVisibility: এই ফাইলে ব্যবহৃত named argument
  // 9. interactive: এই ফাইলে ব্যবহৃত named argument
  // 10. radius: এই ফাইলে ব্যবহৃত named argument
  // 11. thickness: এই ফাইলে ব্যবহৃত named argument
  // 12. itemCount: এই ফাইলে ব্যবহৃত named argument
  // 13. itemBuilder: এই ফাইলে ব্যবহৃত named argument
  // 14. leading: এই ফাইলে ব্যবহৃত named argument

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
   - `Scrollbar`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, useMaterial3, backgroundColor, foregroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Scrollbar, ThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Scrollbar-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
