// File: 02.TabBar.dart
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
          title: const Text('02.TabBar Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: DefaultTabController(
          length: 3,
          initialIndex: 0,
          child: Column(
            children: [
              TabBar(
                // 🏷️ tabs: Tab widget list
                // 🔹 Default: required
                // 📋 All Options: List<Widget>
                tabs: const [
                  Tab(icon: Icon(Icons.home), text: "Home"),
                  Tab(icon: Icon(Icons.person), text: "Profile"),
                  Tab(icon: Icon(Icons.settings), text: "Settings"),
                ],

                // 🏷️ controller: tab controller (null হলে DefaultTabController থেকে নেয়)
                // 🔹 Default: null
                // 📋 All Options: TabController?
                controller: null,

                // 🏷️ isScrollable: scrollable কিনা
                // 🔹 Default: false
                // 📋 All Options: true, false
                isScrollable: false,

                // 🏷️ indicatorColor: indicator-এর color
                // 🔹 Default: null (theme থেকে)
                // 📋 All Options: Color?
                indicatorColor: Colors.deepPurple,

                // 🏷️ indicatorWeight: indicator-এর thickness
                // 🔹 Default: 2.0
                // 📋 All Options: double
                indicatorWeight: 3.0,

                // 🏷️ indicatorPadding: indicator-এর padding
                // 🔹 Default: EdgeInsets.zero
                // 📋 All Options: EdgeInsetsGeometry
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 8),

                // 🏷️ indicator: custom indicator decoration
                // 🔹 Default: null
                // 📋 All Options: Decoration?
                indicator: null,

                // 🏷️ indicatorSize: indicator size mode
                // 🔹 Default: TabBarIndicatorSize.tab
                // 📋 All Options: TabBarIndicatorSize.tab, TabBarIndicatorSize.label
                indicatorSize: TabBarIndicatorSize.tab,

                // 🏷️ labelColor: selected tab label color
                // 🔹 Default: null
                // 📋 All Options: Color?
                labelColor: Colors.deepPurple,

                // 🏷️ unselectedLabelColor: unselected tab color
                // 🔹 Default: null
                // 📋 All Options: Color?
                unselectedLabelColor: Colors.grey,

                // 🏷️ labelStyle: selected label style
                // 🔹 Default: null
                // 📋 All Options: TextStyle?
                labelStyle: const TextStyle(fontWeight: FontWeight.bold),

                // 🏷️ unselectedLabelStyle: unselected label style
                // 🔹 Default: null
                // 📋 All Options: TextStyle?
                unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),

                // 🏷️ labelPadding: প্রতিটি tab-এর padding
                // 🔹 Default: null
                // 📋 All Options: EdgeInsetsGeometry?
                labelPadding: const EdgeInsets.symmetric(horizontal: 16),

                // 🏷️ mouseCursor: mouse cursor
                // 🔹 Default: null
                // 📋 All Options: MouseCursor?
                mouseCursor: null,

                // 🏷️ enableFeedback: tap feedback
                // 🔹 Default: null
                // 📋 All Options: bool?
                enableFeedback: true,

                // 🏷️ onTap: tab tap callback
                // 🔹 Default: null
                // 📋 All Options: ValueChanged<int>?
                onTap: (index) {},

                // 🏷️ splashFactory: splash effect factory
                // 🔹 Default: null
                // 📋 All Options: InteractiveInkFeatureFactory?
                splashFactory: null,

                // 🏷️ indicatorAnimation: indicator animation type
                // 🔹 Default: TabIndicatorAnimation.normal
                // 📋 All Options: TabIndicatorAnimation.normal, TabIndicatorAnimation.decelerate, TabIndicatorAnimation.elastic
                indicatorAnimation: TabIndicatorAnimation.linear,

                // 🏷️ dividerColor: tab bar divider color
                // 🔹 Default: null
                // 📋 All Options: Color?
                dividerColor: Colors.transparent,
              ),
              const Expanded(
                child: TabBarView(
                  children: [
                    Center(child: Text("Home")),
                    Center(child: Text("Profile")),
                    Center(child: Text("Settings")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TabBar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ DefaultTabController ➔ Column ➔ [ 🎯 TabBar ]

📌 TabBar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এক সারি tab button তৈরি করা যেখানে ক্লিক করলে TabBarView-এর
     সংশ্লিষ্ট content দেখায়। indicator দিয়ে selected tab বোঝায়।

2. প্যারামিটার ম্যাপিং:
   - tabs, controller, isScrollable, indicatorColor, indicatorWeight, indicatorPadding,
     indicator, indicatorSize, labelColor, unselectedLabelColor, labelStyle,
     unselectedLabelStyle, labelPadding, mouseCursor, enableFeedback, onTap,
     splashFactory, indicatorAnimation, dividerColor

================================================================================
Section 3: TabBar – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
TabBar({
  Key? key,
  required List<Widget> tabs,
  TabController? controller,
  bool isScrollable = false,
  Color? indicatorColor,
  double indicatorWeight = 2.0,
  EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
  Decoration? indicator,
  TabBarIndicatorSize indicatorSize = TabBarIndicatorSize.tab,
  Color? labelColor,
  Color? unselectedLabelColor,
  TextStyle? labelStyle,
  TextStyle? unselectedLabelStyle,
  EdgeInsetsGeometry? labelPadding,
  MouseCursor? mouseCursor,
  bool? enableFeedback,
  ValueChanged<int>? onTap,
  InteractiveInkFeatureFactory? splashFactory,
  TabIndicatorAnimation indicatorAnimation = TabIndicatorAnimation.normal,
  Color? dividerColor,
})

Section 4: TabController – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
TabController({
  required int length,
  required TickerProvider vsync,
  int initialIndex = 0,
  Duration animationDuration = const Duration(milliseconds: 300),
})
TabController.length, .index, .indexIsChanging, .previousIndex, .offset,
.animateTo(index), .addListener(), .removeListener(), .dispose()

Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
Snippets:
  TabBar(
    isScrollable: true,
    tabs: [Tab(text: "A"), Tab(text: "B")],
  )

Related widgets: Tab, TabBarView, DefaultTabController, TabController

Practice tasks:
  1. Scrollable TabBar তৈরি করুন।
  2. indicatorSize.label ব্যবহার করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: TabBar)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 TabBar ]

📌 TabBar-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - TabBar কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `length`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `initialIndex`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `tabs`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `icon`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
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
   - TabBar-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. TABBAR – API / CONFIGURATION REFERENCE
================================================================================

TabBar:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. length: এই ফাইলে ব্যবহৃত named argument
  // 6. initialIndex: এই ফাইলে ব্যবহৃত named argument
  // 7. tabs: এই ফাইলে ব্যবহৃত named argument
  // 8. Default: এই ফাইলে ব্যবহৃত named argument
  // 9. Options: এই ফাইলে ব্যবহৃত named argument
  // 10. icon: এই ফাইলে ব্যবহৃত named argument
  // 11. text: এই ফাইলে ব্যবহৃত named argument
  // 12. controller: এই ফাইলে ব্যবহৃত named argument
  // 13. isScrollable: এই ফাইলে ব্যবহৃত named argument
  // 14. indicatorColor: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – DEFAULTTABCONTROLLER
================================================================================

DefaultTabController:
  // এই ফাইলে শনাক্ত companion/configuration type: DefaultTabController
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `TabBar`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, length` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - TabBar, DefaultTabController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে TabBar-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
