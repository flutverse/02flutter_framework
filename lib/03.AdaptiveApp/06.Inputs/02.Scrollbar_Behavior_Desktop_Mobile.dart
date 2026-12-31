import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: const ScrollbarBehaviorPage(),
    );
  }
}

class ScrollbarBehaviorPage extends StatelessWidget {
  const ScrollbarBehaviorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = {
      TargetPlatform.windows,
      TargetPlatform.macOS,
      TargetPlatform.linux,
    }.contains(defaultTargetPlatform);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scrollbar Behavior'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 500,
          child: Scrollbar(
            thumbVisibility: isDesktop,
            trackVisibility: isDesktop,
            thickness: isDesktop ? 8 : 4,
            radius: const Radius.circular(8),
            interactive: isDesktop,
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('Item ${index + 1}'),
                  subtitle: const Text('Scrollbar behavior example'),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে:
- Desktop platform-এ Scrollbar সবসময় দৃশ্যমান থাকে।
- Desktop platform-এ Scrollbar track দৃশ্যমান থাকে।
- Desktop platform-এ Scrollbar mouse দিয়ে drag করা যায়।
- Mobile platform-এ Scrollbar প্রয়োজন অনুযায়ী দেখা যায়।
- ListView.builder দিয়ে scrollable list তৈরি করা হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. Import

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

- foundation.dart থেকে defaultTargetPlatform ব্যবহার করা হয়েছে।
- material.dart থেকে Material UI এবং Scrollbar API ব্যবহার করা হয়েছে।

2. Platform Detection

final isDesktop = {
  TargetPlatform.windows,
  TargetPlatform.macOS,
  TargetPlatform.linux,
}.contains(defaultTargetPlatform);

- defaultTargetPlatform বর্তমান Flutter target platform নির্দেশ করে।
- Windows, macOS এবং Linux-কে Desktop হিসেবে চিহ্নিত করা হয়েছে।
- Android ও iOS এই Desktop তালিকায় নেই।

3. Scrollbar

Scrollbar(
  thumbVisibility: isDesktop,
  trackVisibility: isDesktop,
  thickness: isDesktop ? 8 : 4,
  radius: const Radius.circular(8),
  interactive: isDesktop,
)

- thumbVisibility: Desktop-এ scrollbar thumb সবসময় দেখায়।
- trackVisibility: Desktop-এ scrollbar track দেখায়।
- thickness: scrollbar-এর পুরুত্ব নির্ধারণ করে।
- radius: scrollbar-এর কোণ গোল করে।
- interactive: Desktop-এ scrollbar thumb mouse দিয়ে drag করতে দেয়।

4. ListView.builder

ListView.builder(
  itemCount: 30,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text('Item ${index + 1}'),
    );
  },
)

- itemCount মোট item সংখ্যা নির্ধারণ করে।
- itemBuilder প্রয়োজন অনুযায়ী item তৈরি করে।
- ListView.builder বড় list-এর জন্য কার্যকর, কারণ সব item একসঙ্গে তৈরি করে না।

================================================================================
03. LEARNING TOPIC – SCROLLBAR BEHAVIOR DESKTOP MOBILE
================================================================================

Scrollbar কী?

Scrollbar হলো একটি visual indicator, যা scrollable content-এর বর্তমান অবস্থান
এবং মোট content-এর তুলনায় কতটুকু অংশ দেখা যাচ্ছে তা বুঝতে সাহায্য করে।

প্রধানত দুটি অংশ থাকে:

1. Thumb:
   - Scrollbar-এর যে অংশটি drag করা যায়।
   - Content-এর বর্তমান scroll position নির্দেশ করে।

2. Track:
   - Thumb যে পথ বরাবর চলাচল করে।
   - Scrollable area-এর দৈর্ঘ্য নির্দেশ করে।

Desktop Behavior:
- Mouse ব্যবহার করে scrollbar drag করা যায়।
- Scrollbar সবসময় দৃশ্যমান রাখা যায়।
- Track দৃশ্যমান রাখা যায়।
- Mouse wheel দিয়েও scroll করা যায়।

Mobile Behavior:
- সাধারণত finger swipe দিয়ে content scroll করা হয়।
- Scrollbar প্রয়োজন অনুযায়ী সাময়িকভাবে দেখা যায়।
- thumbVisibility false থাকলে scrollbar সবসময় দেখানো হয় না।

গুরুত্বপূর্ণ:
- Flutter-এর Scrollbar নিজে scrollable content তৈরি করে না।
- এটি ListView, SingleChildScrollView বা অন্য Scrollable widget-এর সঙ্গে কাজ করে।
- Scrollbar-এর child অবশ্যই scrollable হতে হবে।

================================================================================
04. MAIN API REFERENCE
================================================================================

Scrollbar

Purpose:
  Scrollable content-এর জন্য visual scroll indicator তৈরি করে।

Constructor:

Scrollbar({
  Key? key,
  ScrollController? controller,
  bool? thumbVisibility,
  bool? trackVisibility,
  double? thickness,
  Radius? radius,
  bool? interactive,
  ScrollbarOrientation? scrollbarOrientation,
  Widget? child,
  ...
})

প্রধান Properties:

1. controller
   - ScrollController নির্ধারণ করে।
   - Scrollbar এবং child Scrollable-এর scroll position নিয়ন্ত্রণে ব্যবহৃত হয়।

2. thumbVisibility
   - Scrollbar thumb সবসময় দৃশ্যমান থাকবে কি না নির্ধারণ করে।
   - true হলে সবসময় দৃশ্যমান।
   - false হলে সাধারণত scrolling-এর সময় দেখা যায়।

3. trackVisibility
   - Scrollbar-এর track দৃশ্যমান থাকবে কি না নির্ধারণ করে।

4. thickness
   - Scrollbar-এর পুরুত্ব নির্ধারণ করে।

5. radius
   - Scrollbar-এর thumb-এর কোণ গোল করে।

6. interactive
   - Scrollbar thumb mouse বা pointer দিয়ে drag করা যাবে কি না নির্ধারণ করে।

7. scrollbarOrientation
   - Scrollbar কোন পাশে থাকবে তা নির্ধারণ করে।

8. child
   - Scrollbar-এর অধীনে থাকা scrollable widget।

================================================================================
05. RELATED API REFERENCE
================================================================================

A. ScrollController

Purpose:
  Scrollable widget-এর scroll position নিয়ন্ত্রণ করে।

প্রধান Members:
  - initialScrollOffset
  - keepScrollOffset
  - offset
  - position
  - hasClients
  - jumpTo()
  - animateTo()
  - dispose()

B. ScrollbarOrientation

Scrollbar-এর অবস্থান নির্ধারণের Enum।

Values:
  - left
  - right
  - top
  - bottom

C. ScrollBehavior

Purpose:
  Scrollable widget-এর platform-specific scrolling behavior কনফিগার করে।

প্রধান Methods:
  - buildScrollbar()
  - buildOverscrollIndicator()
  - getScrollPhysics()

D. ScrollConfiguration

Purpose:
  নির্দিষ্ট widget subtree-এর scrolling behavior কনফিগার করে।

E. Scrollable

Purpose:
  Flutter-এর low-level scrolling infrastructure।

F. ListView

Purpose:
  Scrollable list তৈরি করে।

প্রধান Constructors:
  - ListView()
  - ListView.builder()
  - ListView.separated()
  - ListView.custom()

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Always Visible Scrollbar

Scrollbar(
  thumbVisibility: true,
  child: ListView(...),
)

B. Hidden Track

Scrollbar(
  thumbVisibility: true,
  trackVisibility: false,
  child: ListView(...),
)

C. Custom Thickness

Scrollbar(
  thickness: 10,
  child: ListView(...),
)

D. Custom Radius

Scrollbar(
  radius: const Radius.circular(12),
  child: ListView(...),
)

E. Interactive Scrollbar

Scrollbar(
  interactive: true,
  child: ListView(...),
)

F. Shared ScrollController

যখন Scrollbar এবং ListView-কে একই scroll position ব্যবহার করতে হয়,
তখন একই ScrollController দুটিতে প্রদান করা যায়।

final controller = ScrollController();

Scrollbar(
  controller: controller,
  child: ListView(
    controller: controller,
    children: const [
      ListTile(title: Text('Item 1')),
      ListTile(title: Text('Item 2')),
    ],
  ),
)

StatefulWidget-এর ক্ষেত্রে controller তৈরি করলে dispose() করতে হবে।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Scrollbar
2. ScrollController
3. ScrollBehavior
4. ScrollConfiguration
5. Scrollable
6. ScrollPosition
7. ScrollPhysics
8. ScrollView
9. ListView
10. GridView
11. SingleChildScrollView
12. CustomScrollView
13. NotificationListener
14. ScrollNotification

================================================================================
08. PRACTICE TASKS
================================================================================

1. Desktop এবং Mobile platform-এ উদাহরণটি পরীক্ষা করুন।
2. thumbVisibility true এবং false করে পার্থক্য দেখুন।
3. trackVisibility পরিবর্তন করে পরীক্ষা করুন।
4. thickness পরিবর্তন করে scrollbar-এর আকার দেখুন।
5. radius পরিবর্তন করে scrollbar-এর shape দেখুন।
6. interactive true এবং false করে পরীক্ষা করুন।
7. ListView-এর পরিবর্তে GridView ব্যবহার করুন।
8. ScrollController ব্যবহার করে jumpTo() পরীক্ষা করুন।
9. animateTo() দিয়ে নির্দিষ্ট scroll position-এ যান।
10. একটি দীর্ঘ list তৈরি করে Desktop ও Mobile scrolling behavior তুলনা করুন।

================================================================================
*/
