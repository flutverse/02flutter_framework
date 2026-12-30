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
    Flutter Application কোথা থেকে শুরু হয় এবং কীভাবে Root Widget
    Flutter Framework-এ দেওয়া হয় তা জানা।

সম্পর্কিত লাইব্রেরি:
    dart:core
    package:flutter/widgets.dart
    package:flutter/material.dart
    package:flutter/cupertino.dart

================================================================================
1. সম্পূর্ণ কার্যকর কোড (COMPLETE RUNNABLE CODE)
================================================================================
*/

void main() {
  runApp(
    Container(
      color: Colors.teal,
    ),
  );
}

/*
================================================================================
2. মূল বিষয় পরিচিতি (TOPIC OVERVIEW)
================================================================================

📌 ENTRY POINT:

    Entry Point হলো Application-এর শুরু হওয়ার নির্দিষ্ট স্থান।
    Dart Application-এর Entry Point হলো main() Function।

📌 main() FUNCTION:

    - main() হলো Dart Program-এর Entry Point।
    - Application চালু হলে Dart Runtime main() Function execute করে।
    - Flutter Application-এ সাধারণত main() থেকে runApp() call করা হয়।
    - main() একটি Dart Function; এটি কোনো Widget নয়।

📌 runApp() FUNCTION:

    - runApp() হলো Flutter Framework-এর Function।
    - এটি একটি Widget গ্রহণ করে।
    - প্রদত্ত Widget-কে Widget Tree-এর Root হিসেবে attach করে।
    - runApp() নিজে কোনো Widget বা Class নয়।

📌 ROOT WIDGET:

    - Root Widget হলো Widget Tree-এর প্রথম Widget।
    - runApp() যে Widget গ্রহণ করে সেটিই Root Widget।
    - MaterialApp, CupertinoApp, WidgetsApp অথবা অন্য উপযুক্ত Widget
      Root হিসেবে ব্যবহার করা যায়।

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
     Widget Tree
         |
         v
     Flutter UI

================================================================================
3. BASIC SYNTAX
================================================================================

📌 A. main() FUNCTION

    void main() {
      // Application-এর শুরু
    }

    void   = Function কোনো Value Return করে না।
    main() = Dart Application-এর Entry Point।

📌 B. runApp() FUNCTION

    runApp(
      Widget(),
    );

    runApp() = Flutter Framework-এর Function।
    Widget() = Root হিসেবে ব্যবহৃত Widget।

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
    - Material এবং Widgets API ব্যবহার করতে সাহায্য করে।

📌 MAIN FUNCTION

    void main() {

    - main() Function ঘোষণা করে।
    - Application-এর Execution এখান থেকে শুরু হয়।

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

================================================================================
5. CLASS, FUNCTION & RELATED API REFERENCE
================================================================================

📌 A. main()

    ধরন:
        Dart Function

    Syntax:
        void main()

    Return Type:
        void

    Parameters:
        এই উদাহরণে কোনো Parameter নেই।

    কাজ:
        Dart Application-এর Execution শুরু করে।

    নোট:
        Dart-এর main() Function চাইলে Command-line Arguments-ও গ্রহণ
        করতে পারে। এই Flutter উদাহরণে সেগুলো ব্যবহার করা হয়নি।

-------------------------------------------------------------------------------

📌 B. runApp()

    ধরন:
        Flutter Framework Function

    Library:
        package:flutter/widgets.dart

    Syntax:
        void runApp(Widget app)

    Return Type:
        void

    Parameter:

        Name: app
        Type: Widget
        Required: Yes
        Default Value: নেই

    কাজ:
        প্রদত্ত Widget-কে Flutter Widget Tree-এর Root হিসেবে attach করে।

-------------------------------------------------------------------------------

📌 C. Widget

    ধরন:
        Abstract Class

    Library:
        package:flutter/widgets.dart

    কাজ:
        Flutter UI তৈরির মৌলিক ভিত্তি।
        Flutter-এর UI Element-গুলো Widget দিয়ে গঠিত হয়।

    উদাহরণ:
        Text
        Container
        Center
        Row
        Column
        MaterialApp
        CupertinoApp

-------------------------------------------------------------------------------

📌 D. MaterialApp

    ধরন:
        Widget Class

    Library:
        package:flutter/material.dart

    Constructor:
        MaterialApp({
          Key? key,
          GlobalKey<NavigatorState>? navigatorKey,
          Widget? home,
          Map<String, WidgetBuilder> routes = const <String, WidgetBuilder>{},
          String? initialRoute,
          RouteFactory? onGenerateRoute,
          ThemeData? theme,
          ThemeData? darkTheme,
          ThemeMode themeMode = ThemeMode.system,
          String? title,
          bool debugShowCheckedModeBanner = true,
        })

    কাজ:
        Material Design ভিত্তিক Flutter Application-এর প্রয়োজনীয়
        configuration ও navigation infrastructure প্রদান করে।

    গুরুত্বপূর্ণ:
        এটি সাধারণত runApp()-এর Root Widget হিসেবে ব্যবহৃত হয়।
        এখানে দেখানো Constructor Parameter-গুলো নির্বাচিত গুরুত্বপূর্ণ
        Parameter; সম্পূর্ণ API তালিকা নয়।

-------------------------------------------------------------------------------

📌 E. CupertinoApp

    ধরন:
        Widget Class

    Library:
        package:flutter/cupertino.dart

    কাজ:
        iOS-style Flutter Application-এর configuration ও navigation
        infrastructure প্রদান করে।

    গুরুত্বপূর্ণ:
        এটি runApp()-এর Root Widget হিসেবে ব্যবহার করা যায়।

-------------------------------------------------------------------------------

📌 F. WidgetsApp

    ধরন:
        Widget Class

    Library:
        package:flutter/widgets.dart

    কাজ:
        Material বা Cupertino Design System ছাড়াই Flutter Application-এর
        প্রয়োজনীয় low-level infrastructure প্রদান করে।

    গুরুত্বপূর্ণ:
        এটি MaterialApp ও CupertinoApp-এর তুলনায় low-level application
        Widget।

-------------------------------------------------------------------------------

📌 G. WidgetsFlutterBinding.ensureInitialized()

    ধরন:
        Static Method

    Library:
        package:flutter/widgets.dart

    Syntax:
        WidgetsFlutterBinding.ensureInitialized()

    Return Type:
        WidgetsBinding

    Parameters:
        নেই।

    কাজ:
        Flutter Framework-এর Binding initialize হয়েছে কি না নিশ্চিত করে।

    কখন প্রয়োজন:
        runApp() call করার আগে Plugin বা Platform Channel-নির্ভর
        initialization করতে হলে এটি প্রয়োজন হতে পারে।

    নোট:
        সাধারণ Flutter Application-এ শুধু runApp() call করার জন্য
        আলাদাভাবে এটি লিখতে হয় না।

================================================================================
6. ROOT WIDGET EXAMPLES
================================================================================

📌 A. Container as Root Widget

    void main() {
      runApp(
        Container(
          color: Colors.teal,
        ),
      );
    }

📌 B. MaterialApp as Root Widget

    void main() {
      runApp(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Text('Hello Flutter'),
            ),
          ),
        ),
      );
    }

📌 C. Separate Root Widget Class

    void main() {
      runApp(const MyApp());
    }

    class MyApp extends StatelessWidget {
      const MyApp({super.key});

      @override
      Widget build(BuildContext context) {
        return const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Text('Hello Flutter'),
            ),
          ),
        );
      }
    }

📌 D. Different Root Application Widgets

    // Material Design Application
    runApp(const MaterialApp());

    // iOS-style Application
    runApp(const CupertinoApp());

    // Low-level Widgets Application
    runApp(
      const WidgetsApp(
        color: Color(0xFF008577),
        home: Placeholder(),
      ),
    );

================================================================================
7. IMPORTANT NOTES
================================================================================

    1. Dart Application-এর Execution main() Function থেকে শুরু হয়।

    2. Flutter UI চালু করতে সাধারণত runApp() ব্যবহার করা হয়।

    3. runApp() একটি Widget গ্রহণ করে।

    4. main() এবং runApp() দুটি আলাদা Function।

    5. MaterialApp বা CupertinoApp ব্যবহার করা সব ক্ষেত্রে বাধ্যতামূলক নয়।

    6. runApp() সরাসরি Container বা Text-এর মতো Widget-ও গ্রহণ করতে পারে।

    7. WidgetsFlutterBinding.ensureInitialized() সব Application-এ
       বাধ্যতামূলক নয়।

    8. Container-এর বিস্তারিত Properties ও Constructor তার নিজস্ব
       Widget Lesson-এ আলোচনা করা হবে।

================================================================================
8. PRACTICE
================================================================================

    1. একটি main() Function লিখুন।

    2. main() Function-এর ভিতরে runApp() Call করুন।

    3. runApp()-এর ভিতরে Container Widget ব্যবহার করুন।

    4. Container-এর Color পরিবর্তন করুন।

    5. MaterialApp-কে Root Widget হিসেবে ব্যবহার করুন।

    6. main() এবং runApp()-এর কাজের পার্থক্য লিখুন।

    7. Root Widget কী তা ব্যাখ্যা করুন।

================================================================================
END OF LESSON
================================================================================
*/
