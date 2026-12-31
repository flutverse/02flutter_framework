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
        appBar: AppBar(title: const Text('kIsWeb')),
        body: Center(
          child: Text(kIsWeb ? 'Web Build Detected' : 'Native Build Detected'),
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে kIsWeb ব্যবহার করে Application Web build কি না পরীক্ষা করা হয়েছে।

kIsWeb:
  - Web build হলে true প্রদান করে।
  - Web build না হলে false প্রদান করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. foundation.dart

   import 'package:flutter/foundation.dart';

   - Flutter-এর foundation library import করে।
   - kIsWeb এই library-তে সংজ্ঞায়িত।

2. main()

   - Dart application-এর entry point।
   - runApp() দিয়ে MyApp চালু করে।

3. MyApp

   - StatelessWidget থেকে তৈরি একটি custom Widget।

4. MaterialApp

   - Material Design application তৈরি করে।

5. Scaffold

   - একটি Material Design page structure প্রদান করে।

6. Center

   - Child widget-কে মাঝখানে রাখে।

7. kIsWeb

   - Web build হলে true।
   - অন্য build হলে false।

8. Conditional Expression

   kIsWeb ? 'Web Build Detected' : 'Native Build Detected'

   - kIsWeb true হলে প্রথম Text প্রদর্শিত হয়।
   - false হলে দ্বিতীয় Text প্রদর্শিত হয়।

================================================================================
03. LEARNING TOPIC – kIsWeb GUARD
================================================================================

kIsWeb হলো Flutter foundation library-এর একটি Boolean constant।

এটি ব্যবহার করে Application Web platform-এর জন্য build করা হয়েছে
কি না তা শনাক্ত করা যায়।

Declaration:

  const bool kIsWeb = bool.fromEnvironment('dart.library.js_util');

মূল বৈশিষ্ট্য:

1. এটি Widget নয়।
2. এটি Class নয়।
3. এটি Enum নয়।
4. এটি Boolean constant।
5. এটি compile-time platform detection-এর জন্য ব্যবহৃত হয়।
6. এটি runtime-এ পরিবর্তন করা যায় না।

Return Value:

  true
    - Application Web-এর জন্য build করা হয়েছে।

  false
    - Application Web-এর জন্য build করা হয়নি।

Important Difference:

kIsWeb:
  - Web build শনাক্ত করে।

defaultTargetPlatform:
  - Flutter framework-এর target platform শনাক্ত করে।
  - যেমন Android, iOS, Windows, Linux, macOS।

Platform.operatingSystem:
  - dart:io-এর মাধ্যমে native operating system শনাক্ত করে।
  - Web application-এ ব্যবহারযোগ্য নয়।

কখন kIsWeb ব্যবহার করবেন?

- Web-specific code চালানোর জন্য।
- Browser-specific behavior নিয়ন্ত্রণ করতে।
- Web এবং native implementation আলাদা করতে।
- Web-এর জন্য উপযুক্ত UI বা functionality নির্বাচন করতে।

Important Note:

kIsWeb শুধু Web build শনাক্ত করে।
এটি Chrome, Firefox বা অন্য Browser-এর নাম শনাক্ত করে না।

এটি Screen Size বা Device Type-ও শনাক্ত করে না।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. kIsWeb

   Library:

     package:flutter/foundation.dart

   Type:

     bool

   Value:

     true / false

   Usage:

     if (kIsWeb) {
       // Web-specific code
     } else {
       // Non-web code
     }

   বৈশিষ্ট্য:

     - Compile-time constant।
     - Read-only।
     - Web build শনাক্ত করে।

2. defaultTargetPlatform

   Library:

     package:flutter/foundation.dart

   Type:

     TargetPlatform

   Usage:

     defaultTargetPlatform == TargetPlatform.android

   কাজ:

     - Flutter-এর target platform প্রদান করে।

3. TargetPlatform

   Library:

     package:flutter/foundation.dart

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

1. kIsWeb

   - Web build শনাক্ত করে।

2. defaultTargetPlatform

   - Flutter target platform প্রদান করে।

3. TargetPlatform

   - Flutter-এর platform enum।

4. debugDefaultTargetPlatformOverride

   - Debugging এবং testing-এর সময় target platform override করতে ব্যবহৃত হয়।

5. Platform

   Library:

     dart:io

   Important Properties:

     Platform.isAndroid
     Platform.isIOS
     Platform.isLinux
     Platform.isMacOS
     Platform.isWindows
     Platform.operatingSystem

   Important:

     - dart:io Web application-এ সরাসরি ব্যবহার করা যায় না।
     - Web-compatible code-এর জন্য kIsWeb ব্যবহার করা যায়।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Condition

   if (kIsWeb) {
     print('Running on Web');
   } else {
     print('Running on Native');
   }

B. Conditional Expression

   final platformName = kIsWeb ? 'Web' : 'Native';

   print(platformName);

C. Platform Detection

   if (kIsWeb) {
     print('Web Build');
   } else if (defaultTargetPlatform == TargetPlatform.android) {
     print('Android');
   } else if (defaultTargetPlatform == TargetPlatform.iOS) {
     print('iOS');
   } else {
     print('Other Platform');
   }

D. kIsWeb এবং defaultTargetPlatform

   kIsWeb:
     - Application Web build কি না শনাক্ত করে।

   defaultTargetPlatform:
     - Flutter-এর target platform শনাক্ত করে।

   মনে রাখবেন:
     - Web application-এ defaultTargetPlatform-এর value browser বা
       Flutter configuration অনুযায়ী ভিন্ন হতে পারে।
     - Web শনাক্ত করার জন্য kIsWeb ব্যবহার করুন।

E. Important Notes

   - kIsWeb একটি constant, Widget নয়।
   - এটি পরিবর্তন করা যায় না।
   - এটি Browser-এর নাম শনাক্ত করে না।
   - এটি Responsive Design-এর বিকল্প নয়।
   - Web-compatible application তৈরি করতে dart:io import ব্যবহারে সতর্ক থাকুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND APIs
================================================================================

1. kIsWeb
   - Web build detection constant।

2. TargetPlatform
   - Platform Enum।

3. defaultTargetPlatform
   - Flutter target platform getter।

4. debugDefaultTargetPlatformOverride
   - Debug platform override property।

5. Platform
   - dart:io-এর operating system information class।

6. LayoutBuilder
   - Available layout constraints অনুযায়ী UI তৈরি করে।

7. MediaQuery
   - Screen এবং display-related information প্রদান করে।

================================================================================
08. PRACTICE TASKS
================================================================================

1. kIsWeb ব্যবহার করে Web এবং Native build শনাক্ত করুন।
2. Conditional Expression ব্যবহার করে platform message দেখান।
3. defaultTargetPlatform ব্যবহার করে Android ও iOS শনাক্ত করুন।
4. kIsWeb এবং defaultTargetPlatform-এর পার্থক্য লিখুন।
5. dart:io Platform-এর সঙ্গে kIsWeb-এর পার্থক্য বুঝুন।
6. Web এবং Native-এর জন্য আলাদা Text প্রদর্শন করুন।
7. Web এবং Native build-এ উদাহরণটি পরীক্ষা করুন।

================================================================================
*/
