import 'dart:io';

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
        appBar: AppBar(title: const Text('IO Platform Check')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Operating System: ${Platform.operatingSystem}'),
              Text('Android: ${Platform.isAndroid}'),
              Text('iOS: ${Platform.isIOS}'),
              Text('Linux: ${Platform.isLinux}'),
              Text('macOS: ${Platform.isMacOS}'),
              Text('Windows: ${Platform.isWindows}'),
            ],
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

এই উদাহরণে dart:io-এর Platform class ব্যবহার করে Native Operating System
শনাক্ত করা হয়েছে।

গুরুত্বপূর্ণ:
  - এই উদাহরণ Android, iOS, Windows, macOS এবং Linux-এর মতো Native platform-এর
    জন্য তৈরি।
  - Web application-এর জন্য dart:io Platform ব্যবহার করা যাবে না।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. import 'dart:io';

   - Dart-এর Input/Output library import করে।
   - Platform class এই library-তে সংজ্ঞায়িত।

2. import 'package:material_ui/material_ui.dart';

   - Flutter Material Design widgets ব্যবহার করার জন্য।

3. main()

   - Application-এর entry point।
   - runApp() দিয়ে MyApp চালু করে।

4. MyApp

   - StatelessWidget থেকে তৈরি custom Widget।

5. MaterialApp

   - Material Design application তৈরি করে।

6. Scaffold

   - Application page-এর basic structure প্রদান করে।

7. Center

   - Child widget-কে মাঝখানে রাখে।

8. Column

   - একাধিক child widget vertically সাজায়।

9. Platform.operatingSystem

   - বর্তমান Operating System-এর নাম String হিসেবে প্রদান করে।

10. Platform.isAndroid / isIOS / isLinux

   - সংশ্লিষ্ট Operating System শনাক্ত করে।
   - Boolean value প্রদান করে।

================================================================================
03. LEARNING TOPIC – IO PLATFORM CHECK
================================================================================

Platform হলো dart:io library-এর একটি class।

এর মাধ্যমে Dart application-এর Native Operating System এবং
কিছু operating-system-related information জানা যায়।

Platform class-এর ব্যবহার:

1. Operating System শনাক্ত করা।
2. OS-specific functionality নির্বাচন করা।
3. Native file system বা process-related কাজের উপযোগী logic নির্ধারণ করা।
4. Platform অনুযায়ী আলাদা implementation ব্যবহার করা।

Boolean Platform Properties:

  Platform.isAndroid
  Platform.isFuchsia
  Platform.isIOS
  Platform.isLinux
  Platform.isMacOS
  Platform.isWindows

প্রতিটি property Boolean value প্রদান করে।

Example:

  if (Platform.isAndroid) {
    print('Android Device');
  }

Operating System Name:

  Platform.operatingSystem

সম্ভাব্য values:

  android
  fuchsia
  ios
  linux
  macos
  windows

Platform এবং TargetPlatform-এর পার্থক্য:

Platform:
  - dart:io library-এর Class।
  - Native Operating System-এর তথ্য প্রদান করে।
  - Web-এ ব্যবহারযোগ্য নয়।

TargetPlatform:
  - Flutter foundation library-এর Enum।
  - Flutter UI-এর target platform নির্দেশ করে।
  - Material ও Cupertino adaptive behavior-এ ব্যবহৃত হয়।

kIsWeb এবং Platform:

  kIsWeb:
    - Application Web build কি না শনাক্ত করে।
    - package:flutter/foundation.dart

  Platform:
    - Native Operating System শনাক্ত করে।
    - dart:io

গুরুত্বপূর্ণ:
Web-compatible application-এ dart:io import করলে compile-time সমস্যা
হতে পারে। শুধু if (kIsWeb) দিয়ে Platform access ঘিরে রাখলেই সব ক্ষেত্রে
সমস্যার সমাধান হয় না। প্রয়োজনে conditional imports ব্যবহার করতে হয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Platform Class

   Library:

     dart:io

   Important Static Properties:

     Platform.operatingSystem
       - Operating System-এর নাম String হিসেবে প্রদান করে।

     Platform.operatingSystemVersion
       - Operating System version information প্রদান করে।

     Platform.isAndroid
       - Android হলে true।

     Platform.isFuchsia
       - Fuchsia হলে true।

     Platform.isIOS
       - iOS হলে true।

     Platform.isLinux
       - Linux হলে true।

     Platform.isMacOS
       - macOS হলে true।

     Platform.isWindows
       - Windows হলে true।

     Platform.numberOfProcessors
       - Available logical processor-এর সংখ্যা প্রদান করে।

     Platform.localHostname
       - Local machine-এর hostname প্রদান করে।

     Platform.pathSeparator
       - Operating System-এর path separator প্রদান করে।

     Platform.environment
       - Environment variables-এর Map প্রদান করে।

   Important Static Methods:

     Platform.environment
       - Environment variables access করার জন্য ব্যবহৃত property।

     Platform.executable
       - Current Dart executable-এর path প্রদান করে।

     Platform.resolvedExecutable
       - Resolved Dart executable-এর path প্রদান করে।

     Platform.script
       - Current script-এর URI প্রদান করে।

     Platform.version
       - Dart runtime version information প্রদান করে।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. kIsWeb

   Library:
     package:flutter/foundation.dart

   - Application Web build কি না শনাক্ত করে।

2. TargetPlatform

   Library:
     package:flutter/foundation.dart

   - Flutter target platform-এর Enum।

3. defaultTargetPlatform

   - Flutter-এর current target platform প্রদান করে।

4. debugDefaultTargetPlatformOverride

   - Debugging এবং testing-এর সময় Flutter target platform override করতে ব্যবহৃত।

5. Platform

   Library:
     dart:io

   - Native Operating System information প্রদান করে।

6. Conditional Imports

   - Platform অনুযায়ী আলাদা Dart implementation import করতে ব্যবহৃত হয়।
   - Web ও Native-এর জন্য আলাদা implementation তৈরিতে সহায়ক।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Operating System Name

   print(Platform.operatingSystem);

B. Android Check

   if (Platform.isAndroid) {
     print('Running on Android');
   }

C. Windows Check

   if (Platform.isWindows) {
     print('Running on Windows');
   }

D. Multiple Platform Check

   if (Platform.isAndroid || Platform.isIOS) {
     print('Running on Mobile');
   } else if (Platform.isWindows ||
       Platform.isLinux ||
       Platform.isMacOS) {
     print('Running on Desktop');
   }

E. Operating System Version

   print(Platform.operatingSystemVersion);

F. Important Notes

   - Platform হলো Class, Widget নয়।
   - Platform-এর অনেক তথ্য static property হিসেবে পাওয়া যায়।
   - Platform.isX Boolean value প্রদান করে।
   - Platform.operatingSystem String প্রদান করে।
   - dart:io Web-compatible নয়।
   - Flutter UI adaptation-এর জন্য TargetPlatform ব্যবহার করা যেতে পারে।
   - Responsive layout-এর জন্য MediaQuery বা LayoutBuilder ব্যবহার করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND APIs
================================================================================

1. Platform
   - dart:io Operating System information class।

2. TargetPlatform
   - Flutter platform Enum।

3. defaultTargetPlatform
   - Flutter target platform getter।

4. kIsWeb
   - Web build detection constant।

5. Directory
   - Directory-related file system operations।

6. File
   - File-related operations।

7. Process
   - External process execution এবং management।

8. FileSystemEntity
   - File system entity-এর base class।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Platform.operatingSystem ব্যবহার করে OS-এর নাম দেখান।
2. Platform.isAndroid ব্যবহার করে Android শনাক্ত করুন।
3. Platform.isWindows ব্যবহার করে Windows শনাক্ত করুন।
4. Android এবং iOS-কে Mobile হিসেবে শনাক্ত করুন।
5. Windows, Linux এবং macOS-কে Desktop হিসেবে শনাক্ত করুন।
6. Platform.operatingSystemVersion প্রদর্শন করুন।
7. Platform এবং TargetPlatform-এর পার্থক্য লিখুন।
8. kIsWeb এবং Platform-এর ব্যবহার তুলনা করুন।
9. Web-compatible application-এ dart:io ব্যবহারের সীমাবদ্ধতা ব্যাখ্যা করুন।

================================================================================
*/
