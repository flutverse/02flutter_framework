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

    Entry Point হলো একটি Application-এর শুরু হওয়ার নির্দিষ্ট স্থান।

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

================================================================================
3. BASIC SYNTAX
================================================================================

📌 A. main() FUNCTION

    void main() {
      // Application-এর শুরু
    }

    ব্যাখ্যা:

    void       = Function কোনো Value Return করে না।
    main()     = Application-এর Entry Point।
    { }        = Function-এর Body।

📌 B. runApp() FUNCTION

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

    গুরুত্বপূর্ণ:
        main() কোনো Flutter Widget বা Class নয়।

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
