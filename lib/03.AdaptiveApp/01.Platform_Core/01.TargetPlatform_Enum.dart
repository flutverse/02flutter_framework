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
        appBar: AppBar(title: const Text('TargetPlatform Enum')),
        body: Center(
          child: Text('Current Platform: ${Theme.of(context).platform}'),
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে Theme.of(context).platform ব্যবহার করে বর্তমান UI platform
নির্ধারণ করা হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MaterialApp
   - Material Design application তৈরি করে।
   - এর মাধ্যমে MaterialApp-এর Theme পাওয়া যায়।

2. Theme.of(context)
   - বর্তমান BuildContext-এর কার্যকর ThemeData প্রদান করে।

3. Theme.of(context).platform
   - ThemeData-এর platform property থেকে TargetPlatform পাওয়া যায়।

4. Text
   - পাওয়া platform-এর নাম UI-তে দেখায়।

================================================================================
03. LEARNING TOPIC – TARGETPLATFORM ENUM
================================================================================

TargetPlatform হলো Flutter-এর একটি Enum।

এটি Flutter application কোন target platform-এর UI behavior অনুসরণ করবে,
তা নির্ধারণ করতে ব্যবহৃত হয়।

এটি Widget বা Class নয়।

মূল ব্যবহার:
- Platform অনুযায়ী UI behavior পরিবর্তন করা।
- Platform-specific interaction নির্বাচন করা।
- Material ও Cupertino widget-এর আচরণ নিয়ন্ত্রণ করা।
- Theme configuration-এ platform নির্ধারণ করা।

TargetPlatform Enum-এর values:

1. TargetPlatform.android
2. TargetPlatform.fuchsia
3. TargetPlatform.iOS
4. TargetPlatform.linux
5. TargetPlatform.macOS
6. TargetPlatform.windows

গুরুত্বপূর্ণ পার্থক্য:

TargetPlatform:
- Platform শনাক্ত করার Enum type।

defaultTargetPlatform:
- Flutter-এর বর্তমান default target platform প্রদান করে।
- এটি TargetPlatform value return করে।
- Widget test-এ debugDefaultTargetPlatformOverride দিয়ে override করা যায়।

Theme.of(context).platform:
- বর্তমান ThemeData-এর platform value প্রদান করে।
- ThemeData-তে platform আলাদাভাবে নির্ধারণ করা থাকলে সেটি পাওয়া যায়।
- অন্যথায় inherited theme-এর default platform ব্যবহার হয়।

মনে রাখবেন:
TargetPlatform সরাসরি device বা operating system-এর বিস্তারিত তথ্য দেয় না।
এটি মূলত Flutter UI-এর platform behavior নির্ধারণে ব্যবহৃত হয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

TargetPlatform Enum:

  TargetPlatform.android
    - Android platform নির্দেশ করে।

  TargetPlatform.fuchsia
    - Fuchsia platform নির্দেশ করে।

  TargetPlatform.iOS
    - iOS platform নির্দেশ করে।

  TargetPlatform.linux
    - Linux platform নির্দেশ করে।

  TargetPlatform.macOS
    - macOS platform নির্দেশ করে।

  TargetPlatform.windows
    - Windows platform নির্দেশ করে।

Enum-এর সাধারণ ব্যবহার:

  TargetPlatform platform = TargetPlatform.android;

  if (platform == TargetPlatform.iOS) {
    // iOS-specific behavior
  }

Enum-এর সাধারণ বৈশিষ্ট্য:

  values
    - Enum-এর সব value-এর তালিকা প্রদান করে।

  name
    - Enum value-এর নাম প্রদান করে।

  index
    - Enum value-এর অবস্থান বা index প্রদান করে।

  byName(String name)
    - নাম অনুসারে Enum value খুঁজে দেয়।

  toString()
    - Enum value-এর String representation প্রদান করে।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. defaultTargetPlatform

   - Flutter-এর default target platform প্রদান করে।
   - Return type: TargetPlatform

   Example:

     TargetPlatform platform = defaultTargetPlatform;

2. ThemeData.platform

   - Material Theme-এর platform নির্ধারণ করে।
   - Return type: TargetPlatform?

   Example:

     ThemeData(
       platform: TargetPlatform.iOS,
     )

3. Theme.of(context)

   - বর্তমান context-এর ThemeData প্রদান করে।

   Example:

     Theme.of(context).platform

4. debugDefaultTargetPlatformOverride

   - Debug environment-এ default target platform override করতে ব্যবহৃত হয়।
   - সাধারণত Widget testing-এর ক্ষেত্রে প্রয়োজন হয়।

5. kIsWeb

   - Application Web-এ চলছে কি না তা নির্দেশ করে।
   - Return type: bool

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Platform comparison:

   if (defaultTargetPlatform == TargetPlatform.android) {
     // Android
   } else if (defaultTargetPlatform == TargetPlatform.iOS) {
     // iOS
   }

B. Theme platform পরিবর্তন:

   MaterialApp(
     theme: ThemeData(
       platform: TargetPlatform.iOS,
     ),
   )

C. Enum values:

   for (final platform in TargetPlatform.values) {
     print(platform.name);
   }

D. গুরুত্বপূর্ণ বিষয়:

   - TargetPlatform এবং operating system একই বিষয় নয়।
   - Web application-এর ক্ষেত্রেও Flutter UI platform নির্ধারিত হতে পারে।
   - kIsWeb এবং defaultTargetPlatform আলাদা তথ্য দেয়।
   - Platform অনুযায়ী UI পরিবর্তন করার আগে প্রয়োজনীয় behavior যাচাই করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. TargetPlatform
   - Platform Enum।

2. ThemeData
   - Material application-এর theme configuration।

3. Theme
   - বর্তমান ThemeData access করার widget।

4. BuildContext
   - Widget tree-এর অবস্থান নির্দেশ করে।

5. WidgetsBinding
   - Flutter framework ও platform-এর মধ্যে সংযোগ তৈরি করে।

6. CupertinoApp
   - Cupertino-style application তৈরি করে।

7. MaterialApp
   - Material-style application তৈরি করে।

8. defaultTargetPlatform
   - Default target platform প্রদান করে।

================================================================================
08. PRACTICE TASKS
================================================================================

1. TargetPlatform-এর সব Enum value print করুন।
2. defaultTargetPlatform ব্যবহার করে platform দেখান।
3. Theme.of(context).platform ব্যবহার করে platform দেখান।
4. Android এবং iOS platform আলাদা করে শনাক্ত করুন।
5. ThemeData-এর platform পরিবর্তন করে ফলাফল দেখুন।
6. kIsWeb এবং defaultTargetPlatform-এর পার্থক্য বুঝুন।
7. Platform অনুযায়ী আলাদা UI তৈরি করুন।

================================================================================
*/
