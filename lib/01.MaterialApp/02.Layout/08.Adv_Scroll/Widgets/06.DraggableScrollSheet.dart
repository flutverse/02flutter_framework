// File: 06.DraggableScrollSheet.dart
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
    home: const DraggableScrollSheetDemo(),
  );
}

class DraggableScrollSheetDemo extends StatelessWidget {
  const DraggableScrollSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('06.DraggableScrollSheet Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          // Background content
          Container(
            color: Colors.deepPurple.shade50,
            child: const Center(
              child: Text('Background content', style: TextStyle(fontSize: 18)),
            ),
          ),
          // Draggable sheet
          DraggableScrollableSheet(
            initialChildSize: 0.3,
            minChildSize: 0.15,
            maxChildSize: 0.9,
            snap: true,
            snapSizes: const [0.3, 0.6, 0.9],
            expand: true,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: 30,
                  itemBuilder: (context, index) => ListTile(
                    leading: const Icon(Icons.drag_handle),
                    title: Text('Sheet Item ${index + 1}'),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DraggableScrollableSheet)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Stack ➔ [ Background + 🎯 DraggableScrollableSheet ] ➔ builder ➔ ListView

📌 DraggableScrollableSheet-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একটি scrollable sheet যা ব্যবহারকারী drag করে ছোট/বড় করতে পারে (bottom sheet style)।
   - initialChildSize, minChildSize, maxChildSize (0.0–1.0, fraction of parent) দিয়ে size control।
   - builder callback-এ ScrollController provide করে যা inner scrollable-এ ব্যবহার করতে হবে।
   - Snap points support করে — drag করলে nearest snap size-এ settle হয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - initialChildSize: 0.3 → শুরুতে parent-এর 30% height নেবে।
   - minChildSize: 0.15 → সর্বনিম্ন 15% (এর কম করা যাবে না)।
   - maxChildSize: 0.9 → সর্বোচ্চ 90%।
   - snap: true → drag শেষে nearest snapSizes-এ settle।
   - snapSizes: [0.3, 0.6, 0.9] → snap points।
   - expand: true → child পুরো available width নেবে।
   - shouldCloseOnMinExtent: true → min extent-এ পৌঁছালে close (default false)।
   - builder: (context, scrollController) → widget build করে; scrollController inner ListView-এ দিতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Drag-to-resize with smooth animation।
   - Snap to predefined sizes।
   - Scrollable content inside sheet।
   - Programmatic control via DraggableScrollableController (newer) / ScrollController।

4. Child Relationship:
   - builder callback-এ return করা widget-এ ScrollController অবশ্যই use করতে হবে (inner scrollable-এ)।
   - Parent must be Stack or similar (sheet floats over content)।

5. State Management:
   - DraggableScrollableSheet নিজে stateful।
   - DraggableScrollableController (Flutter 3.x) দিয়ে programmatic size control (animateTo, jumpTo)।

6. গুরুত্বপূর্ণ বিষয়:
   - inner scrollable-এ scrollController না দিলে drag conflict হবে।
   - minChildSize < initialChildSize < maxChildSize হতে হবে।
   - snapSizes অবশ্যই min..max range-এর মধ্যে হতে হবে।
   - shouldCloseOnMinExtent true হলে sheet dismiss হতে পারে।
================================================================================
*/

/*
================================================================================
DRAGGABLESCROLLABLESHEET – ALL CONSTRUCTOR PARAMETERS WITH DEFAULT VALUES
================================================================================
DraggableScrollableSheet({
  Key? key,
  double initialChildSize = 0.5,
  double minChildSize = 0.25,
  double maxChildSize = 1.0,
  bool expand = true,
  bool snap = false,
  List<double>? snapSizes,
  bool shouldCloseOnMinExtent = false,
  DraggableScrollableController? controller,
  required Widget Function(BuildContext context, ScrollController scrollController) builder,
})
================================================================================
*/

/*
================================================================================
DRAGGABLESCROLLABLECONTROLLER – ALL MAIN PROPERTIES / METHODS WITH DEFAULT VALUES
================================================================================
DraggableScrollableController (extends ChangeNotifier)

Main properties / methods:
  - size: double (current size, 0.0–1.0)
  - isAttached: bool
  - addListener(VoidCallback)
  - removeListener(VoidCallback)
  - animateTo(double size, {required Duration duration, required Curve curve})
  - jumpTo(double size)
  - reset()  // reset to initial size
  - dispose()

ScrollController (inner, provided by builder):
  - offset, position, hasClients
  - jumpTo / animateTo / dispose

Related enums / types:
  - DraggableScrollableNotification (extent, minExtent, maxExtent, initialExtent)
  - DraggableScrollableActuator (of(context)) for programmatic control
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Basic sheet with snap:
   DraggableScrollableSheet(
     initialChildSize: 0.4,
     minChildSize: 0.2,
     maxChildSize: 0.8,
     snap: true,
     snapSizes: const [0.2, 0.5, 0.8],
     builder: (context, sc) => ListView(controller: sc, children: [...]),
   )

B. Programmatic control via controller:
   final ctrl = DraggableScrollableController();
   DraggableScrollableSheet(
     controller: ctrl,
     initialChildSize: 0.3,
     minChildSize: 0.1,
     maxChildSize: 0.9,
     builder: (context, sc) => ListView(controller: sc, children: [...]),
   );
   // later:
   ctrl.animateTo(0.9, duration: Duration(milliseconds: 300), curve: Curves.ease);

C. Listen to size changes:
   ctrl.addListener(() => print('size = ${ctrl.size}'));

D. shouldCloseOnMinExtent:
   DraggableScrollableSheet(
     minChildSize: 0.05,
     shouldCloseOnMinExtent: true,
     builder: (context, sc) => ...,
   )

📌 Related Widgets:
   - BottomSheet, showModalBottomSheet
   - SlidingUpPanel (third-party)
   - ListView, CustomScrollView
   - Stack, Positioned

📌 Practice Tasks:
   1. initial/min/max child size পরিবর্তন করে আচরণ দেখুন।
   2. snap: true ও snapSizes দিয়ে snap points তৈরি করুন।
   3. DraggableScrollableController দিয়ে programmatic animateTo করুন।
   4. shouldCloseOnMinExtent true দিয়ে sheet dismiss করুন।
   5. inner ListView-এ scrollController ব্যবহার না করলে কী হয় দেখুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: DraggableScrollSheet)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 DraggableScrollSheet ]

📌 DraggableScrollSheet-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - DraggableScrollSheet কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `useMaterial3`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `initialChildSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `minChildSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `maxChildSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `snap`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - DraggableScrollSheet-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. DRAGGABLESCROLLSHEET – API / CONFIGURATION REFERENCE
================================================================================

DraggableScrollSheet:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. useMaterial3: এই ফাইলে ব্যবহৃত named argument
  // 4. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. color: এই ফাইলে ব্যবহৃত named argument
  // 7. style: এই ফাইলে ব্যবহৃত named argument
  // 8. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 9. initialChildSize: এই ফাইলে ব্যবহৃত named argument
  // 10. minChildSize: এই ফাইলে ব্যবহৃত named argument
  // 11. maxChildSize: এই ফাইলে ব্যবহৃত named argument
  // 12. snap: এই ফাইলে ব্যবহৃত named argument
  // 13. snapSizes: এই ফাইলে ব্যবহৃত named argument
  // 14. expand: এই ফাইলে ব্যবহৃত named argument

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
   - `DraggableScrollSheet`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - DraggableScrollSheet, ThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে DraggableScrollSheet-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
