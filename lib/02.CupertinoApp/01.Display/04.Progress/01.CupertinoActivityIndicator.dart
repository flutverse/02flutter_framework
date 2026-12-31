// File: 01.CupertinoActivityIndicator.dart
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
            title: const Text('CupertinoActivityIndicator'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          body: const Center(
            child: CupertinoActivityIndicator(
              color: CupertinoColors.activeGreen,
              animating: true,
              radius: 18,
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে iOS-ধাঁচের ঘূর্ণায়মান loading indicator দেখানো হয়েছে।
- color: indicator-এর রং।
- animating: animation চালু বা বন্ধ করে।
- radius: indicator-এর অর্ধ-ব্যাস (logical pixels)।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoActivityIndicator ব্যবহার করতে cupertino.dart import করা হয়েছে।
2. MaterialApp ও Scaffold শুধু demo screen-এর কাঠামো দিয়েছে।
3. Center indicator-টিকে screen-এর মাঝখানে রেখেছে।
4. animating: true থাকলে indicator ঘুরতে থাকে; false হলে animation থামে।
5. radius বাড়ালে indicator বড় হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOACTIVITYINDICATOR
================================================================================
CupertinoActivityIndicator হলো Cupertino design-এর circular loading indicator।
কোনো asynchronous কাজ চলার সময় অপেক্ষার অবস্থা বোঝাতে এটি ব্যবহার করা হয়।
এটি child গ্রহণ করে না; নিজেই একটি ছোট visual widget।
এটি নিজে network request বা loading state পরিচালনা করে না। কাজের state অনুযায়ী
parent widget থেকে animating পরিবর্তন করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoActivityIndicator constructor-এর গুরুত্বপূর্ণ named parameters:

- key: Widget identity নির্ধারণে ব্যবহৃত Key।
- color: Color?; indicator-এর রং। null হলে Cupertino theme/platform-এর default রং।
- animating: bool; animation চলবে কি না। Default: true।
- radius: double; indicator-এর অর্ধ-ব্যাস। Default: 10.0।

উদাহরণ:
CupertinoActivityIndicator(
  animating: isLoading,
  radius: 12,
  color: CupertinoColors.activeBlue,
)

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoColors: Cupertino interface-এর predefined color।
- CupertinoTheme: Cupertino theme ও theme data।
- Center: child-কে মাঝখানে রাখে।
- SizedBox: নির্দিষ্ট layout size দিতে পারে।
- Padding: চারপাশে ফাঁকা জায়গা যোগ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- animating true ও false করে পার্থক্য দেখুন।
- radius 6, 10, 18 দিয়ে indicator-এর মাপ তুলনা করুন।
- color পরিবর্তন করে light ও dark background-এ contrast দেখুন।
- বাস্তব screen-এ loading state শেষ হলে indicator লুকিয়ে content দেখান।
- অপ্রয়োজনীয়ভাবে অনেক indicator একসঙ্গে animate করবেন না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoActivityIndicator
- CupertinoColors
- CupertinoTheme
- Center
- SizedBox
- Padding
- CircularProgressIndicator (Material design-এর সমতুল্য ধারণা)

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. indicator-এর radius 8, 14 ও 20 করে ফলাফল তুলনা করুন।
2. animating false করে animation থামান।
3. একটি StatefulWidget-এ button দিয়ে loading চালু/বন্ধ করুন।
4. loading চলাকালে content-এর পরিবর্তে indicator দেখানোর UI তৈরি করুন।
================================================================================
*/