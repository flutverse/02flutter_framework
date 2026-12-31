// File: 01.CupertinoScrollbar.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: ScrollbarPage(),
      );
}

class ScrollbarPage extends StatefulWidget {
  const ScrollbarPage({super.key});

  @override
  State<ScrollbarPage> createState() => _ScrollbarPageState();
}

class _ScrollbarPageState extends State<ScrollbarPage> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoScrollbar'),
        ),
        child: SafeArea(
          child: CupertinoScrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            thickness: 6,
            radius: const Radius.circular(8),
            child: ListView.builder(
              controller: _scrollController,
              itemCount: 30,
              itemBuilder: (context, index) => Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: CupertinoColors.secondarySystemGroupedBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('Scroll item ${index + 1}'),
              ),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoScrollbar scrollable content-এর পাশে iOS-style scrollbar thumb দেখায়।
Scrollbar ও ListView-তে একই ScrollController দেওয়া হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ScrollController initState-এ তৈরি করা হয়েছে।
2. একই controller CupertinoScrollbar ও ListView-তে যুক্ত।
3. thumbVisibility: true scrollbar thumb দৃশ্যমান রাখে।
4. thickness ও radius scrollbar-এর চেহারা নির্ধারণ করে।
5. dispose-এ controller release করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSCROLLBAR
================================================================================
CupertinoScrollbar একটি scrollable child-এর scroll position দৃশ্যমান করে এবং
thumb drag করে content scroll করার সুযোগ দেয়। controller ব্যবহার করলে সেটি
scrollable child এবং scrollbar—দুই জায়গায় একই হতে হবে। Controller-এর lifecycle
সঠিকভাবে পরিচালনা করা জরুরি।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; scrollable content (required)।
- controller: ScrollController?; child-এর scroll controller।
- thumbVisibility: bool?; scrollbar thumb দৃশ্যমান থাকবে কি না।
- thickness: double; scrollbar-এর প্রস্থ।
- radius: Radius; thumb-এর corner radius।
- notificationPredicate: ScrollNotificationPredicate; কোন notification
  scrollbar গ্রহণ করবে তা নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ScrollController: scroll position নিয়ন্ত্রণ করে।
- ScrollPosition: scrollable-এর বর্তমান position।
- ScrollNotification: scroll event সম্পর্কে notification।
- ListView: scrollable list widget।
- Scrollbar: Material-style scrollbar।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- thumbVisibility false করে পার্থক্য দেখুন।
- thickness ও radius পরিবর্তন করুন।
- mouse বা touch দিয়ে thumb drag করে scroll করুন।
- nested scrollable থাকলে notificationPredicate-এর ভূমিকা শিখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoScrollbar
- ScrollController
- ScrollPosition
- ScrollNotification
- ListView
- CustomScrollView
- Scrollbar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. ListView-এর item সংখ্যা বাড়ান।
2. thumbVisibility true ও false তুলনা করুন।
3. ScrollController দিয়ে scroll position print বা display করুন।
4. nested scrollable-এর জন্য notificationPredicate পরীক্ষা করুন।
================================================================================
*/