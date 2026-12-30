// File: 04.Grid_Properties.dart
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
        home: const GridPropertiesDemo(),
      );
}

class GridPropertiesDemo extends StatelessWidget {
  const GridPropertiesDemo({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('04.Grid Properties Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: GridView.count(
          // 🏷️ crossAxisCount: প্রতি row-এ column সংখ্যা
          // 🔹 Default: (required for .count)
          // 📋 Values: 2, 3, 4
          crossAxisCount: 3,
          // 🏷️ mainAxisSpacing: row-গুলোর মধ্যে উল্লম্ব দূরত্ব
          // 🔹 Default: 0.0
          // 📋 Values: 0.0 - 16.0
          mainAxisSpacing: 10,
          // 🏷️ crossAxisSpacing: column-গুলোর মধ্যে অনুভূমিক দূরত্ব
          // 🔹 Default: 0.0
          // 📋 Values: 0.0 - 16.0
          crossAxisSpacing: 10,
          // 🏷️ childAspectRatio: child-এর width/height ratio
          // 🔹 Default: 1.0
          // 📋 Values: 0.5 - 2.0
          childAspectRatio: 1.2,
          // 🏷️ padding: grid-এর চারপাশে padding
          // 🔹 Default: EdgeInsets.zero (null হলে)
          // 📋 Values: EdgeInsets.all(...)
          padding: const EdgeInsets.all(12),
          // 🏷️ shrinkWrap: content অনুযায়ী ছোট হবে কিনা
          // 🔹 Default: false
          // 📋 Values: true, false
          shrinkWrap: false,
          // 🏷️ physics: scroll physics
          // 🔹 Default: null (platform default)
          // 📋 Values: AlwaysScrollableScrollPhysics, NeverScrollableScrollPhysics
          physics: const AlwaysScrollableScrollPhysics(),
          children: List.generate(
            12,
            (i) => Container(
              color: Colors.deepPurple.shade100,
              child: Center(child: Text('Item $i')),
            ),
          ),
        ),
      );
}

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: GridView properties)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ [ 🎯 GridView ]

📌 GridView properties-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - GridView এর সাধারণ properties: crossAxisCount, mainAxisSpacing,
     crossAxisSpacing, childAspectRatio, padding, physics, shrinkWrap ইত্যাদি।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - crossAxisCount: প্রতি row-এ column সংখ্যা।
   - mainAxisSpacing: row-গুলোর মধ্যে উল্লম্ব দূরত্ব।
   - crossAxisSpacing: column-গুলোর মধ্যে অনুভূমিক দূরত্ব।
   - childAspectRatio: child-এর width/height ratio।
   - padding: grid-এর চারপাশে padding।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - GridView.count, GridView.builder, GridView.extent constructors।
   - scrollDirection এর সাথে সম্পর্কিত (vertical/horizontal)।
   - shrinkWrap এর সাথে nested scroll সম্ভব।

4. Child Relationship:
   - children list বা itemBuilder এর মাধ্যমে।

5. State Management:
   - GridView নিজে state রাখে না (scroll position ScrollController এ)।

6. গুরুত্বপূর্ণ বিষয়:
   - Column এর ভেতরে GridView দিলে shrinkWrap: true + NeverScrollableScrollPhysics দিতে হয়।
   - childAspectRatio পরিবর্তন করলে item shape বদলায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - GridView এর সব প্রধান property জানা।
   - spacing ও aspect ratio টিউন করা।
================================================================================
*/

/*
================================================================================
Section 3: GridView – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
GridView(
  scrollDirection: Axis.vertical,       // default: Axis.vertical
  reverse: false,                       // default: false
  controller: null,                      // default: null
  primary: null,                        // default: null
  physics: null,                        // default: null (platform default)
  shrinkWrap: false,                    // default: false
  padding: EdgeInsets.zero,             // default: EdgeInsets.zero
  gridDelegate: (required),             // default: none
  addAutomaticKeepAlives: true,         // default: true
  addRepaintBoundaries: true,           // default: true
  addSemanticIndexes: true,             // default: true
  cacheExtent: null,                    // default: null
  children: const <Widget>[],           // default: empty
  semanticChildCount: null,             // default: null
  dragStartBehavior: DragStartBehavior.start, // default: start
  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual, // default: manual
  restorationId: null,                 // default: null
  clipBehavior: Clip.hardEdge,          // default: Clip.hardEdge
)

GridView.count constructor extra:
  crossAxisCount: (required) int
  mainAxisSpacing: 0.0
  crossAxisSpacing: 0.0
  childAspectRatio: 1.0
  padding: null

GridView.extent constructor extra:
  maxCrossAxisExtent: (required) double
  mainAxisSpacing: 0.0
  crossAxisSpacing: 0.0
  childAspectRatio: 1.0
  padding: null

================================================================================
*/

/*
================================================================================
Section 4: SliverGridDelegate (companion) – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: (required) int,
  mainAxisSpacing: 0.0,
  crossAxisSpacing: 0.0,
  childAspectRatio: 1.0,
  mainAxisExtent: null,
)

SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: (required) double,
  mainAxisSpacing: 0.0,
  crossAxisSpacing: 0.0,
  childAspectRatio: 1.0,
  mainAxisExtent: null,
)

================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. GridView.builder:
   GridView.builder(
     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
     itemBuilder: (ctx, i) => Container(color: Colors.red),
     itemCount: 20,
   )

B. GridView.extent:
   GridView.extent(
     maxCrossAxisExtent: 150,
     children: [...],
   )

C. ⚠️ shrinkWrap: true দিলে performance কমে।

📌 Related Widgets:
   - ListView, CustomScrollView, SliverGrid, PageView

📌 Practice Tasks:
   1. GridView.count এ crossAxisCount পরিবর্তন করুন।
   2. GridView.extent ব্যবহার করুন।
   3. shrinkWrap সহ Column-এর ভেতরে GridView বসান।
   4. childAspectRatio পরিবর্তন করে item shape দেখুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Grid Properties)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Grid Properties ]

📌 Grid Properties-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Grid Properties কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `crossAxisCount`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Values`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSpacing`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `crossAxisSpacing`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `childAspectRatio`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `shrinkWrap`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Grid Properties-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. GRID PROPERTIES – API / CONFIGURATION REFERENCE
================================================================================

Grid Properties:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. crossAxisCount: এই ফাইলে ব্যবহৃত named argument
  // 6. Default: এই ফাইলে ব্যবহৃত named argument
  // 7. Values: এই ফাইলে ব্যবহৃত named argument
  // 8. mainAxisSpacing: এই ফাইলে ব্যবহৃত named argument
  // 9. crossAxisSpacing: এই ফাইলে ব্যবহৃত named argument
  // 10. childAspectRatio: এই ফাইলে ব্যবহৃত named argument
  // 11. padding: এই ফাইলে ব্যবহৃত named argument
  // 12. shrinkWrap: এই ফাইলে ব্যবহৃত named argument
  // 13. physics: এই ফাইলে ব্যবহৃত named argument
  // 14. color: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – ALWAYSSCROLLABLESCROLLPHYSICS
================================================================================

AlwaysScrollableScrollPhysics:
  // এই ফাইলে শনাক্ত companion/configuration type: AlwaysScrollableScrollPhysics
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `Grid Properties`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, crossAxisCount` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Grid Properties, AlwaysScrollableScrollPhysics, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Grid Properties-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
