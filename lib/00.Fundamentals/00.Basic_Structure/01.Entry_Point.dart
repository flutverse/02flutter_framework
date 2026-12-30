import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 01. ENTRY POINT
================================================================================

বিষয়:
    Dart main() Function এবং Flutter runApp() Function

ক্যাটাগরি:
    00. Fundamentals
    00. Basic Structure

উদ্দেশ্য:
    Flutter Application কোথা থেকে শুরু হয় এবং কীভাবে প্রথম Widget
    প্রদর্শনের জন্য Flutter Framework-এ দেওয়া হয় তা জানা।

সম্পর্কিত লাইব্রেরি:
    dart:core
    package:flutter/widgets.dart
    package:flutter/material.dart

================================================================================
1. সম্পূর্ণ কার্যকর কোড (COMPLETE RUNNABLE CODE)
================================================================================

*/

void main() {
<<<<<<< Updated upstream
  runApp(
    Container(
      color: Colors.teal,
    ),
  );
=======
  runApp(Text("String"));
>>>>>>> Stashed changes
}

/*
================================================================================
2. মূল বিষয় পরিচিতি (TOPIC OVERVIEW)
================================================================================

<<<<<<< Updated upstream
📌 ENTRY POINT:
=======
📌 Entry Point-এর অবস্থান (Application Startup Flow):
   Dart Runtime ➔ main() ➔ runApp(rootWidget) ➔ Widget Tree
   ➔ MaterialApp / CupertinoApp ➔ Application UI
>>>>>>> Stashed changes

    Entry Point হলো একটি Application-এর শুরু হওয়ার নির্দিষ্ট স্থান।

<<<<<<< Updated upstream
    Dart Application-এর Entry Point হলো main() Function।

📌 MAIN() FUNCTION:

    - main() হলো Dart Program-এর Entry Point।
    - Application চালু হলে Dart Runtime প্রথমে main() Function execute করে।
    - Flutter Application-এর ক্ষেত্রে সাধারণত main() থেকে runApp() call করা হয়।
    - main() একটি Function, কোনো Widget নয়।

📌 RUNAPP() FUNCTION:

    - runApp() হলো Flutter Framework-এর একটি Function।
    - এটি একটি Widget গ্রহণ করে।
    - প্রদত্ত Widget-কে Application-এর Root Widget হিসেবে স্থাপন করে।
    - runApp() নিজে কোনো Widget বা Class নয়।

📌 ROOT WIDGET:

    - Root Widget হলো Widget Tree-এর প্রথম Widget।
    - runApp() যে Widget গ্রহণ করে সেটিই Root Widget হয়।
    - Root Widget থেকেই Application-এর Widget Tree তৈরি হয়।

📌 EXECUTION FLOW:

    Dart Runtime
         |
         v
       main()
         |
         v
       runApp()
         |
         v
     Root Widget
         |
         v
    Flutter UI Rendering
=======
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
>>>>>>> Stashed changes

================================================================================
3. BASIC SYNTAX
================================================================================

📌 A. main() FUNCTION

<<<<<<< Updated upstream
    void main() {
      // Application-এর শুরু
    }

    ব্যাখ্যা:
=======
void main() {
  // Type: void Function()
  // Parameters: নেই
  // Return: void
  // Purpose: Dart program execution শুরু করে।
  runApp(const EntryPointPracticeApp());
}
>>>>>>> Stashed changes

    void       = Function কোনো Value Return করে না।
    main()     = Application-এর Entry Point।
    { }        = Function-এর Body।

📌 B. runApp() FUNCTION

<<<<<<< Updated upstream
    runApp(
      Widget(),
    );

    ব্যাখ্যা:

    runApp()   = Flutter Framework-এর Function।
    Widget()   = Root হিসেবে ব্যবহৃত Widget।

📌 C. main() এবং runApp() একসাথে

    void main() {
      runApp(
        Container(
          color: Colors.teal,
        ),
      );
    }

================================================================================
4. CODE BREAKDOWN
================================================================================

📌 IMPORT STATEMENT

    import 'package:flutter/material.dart';

    - Flutter Material Design Library Import করে।
    - Container এবং Colors-এর মতো Widget ও API ব্যবহার করতে সাহায্য করে।

📌 MAIN FUNCTION
=======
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
>>>>>>> Stashed changes

    void main() {

    - main() Function ঘোষণা করে।
    - Application-এর Execution এখান থেকে শুরু হয়।

<<<<<<< Updated upstream
📌 RUNAPP FUNCTION

      runApp(

    - runApp() Function Call করে।
    - এর ভিতরে একটি Widget পাঠানো হয়।

📌 CONTAINER WIDGET

        Container(
          color: Colors.teal,
        ),

    - Container একটি Flutter Widget।
    - color Property দিয়ে Background Color নির্ধারণ করা হয়।
    - এখানে Container Root Widget হিসেবে ব্যবহৃত হয়েছে।

📌 FUNCTION CLOSING

      );
    }

    - ); দিয়ে runApp() Function Call শেষ হয়।
    - } দিয়ে main() Function শেষ হয়।
=======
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
>>>>>>> Stashed changes

================================================================================
5. CLASS, FUNCTION & RELATED API REFERENCE
================================================================================

📌 A. main()

<<<<<<< Updated upstream
    ধরন:
        Dart Function

    Syntax:
        void main()

    Return Type:
        void
=======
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
>>>>>>> Stashed changes

    Parameters:
        এই উদাহরণে কোনো Parameter নেই।

    কাজ:
        Dart Application-এর Execution শুরু করে।

    গুরুত্বপূর্ণ:
        main() কোনো Flutter Widget বা Class নয়।

<<<<<<< Updated upstream
-------------------------------------------------------------------------------

📌 B. runApp()

    ধরন:
        Flutter Framework Function

    Syntax:
        runApp(Widget app)

    Return Type:
        void

    Parameter:

        Name: app
        Type: Widget
        Required: Yes
        Default Value: নেই
=======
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
>>>>>>> Stashed changes

    কাজ:
        প্রদত্ত Widget-কে Flutter Application-এর Root হিসেবে স্থাপন করে।

    গুরুত্বপূর্ণ:
        - runApp() একটি Widget গ্রহণ করে।
        - যেকোনো উপযুক্ত Flutter Widget Root Widget হতে পারে।
        - runApp() কোনো Widget Class নয়।

-------------------------------------------------------------------------------

📌 C. Widget

    ধরন:
        Abstract Class

    Library:
        package:flutter/widgets.dart

    কাজ:
        Flutter-এর UI তৈরির মৌলিক ভিত্তি।

    গুরুত্বপূর্ণ:
        - Flutter-এর অধিকাংশ UI Element Widget দিয়ে তৈরি হয়।
        - runApp() এর Parameter Type হলো Widget।
        - Container, Text, Row, Column ইত্যাদি Widget-এর উদাহরণ।

-------------------------------------------------------------------------------

📌 D. Container

    ধরন:
        Widget Class

    Library:
        package:flutter/widgets.dart

    Constructor:

        Container({
          Key? key,
          AlignmentGeometry? alignment,
          EdgeInsetsGeometry? padding,
          Color? color,
          Decoration? decoration,
          Decoration? foregroundDecoration,
          double? width,
          double? height,
          BoxConstraints? constraints,
          EdgeInsetsGeometry? margin,
          Matrix4? transform,
          AlignmentGeometry? transformAlignment,
          Widget? child,
          Clip clipBehavior = Clip.none,
        })

    কাজ:
        একটি Box তৈরি করে যার মাধ্যমে Size, Color, Padding, Margin,
        Alignment, Decoration ইত্যাদি নির্ধারণ করা যায়।

    গুরুত্বপূর্ণ:
        Container-এর বিস্তারিত Properties ও Constructor পরবর্তী
        Container Widget Lesson-এ আলোচনা করা হবে।

-------------------------------------------------------------------------------

📌 E. Colors

    ধরন:
        Class

    Library:
        package:flutter/material.dart

    কাজ:
        Flutter-এর তৈরি বিভিন্ন Color Constant ব্যবহার করতে সাহায্য করে।

    উদাহরণ:

        Colors.teal
        Colors.red
        Colors.green
        Colors.black
        Colors.white

================================================================================
6. IMPORTANT NOTES
================================================================================

    1. Dart Application-এর Execution main() Function থেকে শুরু হয়।

    2. Flutter Application-এর UI চালু করতে সাধারণত runApp() ব্যবহার করা হয়।

    3. runApp() একটি Widget গ্রহণ করে।

    4. runApp() কোনো Widget বা Class নয়।

    5. main() এবং runApp() দুটি আলাদা Function।

    6. Root Widget হিসেবে Container, Text অথবা অন্য উপযুক্ত Widget ব্যবহার
       করা যায়।

    7. MaterialApp বা CupertinoApp ব্যবহার করা সব ক্ষেত্রে বাধ্যতামূলক নয়।

    8. Container-এর Properties এই Lesson-এর মূল বিষয় নয়।
       এগুলো Container Widget-এর নিজস্ব Lesson-এ বিস্তারিত আলোচনা করা হবে।

================================================================================
7. PRACTICE
================================================================================

    1. একটি main() Function লিখুন।

    2. main() Function-এর ভিতরে runApp() Call করুন।

    3. runApp()-এর ভিতরে Container Widget ব্যবহার করুন।

    4. Container-এর Color পরিবর্তন করুন।

    5. main() এবং runApp()-এর কাজের পার্থক্য লিখুন।

    6. Root Widget কী তা ব্যাখ্যা করুন।

================================================================================
END OF LESSON
================================================================================
*/
