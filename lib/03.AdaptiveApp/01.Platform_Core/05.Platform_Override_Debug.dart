import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Platform Override Debug')),
        body: Center(
          child: Theme(
            data: Theme.of(context).copyWith(platform: TargetPlatform.android),
            child: Builder(
              builder: (context) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Theme Platform: ${Theme.of(context).platform}'),
                    Text('Default Platform: $defaultTargetPlatform'),
                  ],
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

এই উদাহরণে ThemeData.platform ব্যবহার করে একটি নির্দিষ্ট Theme subtree-এর
জন্য Android platform নির্ধারণ করা হয়েছে।

এখানে debugDefaultTargetPlatformOverride পরিবর্তন করা হয়নি।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. foundation.dart

   - Flutter foundation library import করে।
   - defaultTargetPlatform এবং TargetPlatform এখানে সংজ্ঞায়িত।

2. material.dart

   - Material Design widgets এবং ThemeData ব্যবহার করার জন্য।

3. MaterialApp

   - Material application তৈরি করে।

4. Theme.of(context)

   - বর্তমান context-এর ThemeData প্রদান করে।

5. copyWith()

   - বিদ্যমান ThemeData থেকে পরিবর্তিত ThemeData তৈরি করে।

6. platform: TargetPlatform.android

   - নতুন ThemeData-এর platform Android নির্ধারণ করে।

7. Theme

   - Child subtree-এর জন্য নতুন ThemeData সরবরাহ করে।

8. Builder

   - Theme-এর নিচে নতুন BuildContext তৈরি করে।
   - এই context দিয়ে পরিবর্তিত Theme access করা যায়।

9. defaultTargetPlatform

   - Flutter framework-এর default target platform প্রদান করে।
   - ThemeData.platform পরিবর্তন করলে এই value পরিবর্তিত হয় না।

================================================================================
03. LEARNING TOPIC – PLATFORM OVERRIDE DEBUG
================================================================================

Platform Override বলতে Flutter application-এর platform behavior পরীক্ষা
করার জন্য নির্দিষ্ট platform configuration ব্যবহার করাকে বোঝায়।

Flutter-এ platform-related behavior নিয়ন্ত্রণের দুটি গুরুত্বপূর্ণ উপায়:

1. ThemeData.platform
2. debugDefaultTargetPlatformOverride

A. ThemeData.platform

   - ThemeData-এর একটি property।
   - নির্দিষ্ট Theme subtree-এর platform নির্ধারণ করে।
   - Material এবং Cupertino widget-এর কিছু adaptive behavior প্রভাবিত করতে পারে।
   - পুরো Flutter application-এর defaultTargetPlatform পরিবর্তন করে না।

Example:

   Theme(
     data: Theme.of(context).copyWith(
       platform: TargetPlatform.iOS,
     ),
     child: const Text('iOS Theme Platform'),
   )

B. debugDefaultTargetPlatformOverride

   - Flutter foundation library-এর debug-only global override property।
   - Debugging এবং testing-এর সময় default target platform পরিবর্তন করতে ব্যবহৃত হয়।
   - Application-এর বিভিন্ন অংশে platform-dependent behavior পরীক্ষা করা যায়।
   - এটি production platform detection-এর বিকল্প নয়।

Example:

   debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

   // Perform platform-dependent tests.

   debugDefaultTargetPlatformOverride = null;

C. গুরুত্বপূর্ণ পার্থক্য

   ThemeData.platform:
     - Theme configuration-এর অংশ।
     - নির্দিষ্ট subtree-তে প্রভাব ফেলে।

   debugDefaultTargetPlatformOverride:
     - Global debug override।
     - defaultTargetPlatform-এর ফলাফল প্রভাবিত করে।

   defaultTargetPlatform:
     - Flutter framework-এর target platform getter।
     - বর্তমান default target platform প্রদান করে।

D. Important Notes

   - ThemeData.platform পরিবর্তন করলে dart:io Platform পরিবর্তিত হয় না।
   - debugDefaultTargetPlatformOverride শুধু debugging/testing-এর জন্য।
   - Global override ব্যবহার করলে test শেষে null করে reset করতে হবে।
   - ThemeData.platform এবং actual device operating system একই বিষয় নয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. ThemeData.platform

   Type:
     TargetPlatform?

   কাজ:
     - Theme-এর target platform নির্ধারণ করে।

   Example:

     ThemeData(
       platform: TargetPlatform.android,
     )

   অথবা:

     Theme.of(context).copyWith(
       platform: TargetPlatform.iOS,
     )

2. debugDefaultTargetPlatformOverride

   Library:
     package:flutter/foundation.dart

   Type:
     TargetPlatform?

   কাজ:
     - Debugging এবং testing-এর সময় default target platform override করে।

   Example:

     debugDefaultTargetPlatformOverride = TargetPlatform.android;

     debugDefaultTargetPlatformOverride = null;

3. defaultTargetPlatform

   Library:
     package:flutter/foundation.dart

   Type:
     TargetPlatform

   কাজ:
     - Flutter-এর default target platform প্রদান করে।

4. TargetPlatform

   Type:
     Enum

   Values:

     TargetPlatform.android
     TargetPlatform.fuchsia
     TargetPlatform.iOS
     TargetPlatform.linux
     TargetPlatform.macOS
     TargetPlatform.windows

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Theme

   - ThemeData সরবরাহ করে।
   - Theme.of(context) দিয়ে Theme access করা যায়।

2. ThemeData

   - Material Theme configuration class।
   - platform property ধারণ করে।

3. Theme.of(context)

   - নিকটবর্তী ThemeData প্রদান করে।

4. Theme.maybeOf(context)

   - Theme পাওয়া গেলে ThemeData প্রদান করে।
   - না থাকলে null প্রদান করে।

5. defaultTargetPlatform

   - Flutter framework-এর default target platform প্রদান করে।

6. debugDefaultTargetPlatformOverride

   - Debugging/testing-এর জন্য global platform override।

7. TargetPlatform

   - Flutter platform Enum।

8. kIsWeb

   - Application Web build কি না শনাক্ত করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Theme Platform Override

   Theme(
     data: Theme.of(context).copyWith(
       platform: TargetPlatform.iOS,
     ),
     child: const Text('iOS Platform Theme'),
   )

B. Read Theme Platform

   final platform = Theme.of(context).platform;

   print(platform);

C. Read Default Platform

   print(defaultTargetPlatform);

D. Debug Platform Override

   debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

   // Test platform-dependent behavior.

   debugDefaultTargetPlatformOverride = null;

E. Safe Testing Practice

   - Global override ব্যবহার করলে test শেষে reset করুন।
   - Test-এর মধ্যে exception হলেও reset নিশ্চিত করতে cleanup ব্যবহার করুন।
   - Production application-এ debug override ব্যবহার করবেন না।

F. Important Notes

   - ThemeData.platform এবং defaultTargetPlatform আলাদা।
   - ThemeData.platform একটি Theme-specific configuration।
   - debugDefaultTargetPlatformOverride একটি global debug override।
   - dart:io Platform actual operating system-এর তথ্য দেয়।
   - Platform override actual operating system পরিবর্তন করে না।

================================================================================
07. IMPORTANT RELATED CLASSES AND APIs
================================================================================

1. Theme
   - Theme configuration সরবরাহকারী Widget।

2. ThemeData
   - Material Theme configuration class।

3. TargetPlatform
   - Flutter platform Enum।

4. defaultTargetPlatform
   - Flutter target platform getter।

5. debugDefaultTargetPlatformOverride
   - Debug platform override property।

6. BuildContext
   - Widget tree-এর অবস্থান নির্দেশ করে।

7. Builder
   - নতুন BuildContext প্রদান করে।

8. kIsWeb
   - Web build detection constant।

================================================================================
08. PRACTICE TASKS
================================================================================

1. ThemeData.platform ব্যবহার করে Android platform নির্ধারণ করুন।
2. ThemeData.platform ব্যবহার করে iOS platform নির্ধারণ করুন।
3. Theme.of(context).platform দিয়ে platform দেখান।
4. defaultTargetPlatform-এর value দেখান।
5. ThemeData.platform এবং defaultTargetPlatform-এর পার্থক্য লিখুন।
6. debugDefaultTargetPlatformOverride ব্যবহার করে platform override করুন।
7. Override শেষে null করে reset করুন।
8. Theme subtree override এবং global debug override-এর পার্থক্য পরীক্ষা করুন।

================================================================================
*/
