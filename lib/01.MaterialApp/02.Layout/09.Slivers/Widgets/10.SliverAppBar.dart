// File: 10.SliverAppBar.dart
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
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                floating: false,
                pinned: true,
                snap: false,
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text('SliverAppBar'),
                  background: Image.network(
                    'https://picsum.photos/seed/sliver/800/400',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ListTile(title: Text('Item $index')),
                  childCount: 15,
                ),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
Section 2: LEARNING (Bengali + English)
================================================================================
উইজেট: SliverAppBar

1. উদ্দেশ্য (Purpose):
   - CustomScrollView-এ Material Design app bar যা collapse/expand করতে পারে।

2. প্রধান প্যারামিটার:
   - title: Widget? — app bar title।
   - leading/ actions: Widget? — leading/trailing actions।
   - flexibleSpace: Widget? — expanded area (FlexibleSpaceBar সাধারণ)।
   - expandedHeight: double? — expanded state height।
   - collapsedHeight: double? — collapsed state height।
   - pinned: bool — collapsed state-এ এসে থাকে।
   - floating: bool — user scroll up করলে.visible হবে।
   - snap: bool — floating + snap = snap to top/bottom।
   - backgroundColor/foregroundColor: Color? — colors।

3. Companion classes: FlexibleSpaceBar, CustomScrollView, SliverList।

4. State management: StatelessWidget (scroll state controller-এ)।
================================================================================
*/

/*
================================================================================
Section 3: PARAMETER DICTIONARY (Type / Default / Values)
================================================================================
title              : Widget?           | null        | any Widget
leading            : Widget?           | null        | any Widget
actions            : List<Widget>?     | null        | [IconButton, ...]
flexibleSpace      : Widget?           | null        | FlexibleSpaceBar
expandedHeight     : double?           | kToolbarHeight*2+ | any double
collapsedHeight    : double?           | kToolbarHeight | any double
pinned             : bool              | false       | true, false
floating           : bool              | false       | true, false
snap               : bool              | false       | true, false
backgroundColor    : Color?            | Theme       | Colors.blue, ...
foregroundColor    : Color?            | Theme       | Colors.white, ...
surfaceTintColor   : Color?            | null        | any Color
shadowColor        : Color?            | null        | any Color
elevation          : double?           | 4.0         | any double
scrolledUnderElevation : double?       | 1.0         | any double
shape              : ShapeBorder?      | null        | RoundedRectangleBorder
toolbarHeight      : double?           | kToolbarHeight | any double
leadingWidth       : double?           | 56.0        | any double
titleSpacing       : double?           | 16.0        | any double
toolbarTextStyle   : TextStyle?        | null        | TextStyle
titleTextStyle     : TextStyle?        | null        | TextStyle
systemOverlayStyle : SystemUiOverlayStyle?| null       | SystemUiOverlayStyle
forceElevated      : bool              | false       | true, false
primary            : bool              | true        | true, false
excludeHeaderSemantics : bool          | false       | true, false
automaticallyImplyLeading : bool       | true        | true, false
centerTitle        : bool?             | adaptive    | true, false
stretch            : bool              | false       | true, false
stretchTriggerOffset : double?         | 100.0       | any double
onStretchTrigger   : VoidCallback?     | null        | () => ...
key                : Key?              | null        | any Key
================================================================================
*/

/*
================================================================================
Section 4: COMPANION CLASSES
================================================================================
FlexibleSpaceBar, CustomScrollView, SliverList, SliverGrid, AppBar
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING
================================================================================
- pinned: true + floating: false = normal app bar (stays at top)।
- floating: true = scroll up করলে দেখাবে।
- snap: true + floating: true = snap to position।
- flexibleSpace: FlexibleSpaceBar দিয়ে parallax/background image।
- stretch: true + onStretchTrigger দিয়ে pull-to-refresh।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: SliverAppBar)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 SliverAppBar ]

📌 SliverAppBar-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - SliverAppBar কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `slivers`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `expandedHeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `floating`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `pinned`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `snap`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `flexibleSpace`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `background`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `https`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - SliverAppBar-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SLIVERAPPBAR – API / CONFIGURATION REFERENCE
================================================================================

SliverAppBar:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. slivers: এই ফাইলে ব্যবহৃত named argument
  // 4. expandedHeight: এই ফাইলে ব্যবহৃত named argument
  // 5. floating: এই ফাইলে ব্যবহৃত named argument
  // 6. pinned: এই ফাইলে ব্যবহৃত named argument
  // 7. snap: এই ফাইলে ব্যবহৃত named argument
  // 8. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 9. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 10. flexibleSpace: এই ফাইলে ব্যবহৃত named argument
  // 11. background: এই ফাইলে ব্যবহৃত named argument
  // 12. https: এই ফাইলে ব্যবহৃত named argument
  // 13. fit: এই ফাইলে ব্যবহৃত named argument
  // 14. delegate: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – SLIVERCHILDBUILDERDELEGATE
================================================================================

SliverChildBuilderDelegate:
  // এই ফাইলে শনাক্ত companion/configuration type: SliverChildBuilderDelegate
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `SliverAppBar`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, slivers, expandedHeight, floating` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - SliverAppBar, SliverChildBuilderDelegate, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে SliverAppBar-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
