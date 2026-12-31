import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    AdaptiveApp

উদ্দেশ্য:
    Platform অনুযায়ী MaterialApp অথবা CupertinoApp ব্যবহার করা।
*/

void main() {
  runApp(const AdaptiveApp());
}

class AdaptiveApp extends StatelessWidget {
  const AdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return const CupertinoApp(home: IOSHomePage());
    }

    return const MaterialApp(home: AndroidHomePage());
  }
}

class IOSHomePage extends StatelessWidget {
  const IOSHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('iOS Home Page'),
      ),
      child: const Center(child: Text('My iOS App')),
    );
  }
}

class AndroidHomePage extends StatelessWidget {
  const AndroidHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material Home Page')),
      body: const Center(child: Text('My Material App')),
    );
  }
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

1. import 'package:material_ui/material_ui.dart';

   - Material Design-এর Widget এবং API ব্যবহার করার জন্য।

2. import 'package:cupertino_ui/cupertino_ui.dart';

   - Cupertino Design-এর Widget এবং API ব্যবহার করার জন্য।

3. import 'package:flutter/foundation.dart';

   - Flutter-এর foundation API ব্যবহার করার জন্য।
   - এখানে defaultTargetPlatform ব্যবহার করা হয়েছে।

4. void main()

   - Dart application-এর Entry Point।

5. runApp(const AdaptiveApp());

   - AdaptiveApp-কে Application-এর Root Widget হিসেবে চালু করে।

6. class AdaptiveApp extends StatelessWidget

   - AdaptiveApp একটি Custom StatelessWidget।
   - এটি Flutter-এর built-in Widget নয়।
   - Platform অনুযায়ী কোন Application Widget ব্যবহার হবে,
     সেটি নির্বাচন করে।

7. defaultTargetPlatform

   - Flutter-এর বর্তমান TargetPlatform value প্রদান করে।
   - UI adaptation-এর জন্য ব্যবহার করা হয়।

8. TargetPlatform.iOS

   - বর্তমান TargetPlatform iOS কি না পরীক্ষা করে।

9. return const CupertinoApp(...)

   - iOS হলে CupertinoApp return করে।
   - এর home property-তে IOSHomePage দেওয়া হয়েছে।

10. return const MaterialApp(...)

    - iOS না হলে MaterialApp return করে।
    - এর home property-তে AndroidHomePage দেওয়া হয়েছে।

11. class IOSHomePage extends StatelessWidget

    - iOS-এর জন্য আলাদা Home Page তৈরি করে।

12. CupertinoPageScaffold

    - Cupertino-style Page Structure তৈরি করে।

13. CupertinoNavigationBar

    - Cupertino-style Navigation Bar তৈরি করে।

14. class AndroidHomePage extends StatelessWidget

    - Material Design-এর জন্য আলাদা Home Page তৈরি করে।

15. Scaffold

    - Material Design-এর Page Structure তৈরি করে।

16. AppBar

    - Material Design-এর উপরের Application Bar তৈরি করে।

17. Center এবং Text

    - Text-কে Screen-এর মাঝখানে প্রদর্শন করে।


================================================================================
🇧🇩 03. LEARNING TOPIC: ADAPTIVE APP
================================================================================

📌 AdaptiveApp কী?

   - AdaptiveApp Flutter-এর built-in Widget নয়।
   - এটি Platform অনুযায়ী UI নির্বাচন করার একটি Custom Widget Pattern।
   - সাধারণত MaterialApp এবং CupertinoApp-এর মধ্যে নির্বাচন করতে
     এই Pattern ব্যবহার করা হয়।

📌 Adaptive UI কী?

   Adaptive UI হলো এমন User Interface, যা Platform-এর Design
   Convention এবং Interaction অনুযায়ী নিজের উপস্থাপন পরিবর্তন করে।

   উদাহরণ:

   Android:
       MaterialApp
       Scaffold
       AppBar
       ElevatedButton

   iOS:
       CupertinoApp
       CupertinoPageScaffold
       CupertinoNavigationBar
       CupertinoButton

📌 Widget Hierarchy:

   AdaptiveApp
       │
       ├── iOS
       │    └── CupertinoApp
       │          └── IOSHomePage
       │                └── CupertinoPageScaffold
       │
       └── Other Platforms
            └── MaterialApp
                  └── AndroidHomePage
                        └── Scaffold

📌 Platform Selection:

   defaultTargetPlatform == TargetPlatform.iOS

   - Condition সত্য হলে iOS-এর UI ব্যবহার হবে।
   - Condition মিথ্যা হলে Material UI ব্যবহার হবে।

📌 defaultTargetPlatform:

   - Flutter-এর বর্তমান TargetPlatform নির্ধারণ করে।
   - UI adaptation-এর জন্য ব্যবহার করা হয়।
   - এটি Flutter-এর platform abstraction ব্যবহার করে।
   - Test করার সময় platform override করা সম্ভব।

📌 TargetPlatform:

   - Flutter-এর Platform Enum।
   - বিভিন্ন Platform-এর পরিচয় নির্ধারণ করে।

📌 AdaptiveApp-এর বৈশিষ্ট্য:

   1. Platform অনুযায়ী Application Shell নির্বাচন করে।
   2. Material এবং Cupertino UI একসঙ্গে ব্যবহার করতে পারে।
   3. Platform-specific Page তৈরি করা যায়।
   4. Platform-specific Theme ব্যবহার করা যায়।
   5. Platform-specific Interaction ব্যবহার করা যায়।

📌 Adaptive UI এবং Responsive UI-এর পার্থক্য:

   Adaptive UI:
       - Platform অনুযায়ী UI পরিবর্তন করে।
       - Platform-specific Design অনুসরণ করে।
       - উদাহরণ: Android Button বনাম iOS Button।

   Responsive UI:
       - Screen Size এবং Available Space অনুযায়ী Layout পরিবর্তন করে।
       - Mobile, Tablet ও Desktop-এর জন্য Layout মানিয়ে নেয়।
       - উদাহরণ: Mobile-এ Column, Desktop-এ Row।

   গুরুত্বপূর্ণ:
       - একই Application-এ Adaptive এবং Responsive দুই ধরনের
         Design ব্যবহার করা যায়।

📌 State Management:

   - এই উদাহরণে AdaptiveApp একটি StatelessWidget।
   - এটি নিজে কোনো পরিবর্তনশীল State পরিচালনা করে না।
   - Platform অনুযায়ী Widget নির্বাচন করে।

📌 গুরুত্বপূর্ণ বিষয়:

   - AdaptiveApp Flutter-এর built-in Widget নয়।
   - defaultTargetPlatform এবং TargetPlatform Flutter-এর API।
   - CupertinoApp এবং MaterialApp দুটিই Application Root Widget।
   - iOS ছাড়া সব Platform-এ MaterialApp ব্যবহার করা এই উদাহরণের
     একটি Design Decision, Flutter-এর বাধ্যতামূলক নিয়ম নয়।
   - Web এবং Desktop-এর জন্যও আলাদা UI নির্বাচন করা যায়।

📌 শেখার লক্ষ্য:

   1. Adaptive UI-এর ধারণা বোঝা।
   2. defaultTargetPlatform ব্যবহার করা।
   3. TargetPlatform Enum ব্যবহার করা।
   4. MaterialApp এবং CupertinoApp নির্বাচন করা।
   5. Adaptive এবং Responsive UI-এর পার্থক্য বোঝা।


================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. defaultTargetPlatform

   Library:
       package:flutter/foundation.dart

   Type:
       TargetPlatform

   কাজ:
       - Flutter-এর বর্তমান TargetPlatform value প্রদান করে।
       - Platform-specific UI নির্বাচন করতে ব্যবহার করা হয়।

   Usage:

       defaultTargetPlatform

   Example:

       if (defaultTargetPlatform == TargetPlatform.iOS) {
         // iOS UI
       }


📌 B. TargetPlatform

   Library:
       package:flutter/foundation.dart

   Type:
       enum

   Values:

       TargetPlatform.android
       TargetPlatform.fuchsia
       TargetPlatform.iOS
       TargetPlatform.linux
       TargetPlatform.macOS
       TargetPlatform.windows

   কাজ:
       - Flutter-এর Platform পরিচয় নির্ধারণ করে।

   Example:

       if (defaultTargetPlatform == TargetPlatform.android) {
         // Android UI
       }

       if (defaultTargetPlatform == TargetPlatform.iOS) {
         // iOS UI
       }

       if (defaultTargetPlatform == TargetPlatform.windows) {
         // Windows UI
       }


📌 C. kIsWeb

   Library:
       package:flutter/foundation.dart

   Type:
       bool

   কাজ:
       - Application Web Platform-এ চলছে কি না নির্ধারণ করে।

   Values:
       true  = Web
       false = Non-Web

   Example:

       if (kIsWeb) {
         // Web UI
       }


📌 D. Platform.operatingSystem

   Library:
       dart:io

   Type:
       String

   কাজ:
       - Native Operating System-এর নাম প্রদান করে।

   Common Values:

       android
       ios
       linux
       macos
       windows

   Example:

       Platform.operatingSystem

   গুরুত্বপূর্ণ:
       - dart:io Web Platform-এ ব্যবহারযোগ্য নয়।
       - Web application-এর জন্য kIsWeb ব্যবহার করতে হবে।
       - এই উদাহরণে Platform.operatingSystem প্রয়োজন নেই।


================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. MaterialApp

   কাজ:
       - Material Design ভিত্তিক Application তৈরি করে।

   গুরুত্বপূর্ণ Properties:
       - home
       - theme
       - darkTheme
       - themeMode
       - routes
       - initialRoute
       - navigatorKey
       - title
       - locale
       - supportedLocales
       - builder


📌 B. CupertinoApp

   কাজ:
       - Cupertino Design ভিত্তিক Application তৈরি করে।

   গুরুত্বপূর্ণ Properties:
       - home
       - theme
       - routes
       - initialRoute
       - navigatorKey
       - title
       - locale
       - supportedLocales
       - builder


📌 C. ThemeData

   কাজ:
       - Material Design-এর Theme নির্ধারণ করে।

   গুরুত্বপূর্ণ Properties:
       - brightness
       - colorScheme
       - useMaterial3
       - scaffoldBackgroundColor
       - appBarTheme
       - textTheme


📌 D. CupertinoThemeData

   কাজ:
       - Cupertino Design-এর Theme নির্ধারণ করে।

   গুরুত্বপূর্ণ Properties:
       - brightness
       - primaryColor
       - primaryContrastingColor
       - scaffoldBackgroundColor
       - barBackgroundColor
       - textTheme


📌 E. kIsWeb

   কাজ:
       - Web Platform শনাক্ত করে।

   Example:

       if (kIsWeb) {
         // Web-specific logic
       }


📌 F. Platform.operatingSystem

   কাজ:
       - Native Operating System শনাক্ত করে।

   Example:

       Platform.operatingSystem == 'android'


📌 G. BuildContext

   কাজ:
       - Widget Tree-এর নির্দিষ্ট অবস্থান নির্দেশ করে।
       - Theme, MediaQuery এবং অন্যান্য inherited information
         access করতে সাহায্য করে।


================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Platform Check

if (defaultTargetPlatform == TargetPlatform.iOS) {
  return const CupertinoApp();
}

return const MaterialApp();


📌 B. Android এবং iOS Check

if (defaultTargetPlatform == TargetPlatform.android) {
  // Android-specific UI
} else if (defaultTargetPlatform == TargetPlatform.iOS) {
  // iOS-specific UI
} else {
  // Other platforms
}


📌 C. Web Platform Check

if (kIsWeb) {
  // Web-specific UI
} else {
  // Non-Web UI
}


📌 D. Platform-specific Button

Widget getPlatformButton() {
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return CupertinoButton(
      onPressed: () {},
      child: const Text('iOS Button'),
    );
  }

  return ElevatedButton(
    onPressed: () {},
    child: const Text('Material Button'),
  );
}


📌 E. Platform-specific Theme

// Material Theme

final materialTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: Colors.teal,
);

// Cupertino Theme

const cupertinoTheme = CupertinoThemeData(
  primaryColor: CupertinoColors.systemTeal,
);


📌 F. Platform Selection with Switch

Widget getPlatformPage() {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return const CupertinoPageScaffold(
        child: Center(
          child: Text('iOS Page'),
        ),
      );

    default:
      return const Scaffold(
        body: Center(
          child: Text('Material Page'),
        ),
      );
  }
}


📌 G. defaultTargetPlatform এবং Platform.operatingSystem

   defaultTargetPlatform:
       - Flutter foundation API।
       - TargetPlatform Enum return করে।
       - UI adaptation-এর জন্য ব্যবহার করা হয়।
       - Flutter Test-এ override করা যায়।

   Platform.operatingSystem:
       - dart:io API।
       - String return করে।
       - Native Operating System শনাক্ত করে।
       - Web-এ ব্যবহার করা যায় না।

   kIsWeb:
       - Flutter foundation API।
       - Web application শনাক্ত করে।
       - bool return করে।


================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

📌 Application Widgets:
   - AdaptiveApp (Custom Pattern)
   - MaterialApp
   - CupertinoApp
   - WidgetsApp

📌 Material Widgets:
   - Scaffold
   - AppBar
   - ElevatedButton
   - ThemeData

📌 Cupertino Widgets:
   - CupertinoPageScaffold
   - CupertinoNavigationBar
   - CupertinoButton
   - CupertinoThemeData

📌 Platform APIs:
   - defaultTargetPlatform
   - TargetPlatform
   - kIsWeb
   - Platform

📌 Core Classes:
   - Widget
   - StatelessWidget
   - StatefulWidget
   - BuildContext

📌 Responsive UI APIs:
   - MediaQuery
   - LayoutBuilder
   - Orientation
   - BoxConstraints


================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

1. একটি Custom AdaptiveApp Widget তৈরি করো।

2. defaultTargetPlatform ব্যবহার করে iOS শনাক্ত করো।

3. iOS-এর জন্য CupertinoApp ব্যবহার করো।

4. Android-এর জন্য MaterialApp ব্যবহার করো।

5. Windows-এর জন্য আলাদা Home Page তৈরি করো।

6. Linux এবং macOS-এর জন্য Platform-specific UI তৈরি করো।

7. CupertinoButton এবং ElevatedButton ব্যবহার করে
   Platform-specific Button তৈরি করো।

8. MaterialApp-এর জন্য ThemeData ব্যবহার করো।

9. CupertinoApp-এর জন্য CupertinoThemeData ব্যবহার করো।

10. kIsWeb ব্যবহার করে Web Platform শনাক্ত করো।

11. defaultTargetPlatform এবং Platform.operatingSystem-এর
    পার্থক্য লেখো।

12. Adaptive UI এবং Responsive UI-এর পার্থক্য লেখো।

================================================================================
*/
