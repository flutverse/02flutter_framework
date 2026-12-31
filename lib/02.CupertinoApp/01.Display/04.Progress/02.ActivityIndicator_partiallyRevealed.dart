// File: 02.ActivityIndicator_partiallyRevealed.dart
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Partially Revealed Indicator'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          body: const Center(
            child: CupertinoActivityIndicator.partiallyRevealed(
              color: CupertinoColors.systemOrange,
              radius: 20,
              progress: 0.45,
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoActivityIndicator.partiallyRevealed constructor indicator-এর নির্দিষ্ট
অংশ দেখায়। এটি নিজে ঘূর্ণায়মান loading animation নয়; progress অনুযায়ী tick
বা অংশ দৃশ্যমান হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. cupertino.dart থেকে CupertinoActivityIndicator নেওয়া হয়েছে।
2. partiallyRevealed named constructor ব্যবহার করা হয়েছে।
3. color indicator-এর রং নির্ধারণ করে।
4. radius indicator-এর অর্ধ-ব্যাস নির্ধারণ করে।
5. progress 0.0 থেকে 1.0 পর্যন্ত দৃশ্যমান অংশের অনুপাত নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – PARTIALLY REVEALED INDICATOR
================================================================================
এই constructor আংশিকভাবে প্রকাশিত Cupertino activity indicator তৈরি করে।
Refresh gesture বা কোনো ধাপভিত্তিক অগ্রগতির visual hint হিসেবে এটি কাজে লাগতে পারে।
progress = 0.0 হলে কোনো অংশ প্রকাশিত হয় না এবং progress = 1.0 হলে সম্পূর্ণ
indicator প্রকাশিত হয়। মাঝের মান আংশিক অংশ দেখায়।
এটি সাধারণ progress bar-এর বিকল্প নয় এবং নিজে কোনো কাজের অগ্রগতি গণনা করে না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoActivityIndicator.partiallyRevealed-এর গুরুত্বপূর্ণ parameters:

- key: Widget identity-এর জন্য ঐচ্ছিক Key।
- radius: double; indicator-এর অর্ধ-ব্যাস। Default: 10.0।
- color: Color?; indicator-এর রং।
- progress: double; 0.0 থেকে 1.0-এর মধ্যে প্রকাশের অনুপাত। Default: 1.0।

উদাহরণ:
CupertinoActivityIndicator.partiallyRevealed(
  radius: 16,
  color: CupertinoColors.activeBlue,
  progress: 0.6,
)

progress-এর মান 0.0–1.0 সীমার মধ্যে রাখুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoColors: Cupertino interface-এর predefined color।
- Center: indicator-কে মাঝখানে রাখে।
- SizedBox: layout size নির্ধারণে সাহায্য করে।
- RefreshIndicator: Material refresh interaction-এর widget; আলাদা API।
- CupertinoSliverRefreshControl: Cupertino scrolling refresh interaction-এর API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- progress 0.0, 0.25, 0.5, 0.75 ও 1.0 দিয়ে তুলনা করুন।
- radius এবং color আলাদাভাবে পরিবর্তন করুন।
- drag বা refresh gesture-এর progress-এর সঙ্গে মানটি যুক্ত করার ধারণা অনুশীলন করুন।
- মনে রাখুন: progress value parent state থেকে সরবরাহ করতে হবে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoActivityIndicator
- CupertinoColors
- Center
- SizedBox
- CupertinoSliverRefreshControl
- RefreshIndicator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. পাঁচটি ভিন্ন progress value দিয়ে indicator-এর চেহারা তুলনা করুন।
2. progress-কে StatefulWidget-এর Slider-এর সঙ্গে যুক্ত করুন।
3. progress 0.0 এবং 1.0 অবস্থার UI পর্যবেক্ষণ করুন।
4. একটি refresh-style demo-তে আংশিক indicator ব্যবহার করুন।
================================================================================
*/