import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং টপিক ফোকাসড ব্যাখ্যা (Learning Topic: Flutter Entry Point)
================================================================================

📌 Entry Point-এর অবস্থান (Application Startup Flow):
   Dart Runtime ➔ main() ➔ runApp(rootWidget) ➔ Root Widget

📌 Entry Point-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Dart application-এর execution কোথা থেকে শুরু হবে তা নির্ধারণ করা।
   - main() function-এর মাধ্যমে application execution শুরু করা।
   - runApp() দিয়ে Flutter framework-কে একটি root Widget দেওয়া।
   - প্রদত্ত Widget-কে application-এর root হিসেবে স্থাপন করা।

2. main() Function:
   - main() হলো Dart program-এর execution entry point।
   - Flutter app চালু হলে Dart runtime প্রথমে main() execute করে।
   - সাধারণত main() থেকে runApp() call করা হয়।
   - main() একটি Dart function; এটি কোনো Flutter Widget নয়।
   - Asynchronous setup-এর জন্য Future<void> main() async ব্যবহার করা যায়।

3. runApp() Function:
   - runApp() Flutter framework-এর function।
   - এটি একটি Widget গ্রহণ করে।
   - প্রদত্ত Widget-কে Widget Tree-এর root হিসেবে attach করে।
   - runApp() নিজে কোনো Widget বা Widget Class নয়।
   - runApp() call হওয়ার পর Flutter framework root Widget-এর build process
     শুরু করে।

4. Root Widget Relationship:
   - runApp() একটি Widget গ্রহণ করে।
   - runApp() সরাসরি Container-এর মতো সাধারণ Widget গ্রহণ করতে পারে।
   - Root Widget হিসেবে MaterialApp, CupertinoApp অথবা WidgetsApp ব্যবহার
     করা বাধ্যতামূলক নয়।
   - এই উদাহরণে Container হলো application-এর root Widget।
   - Root Widget থেকেই application-এর Widget Tree শুরু হয়।

5. State Management:
   - main() এবং runApp() নিজেরা UI state রাখে না।
   - সাধারণ UI update করার জন্য runApp() বারবার call করা হয় না।

6. গুরুত্বপূর্ণ বিষয়:
   - main() হলো Dart entry function।
   - runApp() হলো Flutter root-widget launcher।
   - runApp() এর argument অবশ্যই একটি Widget হতে হবে।
   - const ব্যবহার করা যায় যখন root Widget compile-time constant হতে পারে।
   - Plugin বা platform API ব্যবহারের আগে binding initialization প্রয়োজন
     হতে পারে।
   - WidgetsFlutterBinding.ensureInitialized() সব app-এ বাধ্যতামূলক নয়।
   - Async setup থাকলে setup শেষ করে runApp() call করতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - main() function-এর ভূমিকা ব্যাখ্যা করতে পারা।
   - runApp() কী গ্রহণ করে তা বোঝা।
   - main() ও runApp()-এর পার্থক্য শনাক্ত করা।
   - Root Widget কী তা বোঝা।
   - একটি সাধারণ Widget-কে root হিসেবে ব্যবহার করতে পারা।
   - Startup-এর আগে asynchronous initialization-এর flow বোঝা।

================================================================================
🇧🇩 3. MAIN() & RUNAPP() – FUNCTION SIGNATURES AND USAGE
================================================================================

📌 A. Dart main() – সাধারণ Entry Point

void main() {
  // Type: void Function()
  // Parameters: নেই
  // Return: void
  // Purpose: Dart program execution শুরু করে।

  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

📌 B. Dart main() – Asynchronous Entry Point

Future<void> main() async {
  // Type: Future<void> Function()
  // Parameters: নেই
  // Return: Future<void>
  // Purpose: runApp() call করার আগে asynchronous initialization।

  await Future<void>.delayed(const Duration(seconds: 1));

  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

📌 C. Flutter runApp() – Root Widget Launcher

runApp(
  Container(
    width: 200,
    height: 200,
    color: Colors.teal,
  ),
);

// Function: runApp()
// Parameter:
// 1. app
// Type: Widget
// Required: Yes
// Default: নেই
// Values: যেকোনো Flutter Widget
// কাজ: দেওয়া Widget-কে Widget Tree-এর root হিসেবে attach করে।

📌 D. Binding Initialization

WidgetsFlutterBinding.ensureInitialized();

// Type: static method
// Parameters: নেই
// Return: WidgetsBinding
// Purpose: Flutter framework binding নিশ্চিত করে।
// runApp()-এর আগে plugin/platform channel-নির্ভর initialization প্রয়োজন হলে
// এটি ব্যবহার করা হয়।
// Simple app-এ এটি আলাদাভাবে call করা বাধ্যতামূলক নয়।

📌 E. Typical Startup Order

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // প্রয়োজনীয় asynchronous setup এখানে সম্পন্ন করুন।
  await Future<void>.delayed(const Duration(seconds: 1));

  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

================================================================================
🇧🇩 4. RELATED STARTUP API – CONFIGURATION DETAILS
================================================================================

📌 1. runApp(Widget app)

runApp(
  Container(
    width: 200,
    height: 200,
    color: Colors.teal,
  ),
);

// Parameter:
// app
// Type: Widget
// Required: Yes
// Default: নেই
// কাজ: দেওয়া Widget-কে Flutter Widget Tree-এর root হিসেবে attach করে।

📌 2. WidgetsFlutterBinding.ensureInitialized()

WidgetsFlutterBinding.ensureInitialized();

// Type: static method
// Parameters: নেই
// Return: WidgetsBinding
// কাজ: Flutter framework binding নিশ্চিত করে।
// Plugin বা platform channel ব্যবহার করে এমন initialization runApp()-এর
// আগে করতে হলে এটি ব্যবহার করুন।

📌 3. Future<void> main() async

Future<void> main() async {
  await Future<void>.delayed(const Duration(seconds: 1));

  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

// Type: Future<void> Function()
// কাজ: asynchronous setup শেষ হওয়ার পর application চালু করে।

📌 মনে রাখুন:
   - main() একটি Dart function।
   - runApp() একটি Flutter framework function।
   - runApp() একটি Widget গ্রহণ করে।
   - runApp() এ দেওয়া Widget-টিই root Widget হিসেবে ব্যবহৃত হয়।

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Minimal Flutter Entry Point

void main() {
  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

📌 B. Change Root Widget Properties

void main() {
  runApp(
    Container(
      width: 300,
      height: 150,
      color: Colors.teal[700],
    ),
  );
}

📌 C. Async Initialization Before runApp()

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future<void>.delayed(const Duration(seconds: 1));

  runApp(
    Container(
      width: 200,
      height: 200,
      color: Colors.teal,
    ),
  );
}

📌 D. Common Startup Mistakes

   - main() function বাদ দেওয়া বা ভুল নামে লেখা।
   - runApp() call না করা।
   - runApp()-এ Widget-এর পরিবর্তে non-Widget value পাঠানো।
   - প্রয়োজনীয় binding initialization-এর আগে plugin setup করা।
   - Async initialization শেষ হওয়ার আগেই runApp() call করা।
   - সাধারণ UI update-এর জন্য বারবার runApp() call করা।

📌 E. Important Related APIs:

   - main()
   - runApp()
   - WidgetsFlutterBinding.ensureInitialized()
   - Future
   - async
   - await

📌 F. Practice Tasks:

   1. একটি minimal main() function লিখে runApp() call করুন।
   2. runApp()-এর ভিতরে Container ব্যবহার করুন।
   3. Container-এর width পরিবর্তন করুন।
   4. Container-এর height পরিবর্তন করুন।
   5. Container-এর color পরিবর্তন করুন।
   6. main() এবং runApp()-এর দায়িত্ব আলাদাভাবে ব্যাখ্যা করুন।
   7. Future<void> main() async ব্যবহার করে runApp()-এর আগে asynchronous
      initialization সম্পন্ন করুন।

================================================================================
*/
