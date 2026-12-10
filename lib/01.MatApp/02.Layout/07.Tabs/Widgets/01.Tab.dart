// File: 01.Tab.dart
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
          title: const Text('01.Tab Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: DefaultTabController(
          // 🏷️ length: tab-এর মোট সংখ্যা
          // 🔹 Default: required
          // 📋 All Options: int
          length: 2,
          child: Column(
            children: [
              TabBar(
                // 🏷️ tabs: Tab widget-এর list (🎯 এখানে Tab demo)
                // 🔹 Default: required
                // 📋 All Options: List<Widget>
                tabs: [
                  Tab(
                    // 🏷️ text: tab-এর label text
                    // 🔹 Default: null
                    // 📋 All Options: String?
                    text: "Home",

                    // 🏷️ icon: tab-এর icon widget
                    // 🔹 Default: null
                    // 📋 All Options: Widget?
                    icon: const Icon(Icons.home),

                    // 🏷️ iconMargin: icon ও text-এর মাঝখানের margin
                    // 🔹 Default: EdgeInsets.only(bottom: 8.0)
                    // 📋 All Options: EdgeInsetsGeometry
                    iconMargin: const EdgeInsets.only(bottom: 8),

                    // 🏷️ height: tab-এর height
                    // 🔹 Default: kTabHeight (48.0)
                    // 📋 All Options: double?
                    height: 56,

                    // 🏷️ child: text/icon-এর বদলে custom child
                    // 🔹 Default: null
                    // 📋 All Options: Widget?
                    child: null,
                  ),
                  const Tab(
                    icon: Icon(Icons.person),
                    text: "Profile",
                  ),
                ],
              ),
              const Expanded(
                child: TabBarView(
                  children: [
                    Center(child: Text("Home Tab")),
                    Center(child: Text("Profile Tab")),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Tab)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ DefaultTabController ➔ Column ➔ TabBar ➔ [ 🎯 Tab ]

📌 Tab-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TabBar-এর একটি label ও icon tab তৈরি করা। প্রতিটি Tab একটি করে tab-এর
     text, icon, height নির্ধারণ করে।

2. প্যারামিটার ম্যাপিং:
   - text, icon, iconMargin, height, child

================================================================================
Section 3: Tab – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
Tab({
  Key? key,
  String? text,
  Widget? icon,
  EdgeInsetsGeometry iconMargin = const EdgeInsets.only(bottom: 8.0),
  double? height,
  Widget? child,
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
  Tab(icon: Icon(Icons.home), text: "Home")
  Tab(child: Text("Custom Tab"))

Related widgets: TabBar, TabBarView, DefaultTabController, TabController

Practice tasks:
  1. Icon + text সহ 3টি Tab তৈরি করুন।
  2. height ও iconMargin পরিবর্তন করে দেখুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Tab)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Tab ]

📌 Tab-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Tab কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `length`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `tabs`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `icon`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `iconMargin`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `bottom`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Tab-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. TAB – API / CONFIGURATION REFERENCE
================================================================================

Tab:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. length: এই ফাইলে ব্যবহৃত named argument
  // 6. Default: এই ফাইলে ব্যবহৃত named argument
  // 7. Options: এই ফাইলে ব্যবহৃত named argument
  // 8. tabs: এই ফাইলে ব্যবহৃত named argument
  // 9. text: এই ফাইলে ব্যবহৃত named argument
  // 10. icon: এই ফাইলে ব্যবহৃত named argument
  // 11. iconMargin: এই ফাইলে ব্যবহৃত named argument
  // 12. bottom: এই ফাইলে ব্যবহৃত named argument
  // 13. height: এই ফাইলে ব্যবহৃত named argument
  // 14. Widget: এই ফাইলে ব্যবহৃত named argument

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
   - `Tab`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - Tab, DefaultTabController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Tab-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
