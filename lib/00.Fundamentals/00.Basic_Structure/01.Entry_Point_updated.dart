import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const EntryPointPracticeApp());
}

class EntryPointPracticeApp extends StatelessWidget {
  const EntryPointPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Entry Point - Container Practice')),
        body: Text("String"),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং টপিক ফোকাসড ব্যাখ্যা (Learning Topic: Flutter Entry Point)
================================================================================

📌 Entry Point-এর অবস্থান (Application Startup Flow):
   Dart Runtime ➔ main() ➔ runApp(rootWidget) ➔ Widget Tree
   ➔ MaterialApp / CupertinoApp ➔ Application UI

📌 Entry Point-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Dart application-এর execution কোথা থেকে শুরু হবে তা নির্ধারণ করা।
   - main() function-কে Flutter application-এর entry point হিসেবে ব্যবহার করা।
   - runApp() দিয়ে Flutter framework-কে root Widget দেওয়া।
   - Root Widget থেকে application-এর Widget Tree তৈরি শুরু করা।
   - Application startup-এর আগে প্রয়োজনীয় initialization সম্পন্ন করা।

2. main() Function:
   - main() হলো Dart program-এর execution entry point।
   - Flutter app চালু হলে Dart runtime প্রথমে main() execute করে।
   - সাধারণত main() থেকে runApp() call করা হয়।
   - main() একটি Dart function; এটি কোনো Flutter Widget নয়।
   - Asynchronous setup-এর জন্য `Future<void> main() async` ব্যবহার করা যায়।

3. runApp() Function:
   - runApp() Flutter framework-এর function।
   - এটি একটি Widget গ্রহণ করে এবং সেটিকে Widget Tree-এর root হিসেবে attach করে।
   - runApp() নিজে কোনো Widget বা Widget Class নয়।
   - সাধারণত MaterialApp, CupertinoApp অথবা WidgetsApp root হিসেবে দেওয়া হয়।
   - runApp() call হওয়ার পর Flutter framework root Widget-এর build process শুরু করে।

4. Root Widget Relationship:
   - runApp() একটি Widget গ্রহণ করে।
   - MaterialApp / CupertinoApp / WidgetsApp সাধারণত root Widget।
   - Root Widget-এর নিচে Navigator, Scaffold, Page ও অন্যান্য Widget থাকে।
   - runApp() সরাসরি Text বা অন্য Widget-ও গ্রহণ করতে পারে; তবে বাস্তব app-এ
     app-level configuration-এর জন্য app shell ব্যবহার করা হয়।

5. State Management:
   - main() এবং runApp() নিজেরা UI state রাখে না।
   - State সাধারণত StatefulWidget বা নির্বাচিত State Management solution-এ থাকে।
   - সাধারণ UI update করার জন্য runApp() বারবার call করা হয় না।
   - UI পরিবর্তনের জন্য Widget lifecycle ও state update mechanism ব্যবহার হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - main() হলো Dart entry function; runApp() হলো Flutter root-widget launcher।
   - `runApp(const MyApp())`-এ MyApp হলো root Widget।
   - `const` ব্যবহার করা যায় যখন root Widget compile-time constant হতে পারে।
   - Plugin বা platform API ব্যবহারের আগে binding initialization প্রয়োজন হতে পারে।
   - `WidgetsFlutterBinding.ensureInitialized()` সব app-এ বাধ্যতামূলক নয়।
   - Async setup থাকলে setup শেষ করে runApp() call করতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - main() function-এর ভূমিকা ব্যাখ্যা করতে পারা।
   - runApp() কী গ্রহণ করে ও কীভাবে কাজ শুরু করে বোঝা।
   - main() ও runApp()-এর পার্থক্য শনাক্ত করা।
   - Root Widget এবং Widget Tree-এর সম্পর্ক বোঝা।
   - কখন WidgetsFlutterBinding.ensureInitialized() প্রয়োজন তা চেনা।
   - Startup-এর আগে asynchronous initialization সাজাতে পারা।

================================================================================
🇧🇩 3. MAIN() & RUNAPP() – FUNCTION SIGNATURES AND USAGE
================================================================================

📌 A. Dart main() – সাধারণ Entry Point

void main() {
  // Type: void Function()
  // Parameters: নেই
  // Return: void
  // Purpose: Dart program execution শুরু করে।
  runApp(const EntryPointPracticeApp());
}

📌 B. Dart main() – Asynchronous Entry Point

Future<void> main() async {
  // Type: Future<void> Function()
  // Parameters: নেই
  // Return: Future<void>
  // Purpose: runApp() call করার আগে asynchronous initialization।

  await initializeApplication();
  runApp(const EntryPointPracticeApp());
}

// উদাহরণস্বরূপ initialization function:
Future<void> initializeApplication() async {
  // এখানে প্রয়োজনীয় asynchronous setup লিখুন।
  // যেমন: await Future<void>.delayed(const Duration(seconds: 1));
}

📌 C. Flutter runApp() – Root Widget Launcher (Syntax Example)

runApp(
  const EntryPointPracticeApp(),
  // Parameter:
  // 1. app
  // Type: Widget
  // Required: Yes
  // Default: নেই
  // Values: যেকোনো Flutter Widget
  // Examples: MaterialApp(...), CupertinoApp(...), WidgetsApp(...),
  // অথবা Text(...), Center(...), Container(...) ইত্যাদি।
);

📌 D. Binding Initialization

WidgetsFlutterBinding.ensureInitialized();

// Type: static method
// Parameters: নেই
// Return: WidgetsBinding
// Purpose: Flutter framework binding নিশ্চিত করে।
// runApp()-এর আগে plugin/platform channel-নির্ভর initialization প্রয়োজন হলে
// এটি ব্যবহার করা হয়। Simple app-এ এটি আলাদাভাবে call করা বাধ্যতামূলক নয়।

📌 E. Typical Startup Order

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // প্রয়োজনীয় asynchronous setup:
  // উদাহরণ: await Firebase.initializeApp();

  runApp(const EntryPointPracticeApp());
}

================================================================================
🇧🇩 4. RELATED STARTUP APIs – MAIN CONFIGURATION DETAILS
================================================================================

📌 1. WidgetsFlutterBinding.ensureInitialized()

WidgetsFlutterBinding.ensureInitialized();

// Type: static method
// Parameters: নেই
// Return: WidgetsBinding
// কাজ: Flutter framework binding নিশ্চিত করে।
// Plugin বা platform channel ব্যবহার করে এমন initialization runApp()-এর
// আগে করতে হলে এটি ব্যবহার করুন।

📌 2. runApp(Widget app)

runApp(const EntryPointPracticeApp());

// Parameter:
// app
// Type: Widget
// Required: Yes
// Default: নেই
// কাজ: দেওয়া Widget-কে Flutter Widget Tree-এর root হিসেবে attach করে।

📌 3. MaterialApp

MaterialApp(
  // এটি runApp()-এর parameter নয়; root application Widget।
  // গুরুত্বপূর্ণ configuration:
  // title, theme, darkTheme, themeMode, home, routes,
  // initialRoute, onGenerateRoute, navigatorKey,
  // debugShowCheckedModeBanner
);

📌 4. CupertinoApp

CupertinoApp(
  // iOS-style application-এর root Widget।
  // গুরুত্বপূর্ণ configuration:
  // title, theme, home, routes, initialRoute,
  // onGenerateRoute, navigatorKey
);

📌 5. WidgetsApp

WidgetsApp(
  // Material বা Cupertino design system ছাড়াই Flutter-এর
  // low-level application infrastructure দেয়।
  // গুরুত্বপূর্ণ configuration:
  // color, home, routes, initialRoute,
  // onGenerateRoute, navigatorKey
);

📌 মনে রাখুন:
   - Entry Point topic-এর কোনো আলাদা companion style class নেই।
   - main() একটি Dart function; runApp() একটি Flutter framework function।
   - MaterialApp, CupertinoApp ও WidgetsApp হলো root application Widgets;
     এগুলো main() বা runApp()-এর companion class নয়।

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Minimal Flutter Entry Point

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(child: Text('Hello Flutter')),
    ),
  ));
}

📌 B. Separate Root Widget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Root Widget')),
      ),
    );
  }
}

📌 C. Async Initialization Before runApp()

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future<void>.delayed(const Duration(seconds: 1));

  runApp(const MyApp());
}

📌 D. Different Root Application Widgets

// Material application:
runApp(const MaterialApp(home: Scaffold()));

// Cupertino application:
runApp(const CupertinoApp());

// Low-level Widgets application:
runApp(const WidgetsApp(
  color: Color(0xFF2196F3),
  home: Placeholder(),
));

📌 E. Understand the Startup Tree

void main() {
  runApp(
    const MaterialApp(             // Root application Widget
      home: Scaffold(              // Page structure
        body: Center(              // Layout Widget
          child: Text('Flutter'),  // Display Widget
        ),
      ),
    ),
  );
}

📌 F. Common Startup Mistakes
   - main() function বাদ দেওয়া বা ভুল নামে লেখা।
   - runApp() call না করা।
   - runApp()-এ Widget-এর পরিবর্তে non-Widget value পাঠানো।
   - প্রয়োজনীয় binding initialization-এর আগে plugin setup করা।
   - Async initialization শেষ হওয়ার আগেই runApp() call করা।
   - সাধারণ UI update-এর জন্য বারবার runApp() call করা।

📌 G. Important Related APIs:
   - main()
   - runApp()
   - WidgetsFlutterBinding
   - WidgetsFlutterBinding.ensureInitialized()
   - WidgetsApp
   - MaterialApp
   - CupertinoApp
   - StatelessWidget
   - StatefulWidget
   - Future
   - async / await

📌 H. Practice Tasks:
   1. একটি minimal main() function লিখে runApp() call করুন।
   2. runApp() থেকে MaterialApp-কে root Widget হিসেবে ব্যবহার করুন।
   3. MaterialApp-এর পরিবর্তে CupertinoApp root হিসেবে ব্যবহার করুন।
   4. main() এবং runApp()-এর দায়িত্ব আলাদাভাবে ব্যাখ্যা করুন।
   5. WidgetsFlutterBinding.ensureInitialized() যুক্ত করে startup flow লিখুন।
   6. Future<void> main() async ব্যবহার করে runApp()-এর আগে asynchronous
      initialization সম্পন্ন করুন।
   7. main() ➔ runApp() ➔ Root Widget ➔ Child Widgets flow diagram তৈরি করুন।

================================================================================
*/

