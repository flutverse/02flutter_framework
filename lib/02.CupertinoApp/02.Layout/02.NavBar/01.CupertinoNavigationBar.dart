// File: 01.CupertinoNavigationBar.dart
import 'package:flutter/cupertino.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        home: CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            leading: CupertinoNavigationBarBackButton(),
            middle: Text('Inbox'),
            trailing: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: _showAddMessage,
              child: Icon(CupertinoIcons.plus),
            ),
            backgroundColor: CupertinoColors.systemGroupedBackground,
            border: Border(
              bottom: BorderSide(
                color: CupertinoColors.separator,
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Text(
                'Navigation bar with leading, middle and trailing.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );

  static void _showAddMessage() {}
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoNavigationBar দিয়ে iOS-ধাঁচের navigation bar তৈরি করা হয়। উদাহরণে
leading, middle ও trailing অংশ, background এবং নিচের border দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp হলো Cupertino application-এর root।
2. CupertinoPageScaffold-এর navigationBar property-তে navigation bar বসে।
3. leading বাম পাশের widget; এখানে back button।
4. middle সাধারণত page title দেখায়।
5. trailing ডান পাশে action widget দেখায়।
6. backgroundColor ও border navigation bar-এর visual appearance নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINONAVIGATIONBAR
================================================================================
CupertinoNavigationBar হলো iOS-ধাঁচের top navigation bar। এটি সাধারণত
CupertinoPageScaffold-এর navigationBar property-তে ব্যবহার করা হয়।
leading, middle ও trailing প্রত্যেকটি Widget?; এগুলো navigation bar-এর
বিভিন্ন অংশে content বসায়। Action বাস্তবে কাজ করাতে onPressed callback-এ
প্রয়োজনীয় navigation বা state update লিখতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoNavigationBar-এর গুরুত্বপূর্ণ parameters:

- leading: Widget?; বাম পাশের content।
- middle: Widget?; সাধারণত মাঝের title।
- trailing: Widget?; ডান পাশের content।
- backgroundColor: Color?; navigation bar-এর background।
- brightness: Brightness?; bar-এর উপর system overlay-এর brightness নির্দেশ করে।
- border: Border?; navigation bar-এর নিচের border।
- automaticallyImplyLeading: bool; উপযুক্ত route context-এ leading back button
  স্বয়ংক্রিয়ভাবে দেখানো হবে কি না।
- transitionBetweenRoutes: bool; route transition-এর সময় bar transition করবে কি না।
- heroTag: Object; route transition-এর Hero identity।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoNavigationBarBackButton: Cupertino back button।
- CupertinoButton: Cupertino-styled action button।
- CupertinoPageScaffold: navigation bar ও page content-এর কাঠামো।
- ObstructingPreferredSizeWidget: navigation bar-এর preferred size ও
  content-এর উপর obstruction সম্পর্কিত interface।
- Navigator: route navigation পরিচালনা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- leading-এ back button-এর বদলে menu icon বসান।
- middle-এ Text ছাড়াও logo বা অন্য widget ব্যবহার করে দেখুন।
- trailing-এ একাধিক action প্রয়োজন হলে Row ব্যবহার করে layout পরীক্ষা করুন।
- long title দিলে ছোট screen-এ overflow হয় কি না পরীক্ষা করুন।
- onPressed callback-এ বাস্তব কাজ না থাকলে button-কে decorative demo হিসেবেই রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoNavigationBar
- CupertinoNavigationBarBackButton
- CupertinoButton
- CupertinoPageScaffold
- ObstructingPreferredSizeWidget
- Navigator
- CupertinoPageRoute

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. leading, middle ও trailing-এর content পরিবর্তন করুন।
2. backgroundColor এবং border পরিবর্তন করে visual result দেখুন।
3. trailing button দিয়ে একটি CupertinoAlertDialog খুলুন।
4. Navigator দিয়ে আগের page-এ ফিরে যাওয়ার ব্যবস্থা করুন।
5. ছোট screen-এ দীর্ঘ title-এর layout পরীক্ষা করুন।
================================================================================
*/