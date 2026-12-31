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
        appBar: AppBar(title: const Text('Theme Platform Context')),
        body: Center(
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            ),
            child: Builder(
              builder: (context) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text('Platform: ${Theme.of(context).platform}'),
                  ),
                );
              },
            ),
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

এই উদাহরণে Theme widget ব্যবহার করে একটি নতুন Theme তৈরি করা হয়েছে।

Builder widget-এর মাধ্যমে নতুন Theme-এর অধীনে BuildContext পাওয়া হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MaterialApp
   - Material Design application তৈরি করে।
   - Application-এর জন্য default Theme প্রদান করে।

2. Theme.of(context)
   - বর্তমান BuildContext-এর নিকটবর্তী ThemeData প্রদান করে।

3. copyWith()
   - বিদ্যমান ThemeData-এর নির্দিষ্ট property পরিবর্তন করে নতুন ThemeData তৈরি করে।
   - এখানে colorScheme পরিবর্তন করা হয়েছে।

4. ColorScheme.fromSeed()
   - একটি seed color থেকে ColorScheme তৈরি করে।

5. Theme
   - data property দিয়ে নতুন ThemeData নির্ধারণ করে।
   - child-এর জন্য নতুন Theme context তৈরি করে।

6. Builder
   - নতুন BuildContext প্রদান করে।
   - এই context দিয়ে নতুন Theme access করা যায়।

7. Card
   - Material Design card তৈরি করে।

8. Padding
   - child-এর চারপাশে নির্দিষ্ট space তৈরি করে।

9. Text
   - Theme-এর platform value প্রদর্শন করে।

গুরুত্বপূর্ণ:
Theme-এর child-এর মধ্যে বাইরের context ব্যবহার করলে নতুন Theme পাওয়া যাবে না।
Builder-এর context ব্যবহার করলে নতুন Theme পাওয়া যাবে।

================================================================================
03. LEARNING TOPIC – THEME PLATFORM CONTEXT
================================================================================

Theme Platform Context বলতে BuildContext-এর মাধ্যমে বর্তমান Theme
এবং তার configuration access করাকে বোঝায়।

Theme:
- Flutter-এর একটি Widget।
- Child widget-গুলোর জন্য ThemeData সরবরাহ করে।
- Theme configuration পরিবর্তন বা override করতে ব্যবহৃত হয়।

ThemeData:
- Theme-এর configuration ধারণ করে।
- Color, typography, platform এবং অন্যান্য Material Design style নির্ধারণ করে।

BuildContext:
- Widget tree-তে একটি widget-এর অবস্থান নির্দেশ করে।
- Theme.of(context) ব্যবহার করে ancestor ThemeData পাওয়া যায়।

Theme.of(context):

  ThemeData theme = Theme.of(context);

এটি বর্তমান context-এর নিকটবর্তী ThemeData প্রদান করে।

Theme context-এর গুরুত্বপূর্ণ নিয়ম:

1. Theme widget তার child-এর জন্য নতুন Theme সরবরাহ করে।
2. Theme.of(context) ancestor Theme খুঁজে।
3. নিজের Theme widget-এর বাইরে তৈরি context নতুন Theme access করতে পারে না।
4. Builder নতুন context তৈরি করে।
5. নতুন context Theme-এর child subtree-এর মধ্যে থাকলে নতুন Theme পাওয়া যায়।

Theme Platform Configuration:

ThemeData(
  platform: TargetPlatform.android,
)

এভাবে ThemeData-এর platform নির্ধারণ করা যায়।

Platform access:

Theme.of(context).platform

এটি বর্তমান ThemeData-এর platform প্রদান করে।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Theme

   Constructor:

     Theme({
       Key? key,
       required ThemeData data,
       bool isMaterialAppTheme = false,
       required Widget child,
     })

   Properties:

     data
       - Child widget-এর জন্য ThemeData নির্ধারণ করে।

     isMaterialAppTheme
       - Theme-টি MaterialApp-এর Theme কি না তা নির্দেশ করে।

     child
       - যে Widget-এর জন্য Theme প্রয়োগ করা হবে।

   Static method:

     Theme.of(BuildContext context)
       - বর্তমান context-এর ThemeData প্রদান করে।

     Theme.maybeOf(BuildContext context)
       - Theme পাওয়া গেলে ThemeData প্রদান করে।
       - না পাওয়া গেলে null প্রদান করে।

2. ThemeData

   Constructor:

     ThemeData({
       Brightness? brightness,
       Color? canvasColor,
       ColorScheme? colorScheme,
       Color? dividerColor,
       TargetPlatform? platform,
       TextTheme? textTheme,
       ...
     })

   গুরুত্বপূর্ণ properties:

     brightness
       - Light অথবা Dark brightness নির্ধারণ করে।

     colorScheme
       - Application-এর color system নির্ধারণ করে।

     platform
       - Theme-এর target platform নির্ধারণ করে।

     textTheme
       - Text-এর typography configuration নির্ধারণ করে।

     scaffoldBackgroundColor
       - Scaffold-এর background color নির্ধারণ করে।

     appBarTheme
       - AppBar-এর default theme নির্ধারণ করে।

     cardTheme
       - Card-এর default theme নির্ধারণ করে।

   Important method:

     copyWith()
       - বিদ্যমান ThemeData থেকে পরিবর্তিত ThemeData তৈরি করে।

3. ColorScheme.fromSeed()

   - Seed color থেকে Material ColorScheme তৈরি করে।

   Example:

     ColorScheme.fromSeed(
       seedColor: Colors.teal,
     )

================================================================================
05. RELATED API REFERENCE
================================================================================

1. BuildContext

   - Widget tree-তে widget-এর অবস্থান নির্দেশ করে।
   - Theme, MediaQuery এবং Navigator access করতে ব্যবহৃত হয়।

2. Builder

   - নতুন BuildContext প্রদান করে।
   - নতুন context-এর মাধ্যমে ancestor widget access করা যায়।

3. Theme.of(context)

   - বর্তমান context-এর ThemeData প্রদান করে।

4. Theme.maybeOf(context)

   - Theme পাওয়া গেলে ThemeData প্রদান করে।
   - Theme না থাকলে null প্রদান করে।

5. DefaultTextStyle.of(context)

   - বর্তমান context-এর DefaultTextStyle প্রদান করে।

6. MaterialApp

   - Application-এর Material theme configuration সরবরাহ করে।

7. ThemeMode

   - Theme selection-এর mode নির্ধারণ করে।
   - Values:
       ThemeMode.system
       ThemeMode.light
       ThemeMode.dark

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Theme পরিবর্তন:

   Theme(
     data: ThemeData(
       colorScheme: ColorScheme.fromSeed(
         seedColor: Colors.teal,
       ),
     ),
     child: const Text('Custom Theme'),
   )

B. Existing Theme পরিবর্তন:

   Theme(
     data: Theme.of(context).copyWith(
       platform: TargetPlatform.iOS,
     ),
     child: const Text('iOS Theme'),
   )

C. Theme access:

   final theme = Theme.of(context);

   print(theme.platform);
   print(theme.brightness);
   print(theme.colorScheme.primary);

D. Builder দিয়ে Theme access:

   Theme(
     data: ThemeData(
       colorScheme: ColorScheme.fromSeed(
         seedColor: Colors.teal,
       ),
     ),
     child: Builder(
       builder: (context) {
         return Text(
           Theme.of(context).colorScheme.primary.toString(),
         );
       },
     ),
   )

E. Important Notes:

   - Theme widget নিজে ThemeData তৈরি করে না।
   - ThemeData হলো Theme configuration।
   - Theme.of(context) ancestor Theme অনুসন্ধান করে।
   - Builder নতুন BuildContext তৈরি করে।
   - copyWith() মূল ThemeData পরিবর্তন না করে নতুন configuration তৈরি করে।
   - Theme পরিবর্তিত হলে নির্ভরশীল widget rebuild হতে পারে।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Theme
   - Theme সরবরাহ ও access করার Widget।

2. ThemeData
   - Material Theme configuration class।

3. BuildContext
   - Widget tree-এর অবস্থান নির্দেশ করে।

4. Builder
   - নতুন BuildContext সরবরাহ করে।

5. ColorScheme
   - Material Design color system।

6. TextTheme
   - Text typography configuration।

7. MaterialApp
   - Material application root widget।

8. ThemeMode
   - Light, Dark অথবা System theme mode।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Theme.of(context) ব্যবহার করে brightness দেখান।
2. ThemeData-এর platform পরিবর্তন করুন।
3. ColorScheme.fromSeed() দিয়ে teal theme তৈরি করুন।
4. ThemeData.copyWith() ব্যবহার করুন।
5. Builder ছাড়া এবং Builder ব্যবহার করে Theme access তুলনা করুন।
6. Theme.maybeOf(context) ব্যবহার করে পরীক্ষা করুন।
7. একটি custom Theme তৈরি করে তার child widget-এ প্রয়োগ করুন।

================================================================================
*/
