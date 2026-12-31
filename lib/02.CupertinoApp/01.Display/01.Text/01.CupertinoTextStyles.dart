// File: 01.CupertinoTextStyles.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoTypographyApp());

class CupertinoTypographyApp extends StatelessWidget {
  const CupertinoTypographyApp({super.key});

  @override
  Widget build(BuildContext context) => CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: const CupertinoThemeData(
      primaryColor: CupertinoColors.systemTeal,
      textTheme: CupertinoTextThemeData(
        // সাধারণ Cupertino text-এর style।
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
        // Navigation bar-এর title-এর style।
        navTitleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    home: const CupertinoTypographyPage(),
  );
}

class CupertinoTypographyPage extends StatelessWidget {
  const CupertinoTypographyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = CupertinoTheme.of(context).textTheme;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Typography'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('সাধারণ Cupertino Text', style: textTheme.textStyle),
              const SizedBox(height: 12),
              Text(
                'Navigation Title Style',
                style: textTheme.navTitleTextStyle,
              ),
              const SizedBox(height: 12),
              Text(
                'Primary color: theme-এর action ও accent রং',
                style: textTheme.textStyle.copyWith(
                  color: CupertinoTheme.of(context).primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে CupertinoApp-এর theme property দিয়ে CupertinoThemeData সেট করা
হয়েছে। CupertinoTextThemeData সাধারণ লেখা এবং navigation title-এর typography
নিয়ন্ত্রণ করে। CupertinoTheme.of(context) দিয়ে descendant widget-এ theme
পড়া হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoApp:
   - iOS-style application-এর root widget।
   - theme property-তে CupertinoThemeData গ্রহণ করে।

2. CupertinoThemeData:
   - primaryColor দিয়ে Cupertino interface-এর প্রধান accent color নির্ধারণ করে।
   - textTheme দিয়ে CupertinoTextThemeData সরবরাহ করে।

3. CupertinoTextThemeData:
   - textStyle সাধারণ Cupertino text-এর default style নির্ধারণ করে।
   - navTitleTextStyle navigation bar title-এর typography নির্ধারণ করে।

4. CupertinoTheme.of(context):
   - বর্তমান BuildContext-এর কাছের Cupertino theme খুঁজে দেয়।
   - textTheme থেকে নির্দিষ্ট TextStyle নেওয়া যায়।

5. Text:
   - style property-তে পাওয়া TextStyle প্রয়োগ করে।
   - copyWith() দিয়ে মূল style না বদলে নির্দিষ্ট property পরিবর্তন করা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTEXTTHEMEDATA
================================================================================

📌 পরিচিতি:
CupertinoTextThemeData হলো Cupertino UI-এর typography configuration class।
এটি নিজে Widget নয়; CupertinoThemeData-এর textTheme property-তে ব্যবহার হয়।

📌 মূল কাজ:
- সাধারণ text-এর default appearance নির্ধারণ করা।
- Navigation title, action, tab label এবং picker-এর মতো Cupertino
  component-গুলোর জন্য আলাদা text style নির্ধারণ করা।
- একই theme-এর অধীন একাধিক screen-এ সামঞ্জস্যপূর্ণ typography রাখা।

📌 গুরুত্বপূর্ণ পার্থক্য:
- CupertinoTextThemeData: text style-এর collection।
- CupertinoThemeData: Cupertino app-এর সামগ্রিক theme configuration।
- CupertinoTheme: theme descendant widget-এ সরবরাহ করে।
- CupertinoTextStyles নামে Flutter-এর কোনো standard class নেই; এই lesson-এ
  সঠিক API হলো CupertinoTextThemeData।

📌 Theme scope:
CupertinoApp-এর theme দিয়ে দেওয়া style তার descendant Cupertino widget-গুলো
ব্যবহার করতে পারে। কোনো Text-এ style সরাসরি দিলে সেই local style theme-এর
default style-কে অগ্রাধিকার দিয়ে override করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOTEXTTHEMEDATA
================================================================================

Constructor:
CupertinoTextThemeData({
  Color? primaryColor,
  TextStyle? textStyle,
  TextStyle? actionTextStyle,
  TextStyle? tabLabelTextStyle,
  TextStyle? navTitleTextStyle,
  TextStyle? navLargeTitleTextStyle,
  TextStyle? navActionTextStyle,
  TextStyle? pickerTextStyle,
  TextStyle? dateTimePickerTextStyle,
  TextStyle? timerPickerTextStyle,
})

প্রধান properties:
- primaryColor: text theme-এর সঙ্গে সম্পর্কিত primary color।
- textStyle: সাধারণ Cupertino text-এর style।
- actionTextStyle: action text-এর style।
- tabLabelTextStyle: tab bar label-এর style।
- navTitleTextStyle: navigation bar title-এর style।
- navLargeTitleTextStyle: large navigation title-এর style।
- navActionTextStyle: navigation bar-এর action item-এর style।
- pickerTextStyle: picker-এর text style।
- dateTimePickerTextStyle: date/time picker-এর text style।
- timerPickerTextStyle: timer picker-এর text style।

নোট:
Theme data-র property-গুলোর default style Flutter SDK version অনুযায়ী
পরিবর্তিত হতে পারে। নিজের ব্যবহৃত SDK-এর API documentation যাচাই করুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoThemeData
   - Constructor: CupertinoThemeData(...)
   - textTheme: CupertinoTextThemeData গ্রহণ করে।
   - primaryColor: Cupertino interface-এর primary accent color।

2. CupertinoTheme
   - CupertinoTheme.of(BuildContext context): কাছের Cupertino theme ফেরত দেয়।
   - inherited theme-এর configuration descendant widget-এ সরবরাহ করে।

3. TextStyle
   - fontSize: লেখার আকার।
   - fontWeight: লেখার পুরুত্ব।
   - color: লেখার রং।
   - copyWith(...): বিদ্যমান style-এর নির্বাচিত property পরিবর্তন করে নতুন
     TextStyle তৈরি করে।

4. CupertinoApp
   - theme: CupertinoThemeData নির্ধারণ করে।
   - home: application-এর প্রথম screen নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Theme-এর textStyle পরিবর্তন করে একাধিক Text widget-এ প্রভাব পর্যবেক্ষণ করুন।

B. navTitleTextStyle এবং textStyle-এর fontSize ও fontWeight আলাদা করে
   পরিবর্তন করুন।

C. copyWith(color: ...) ব্যবহার করে theme থেকে পাওয়া style-এর একটি local
   variation তৈরি করুন।

D. CupertinoApp-এর theme পরিবর্তন করে সব descendant screen-এ typography
   কীভাবে বদলায় তা পরীক্ষা করুন।

E. কোনো Text-এ explicit style দিলে theme-এর style-এর সঙ্গে পার্থক্য লক্ষ্য করুন।

F. Dark ও light appearance-এ readable contrast এবং accessibility যাচাই করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoTextThemeData: Cupertino text style-এর collection।
- CupertinoThemeData: Cupertino theme configuration।
- CupertinoTheme: descendant widget-এ theme সরবরাহ করে।
- CupertinoApp: Cupertino application-এর root।
- CupertinoPageScaffold: iOS-style page layout।
- CupertinoNavigationBar: navigation title ও action দেখায়।
- Text: নির্দিষ্ট TextStyle দিয়ে লেখা প্রদর্শন করে।
- TextStyle: typography-এর individual property ধারণ করে।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Section 1-এর example run করে textTheme.textStyle শনাক্ত করুন।
2. navTitleTextStyle-এর fontSize ও fontWeight পরিবর্তন করুন।
3. actionTextStyle এবং tabLabelTextStyle-এর জন্য custom style নির্ধারণ করুন।
4. CupertinoTheme.of(context) দিয়ে theme-এর primaryColor পড়ুন।
5. একটি দ্বিতীয় page তৈরি করে একই CupertinoApp theme ব্যবহার করুন।
6. Explicit TextStyle এবং inherited theme style-এর পার্থক্য পরীক্ষা করুন।
7. Light ও dark appearance-এ typography-এর contrast যাচাই করুন।

================================================================================
*/
