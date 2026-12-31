import 'package:material_ui/material_ui.dart';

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
  runApp(Container(color: Colors.teal));
}

/*
================================================================================
2. মূল বিষয় পরিচিতি (TOPIC OVERVIEW)
================================================================================

📌 ENTRY POINT:

    Entry Point হলো একটি Application-এর Execution শুরু হওয়ার নির্দিষ্ট স্থান।

    - Dart Application-এর Entry Point হলো main() Function।
    - Flutter Application-এর Execution-ও main() Function থেকে শুরু হয়।

📌 MAIN() FUNCTION:

    - main() হলো Dart Program-এর Entry Point Function।
    - Application চালু হলে Dart Runtime main() Function Execute করে।
    - Flutter Application-এর ক্ষেত্রে সাধারণত main() থেকে runApp() Call করা হয়।
    - main() একটি Function, কোনো Widget বা Class নয়।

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
    main()     = Function-এর নাম এবং Application-এর Entry Point।
    { }        = Function-এর Body।

-------------------------------------------------------------------------------

📌 B. runApp() FUNCTION

    runApp(
      Widget(),
    );

    ব্যাখ্যা:

    runApp()   = Flutter Framework-এর Function।
    Widget()   = Application-এর Root হিসেবে ব্যবহৃত Widget।

-------------------------------------------------------------------------------

📌 C. main() এবং runApp() একসাথে

    void main() {
      runApp(
        Container(
          color: Colors.teal,
        ),
      );
    }

    ব্যাখ্যা:

    - main() Function থেকে runApp() Call করা হয়েছে।
    - runApp() একটি Container Widget গ্রহণ করেছে।
    - Container এখানে Application-এর Root Widget।

================================================================================
4. CODE BREAKDOWN
================================================================================

📌 A. IMPORT STATEMENT

    import 'package:material_ui/material_ui.dart';

    - Flutter Material Design Library Import করে।
    - Container এবং Colors-এর মতো Widget ও API ব্যবহার করতে সাহায্য করে।
    - Material Library-এর মাধ্যমে Flutter-এর অনেক প্রয়োজনীয় API পাওয়া যায়।

-------------------------------------------------------------------------------

📌 B. MAIN FUNCTION

    void main() {

    - main() Function ঘোষণা করে।
    - Dart Application-এর Execution এখান থেকে শুরু হয়।
    - Flutter Application-এর Entry Point হিসেবে কাজ করে।

-------------------------------------------------------------------------------

📌 C. RUNAPP FUNCTION

      runApp(

    - Flutter Framework-এর runApp() Function Call করে।
    - এর ভিতরে একটি Widget পাঠানো হয়।
    - প্রদত্ত Widget-কে Root হিসেবে স্থাপন করে।

-------------------------------------------------------------------------------

📌 D. CONTAINER WIDGET

        Container(
          color: Colors.teal,
        ),

    - Container একটি Flutter Widget।
    - color Property দিয়ে Background Color নির্ধারণ করা হয়।
    - এখানে Container Root Widget হিসেবে ব্যবহৃত হয়েছে।

-------------------------------------------------------------------------------

📌 E. FUNCTION CLOSING

      );
    }

    - ); দিয়ে runApp() Function Call শেষ হয়।
    - } দিয়ে main() Function শেষ হয়।

-------------------------------------------------------------------------------

📌 F. EXECUTION SEQUENCE

    1. Dart Runtime main() Function Execute করে।
    2. main() থেকে runApp() Call হয়।
    3. runApp() Container Widget গ্রহণ করে।
    4. Container Application-এর Root Widget হয়।
    5. Flutter Framework UI তৈরি ও প্রদর্শনের কাজ শুরু করে।

================================================================================
5. CLASS, FUNCTION & RELATED API REFERENCE
================================================================================

📌 A. main()

    ধরন:
        Dart Function

    Library:
        dart:core

    Syntax:
        void main()

    Return Type:
        void

    Parameters:
        এই উদাহরণে কোনো Parameter নেই।

    কাজ:
        Dart Application-এর Execution শুরু করে।

    গুরুত্বপূর্ণ:
        - main() Dart Language-এর Entry Point।
        - এটি কোনো Flutter Widget বা Class নয়।
        - dart:core Library Automatically Available।
          তাই এটি আলাদাভাবে Import করতে হয় না।

-------------------------------------------------------------------------------

📌 B. runApp()

    ধরন:
        Flutter Framework Function

    Library:
        package:flutter/widgets.dart

    Syntax:
        runApp(Widget app)

    Return Type:
        void

    Parameter:

        Name: app
        Type: Widget
        Required: Yes

    কাজ:
        প্রদত্ত Widget-কে Flutter Application-এর Root হিসেবে স্থাপন করে।

    গুরুত্বপূর্ণ:
        - runApp() একটি Widget গ্রহণ করে।
        - উপযুক্ত Flutter Widget Root Widget হিসেবে ব্যবহার করা যায়।
        - runApp() কোনো Widget Class নয়।

-------------------------------------------------------------------------------

📌 C. Widget

    ধরন:
        Abstract Class

    Library:
        package:flutter/widgets.dart

    কাজ:
        Flutter UI তৈরির মৌলিক ভিত্তি।

    গুরুত্বপূর্ণ:
        - Flutter UI Widget দিয়ে তৈরি হয়।
        - runApp() এর Parameter Type হলো Widget।
        - Container, Text, Row, Column ইত্যাদি Widget-এর উদাহরণ।

-------------------------------------------------------------------------------

📌 D. Container

    ধরন:
        Widget Class

    Library:
        package:flutter/widgets.dart

    কাজ:
        একটি Box তৈরি করে যার মাধ্যমে Size, Color, Padding, Margin,
        Alignment, Decoration ইত্যাদি নির্ধারণ করা যায়।

    গুরুত্বপূর্ণ:
        Container-এর বিস্তারিত Constructor ও Properties তার নিজস্ব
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

    8. dart:core Library Automatically Available; আলাদাভাবে Import করতে হয় না।

    9. Container-এর Properties এই Lesson-এর মূল বিষয় নয়।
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

    7. Flutter Application-এর Execution Flow লিখুন।

================================================================================
END OF LESSON
================================================================================
*/
