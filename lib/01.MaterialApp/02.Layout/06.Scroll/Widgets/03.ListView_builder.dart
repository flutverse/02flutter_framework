// File: 03.ListView_builder.dart
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('03.ListView builder Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ListView.builder(
            // 🏷️ scrollDirection: scroll-এর দিক
            // 🔹 Default: Axis.vertical
            // 📋 All Options: Axis.vertical, Axis.horizontal
            scrollDirection: Axis.vertical,

            // 🏷️ reverse: scroll উল্টায়
            // 🔹 Default: false
            // 📋 All Options: true, false
            reverse: false,

            // 🏷️ controller: scroll controller
            // 🔹 Default: null
            // 📋 All Options: ScrollController?
            controller: null,

            // 🏷️ primary: primary scroll view
            // 🔹 Default: null
            // 📋 All Options: true, false, null
            primary: null,

            // 🏷️ physics: scroll physics
            // 🔹 Default: null
            // 📋 All Options: ScrollPhysics?
            physics: const AlwaysScrollableScrollPhysics(),

            // 🏷️ shrinkWrap: content অনুযায়ী size
            // 🔹 Default: false
            // 📋 All Options: true, false
            shrinkWrap: false,

            // 🏷️ padding: content padding
            // 🔹 Default: null
            // 📋 All Options: EdgeInsetsGeometry?
            padding: const EdgeInsets.all(12),

            // 🏷️ itemExtent: fixed item extent
            // 🔹 Default: null
            // 📋 All Options: double?
            itemExtent: null,

            // 🏷️ prototypeItem: prototype item
            // 🔹 Default: null
            // 📋 All Options: Widget?
            prototypeItem: null,

            // 🏷️ addAutomaticKeepAlives
            // 🔹 Default: true
            // 📋 All Options: true, false
            addAutomaticKeepAlives: true,

            // 🏷️ addRepaintBoundaries
            // 🔹 Default: true
            // 📋 All Options: true, false
            addRepaintBoundaries: true,

            // 🏷️ addSemanticIndexes
            // 🔹 Default: true
            // 📋 All Options: true, false
            addSemanticIndexes: true,

            // 🏷️ cacheExtent: cache extent
            // 🔹 Default: null
            // 📋 All Options: double?
            cacheExtent: null,

            // 🏷️ itemCount: item count
            // 🔹 Default: null
            // 📋 All Options: int?
            itemCount: 12,

            // 🏷️ itemBuilder: item builder callback
            // 🔹 Default: required
            // 📋 All Options: IndexedWidgetBuilder
            itemBuilder: (context, index) =>
                ListTile(title: Text("Builder item $index")),

            // 🏷️ findChildIndexCallback
            // 🔹 Default: null
            // 📋 All Options: ChildIndexGetter?
            findChildIndexCallback: null,

            // 🏷️ semanticChildCount
            // 🔹 Default: null
            // 📋 All Options: int?
            semanticChildCount: null,

            // 🏷️ dragStartBehavior
            // 🔹 Default: DragStartBehavior.start
            // 📋 All Options: DragStartBehavior.start, DragStartBehavior.down
            dragStartBehavior: DragStartBehavior.start,

            // 🏷️ keyboardDismissBehavior
            // 🔹 Default: ScrollViewKeyboardDismissBehavior.manual
            // 📋 All Options: manual, onDrag
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,

            // 🏷️ restorationId
            // 🔹 Default: null
            // 📋 All Options: String?
            restorationId: null,

            // 🏷️ clipBehavior
            // 🔹 Default: Clip.hardEdge
            // 📋 All Options: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
            clipBehavior: Clip.hardEdge,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ListView.builder)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ListView.builder ]

📌 ListView.builder-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - শুধু প্রয়োজনীয় visible item lazily তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - scrollDirection, reverse, controller, primary, physics, shrinkWrap, padding,
     itemExtent, prototypeItem, addAutomaticKeepAlives, addRepaintBoundaries,
     addSemanticIndexes, cacheExtent, itemCount, itemBuilder, findChildIndexCallback,
     semanticChildCount, dragStartBehavior, keyboardDismissBehavior, restorationId, clipBehavior

================================================================================
Section 3: ListView.builder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
ListView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  Widget? prototypeItem,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  double? cacheExtent,
  required IndexedWidgetBuilder itemBuilder,
  int? itemCount,
  ChildIndexGetter? findChildIndexCallback,
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
})

Section 4: ScrollController – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
ScrollController({
  double initialScrollOffset = 0.0,
  bool keepScrollOffset = true,
  String? debugLabel,
})

Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
Snippets:
  ListView.builder(
    itemCount: 1000,
    itemBuilder: (context, index) => ListTile(title: Text("Item $index")),
  )

Related widgets: ListView, ListView.separated, ListView.custom, GridView.builder

Practice tasks:
  1. 1000 item-এর lazy list তৈরি করুন।
  2. infinite scroll pagination যোগ করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: ListView builder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 ListView builder ]

📌 ListView builder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ListView builder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `scrollDirection`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `reverse`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `controller`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `primary`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `physics`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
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
   - ListView builder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. LISTVIEW BUILDER – API / CONFIGURATION REFERENCE
================================================================================

ListView builder:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. scrollDirection: এই ফাইলে ব্যবহৃত named argument
  // 6. Default: এই ফাইলে ব্যবহৃত named argument
  // 7. Options: এই ফাইলে ব্যবহৃত named argument
  // 8. reverse: এই ফাইলে ব্যবহৃত named argument
  // 9. controller: এই ফাইলে ব্যবহৃত named argument
  // 10. primary: এই ফাইলে ব্যবহৃত named argument
  // 11. physics: এই ফাইলে ব্যবহৃত named argument
  // 12. shrinkWrap: এই ফাইলে ব্যবহৃত named argument
  // 13. padding: এই ফাইলে ব্যবহৃত named argument
  // 14. itemExtent: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – SCROLLCONTROLLER
================================================================================

ScrollController:
  // এই ফাইলে শনাক্ত companion/configuration type: ScrollController
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `ListView builder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, scrollDirection` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - ListView builder, ScrollController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে ListView builder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
