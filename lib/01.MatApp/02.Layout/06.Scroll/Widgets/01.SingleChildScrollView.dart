// File: 01.SingleChildScrollView.dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('01.SingleChildScrollView Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SingleChildScrollView(
            // 🏷️ scrollDirection: scroll-এর দিক নির্ধারণ করে
            // 🔹 Default: Axis.vertical
            // 📋 All Options: Axis.vertical, Axis.horizontal
            scrollDirection: Axis.vertical,

            // 🏷️ reverse: scroll-এর শুরু ও শেষ উল্টে দেয়
            // 🔹 Default: false
            // 📋 All Options: true, false
            reverse: false,

            // 🏷️ padding: content-এর চারপাশে padding দেয়
            // 🔹 Default: null
            // 📋 All Options: EdgeInsetsGeometry?
            padding: const EdgeInsets.all(16),

            // 🏷️ primary: এটি primary scroll view কিনা
            // 🔹 Default: null (scrollDirection vertical হলে true)
            // 📋 All Options: true, false, null
            primary: null,

            // 🏷️ physics: scroll-এর physics behavior
            // 🔹 Default: null (platform default)
            // 📋 All Options: ScrollPhysics?, AlwaysScrollableScrollPhysics, BouncingScrollPhysics, ClampingScrollPhysics, NeverScrollableScrollPhysics
            physics: const AlwaysScrollableScrollPhysics(),

            // 🏷️ controller: scroll position control
            // 🔹 Default: null
            // 📋 All Options: ScrollController?
            controller: null,

            // 🏷️ child: single scrollable child
            // 🔹 Default: null
            // 📋 All Options: Widget?
            child: Column(
              children: List<Widget>.generate(
                20,
                (index) => Text(
                  "Scrollable item $index",
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),

            // 🏷️ dragStartBehavior: drag gesture শুরুর behavior
            // 🔹 Default: DragStartBehavior.start
            // 📋 All Options: DragStartBehavior.start, DragStartBehavior.down
            dragStartBehavior: DragStartBehavior.start,

            // 🏷️ clipBehavior: content clip করার behavior
            // 🔹 Default: Clip.hardEdge
            // 📋 All Options: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
            clipBehavior: Clip.hardEdge,

            // 🏷️ restorationId: state restoration id
            // 🔹 Default: null
            // 📋 All Options: String?
            restorationId: null,

            // 🏷️ keyboardDismissBehavior: keyboard dismiss behavior
            // 🔹 Default: ScrollViewKeyboardDismissBehavior.manual
            // 📋 All Options: ScrollViewKeyboardDismissBehavior.manual, ScrollViewKeyboardDismissBehavior.onDrag
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SingleChildScrollView)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SingleChildScrollView ]

📌 SingleChildScrollView-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি বড় single child-কে scrollable করা।

2. প্যারামিটার ম্যাপিং:
   - scrollDirection, reverse, padding, primary, physics, controller, child,
     dragStartBehavior, clipBehavior, restorationId, keyboardDismissBehavior

================================================================================
Section 3: SingleChildScrollView – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
SingleChildScrollView({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  EdgeInsetsGeometry? padding,
  bool? primary,
  ScrollPhysics? physics,
  ScrollController? controller,
  Widget? child,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  Clip clipBehavior = Clip.hardEdge,
  String? restorationId,
  ScrollViewKeyboardDismissBehavior keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
})

Section 4: ScrollPhysics – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
ScrollPhysics({
  ScrollPhysics? parent,
})
AlwaysScrollableScrollPhysics
BouncingScrollPhysics
ClampingScrollPhysics
NeverScrollableScrollPhysics
RangeMaintainingScrollPhysics

Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
Snippets:
  SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(children: [...]),
  )

Related widgets: ListView, CustomScrollView, PageView, DraggableScrollableSheet

Practice tasks:
  1. Horizontal scrolling image gallery তৈরি করুন।
  2. SingleChildScrollView + Column দিয়ে long form তৈরি করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: SingleChildScrollView)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 SingleChildScrollView ]

📌 SingleChildScrollView-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - SingleChildScrollView কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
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
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `primary`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `physics`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `controller`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - SingleChildScrollView-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SINGLECHILDSCROLLVIEW – API / CONFIGURATION REFERENCE
================================================================================

SingleChildScrollView:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. scrollDirection: এই ফাইলে ব্যবহৃত named argument
  // 6. Default: এই ফাইলে ব্যবহৃত named argument
  // 7. Options: এই ফাইলে ব্যবহৃত named argument
  // 8. reverse: এই ফাইলে ব্যবহৃত named argument
  // 9. padding: এই ফাইলে ব্যবহৃত named argument
  // 10. primary: এই ফাইলে ব্যবহৃত named argument
  // 11. physics: এই ফাইলে ব্যবহৃত named argument
  // 12. controller: এই ফাইলে ব্যবহৃত named argument
  // 13. style: এই ফাইলে ব্যবহৃত named argument
  // 14. fontSize: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – EDGEINSETSGEOMETRY
================================================================================

EdgeInsetsGeometry:
  // এই ফাইলে শনাক্ত companion/configuration type: EdgeInsetsGeometry
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `SingleChildScrollView`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - SingleChildScrollView, EdgeInsetsGeometry, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে SingleChildScrollView-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
