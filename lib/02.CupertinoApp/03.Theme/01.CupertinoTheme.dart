// File: 01.CupertinoTheme.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoThemeApp());

class CupertinoThemeApp extends StatelessWidget {
  const CupertinoThemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.systemTeal,
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
      ),
      home: const ThemePage(),
    );
  }
}

class ThemePage extends StatelessWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cupertino Theme'),
      ),
      child: SafeArea(
        child: Center(
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.primaryColor.withAlpha(120),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Cupertino theme is active',
                  style: theme.textTheme.navTitleTextStyle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                CupertinoButton.filled(
                  onPressed: () {
                    showCupertinoDialog<void>(
                      context: context,
                      builder: (dialogContext) => CupertinoAlertDialog(
                        title: const Text('Theme example'),
                        content: const Text(
                          'This button uses the theme primary color.',
                        ),
                        actions: [
                          CupertinoDialogAction(
                            onPressed: () =>
                                Navigator.of(dialogContext).pop(),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ],
            ),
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
হয়েছে। ThemePage-এ CupertinoTheme.of(context) ব্যবহার করে theme-এর রং ও
text style নেওয়া হয়েছে। Button চাপলে একটি dialog খুলবে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp হলো Cupertino application-এর root।
2. theme property-তে CupertinoThemeData দেওয়া হয়েছে।
3. CupertinoThemeData-তে brightness, primaryColor এবং
   scaffoldBackgroundColor নির্ধারণ করা হয়েছে।
4. CupertinoTheme.of(context) নিকটবর্তী CupertinoTheme থেকে theme data নেয়।
5. theme.textTheme.navTitleTextStyle navigation title-এর text style দেয়।
6. CupertinoButton.filled theme-এর primary color ব্যবহার করে filled button
   তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTHEME
================================================================================
CupertinoTheme iOS-ধাঁচের widget-গুলোর জন্য theme configuration সরবরাহ করে।
CupertinoApp-এর theme property দিয়ে পুরো app-এর theme নির্ধারণ করা যায়।
নির্দিষ্ট subtree-তে আলাদা theme দিতে CupertinoTheme(data: ..., child: ...)
ব্যবহার করা যায়। Descendant widget-এ CupertinoTheme.of(context) দিয়ে
নিকটবর্তী theme data পাওয়া যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoTheme:
- CupertinoTheme(data: CupertinoThemeData, child: Widget): নির্দিষ্ট subtree-তে
  Cupertino theme প্রয়োগ করে।
- CupertinoTheme.of(BuildContext context): বর্তমান context-এর theme data দেয়।
- CupertinoTheme.brightnessOf(BuildContext context) → Brightness: Cupertino widget-এর
  effective brightness দেয়।
- CupertinoTheme.maybeBrightnessOf(BuildContext context) → Brightness?: effective
  brightness দেয়; নির্ধারণ করা না গেলে null।

CupertinoApp-এর সংশ্লিষ্ট parameter:
- theme: CupertinoThemeData?; app-এর top-level Cupertino theme।

📌 CupertinoApp-এর MaterialApp-এর মতো darkTheme বা themeMode parameter নেই।
   CupertinoThemeData.brightness null থাকলে effective brightness system/MediaQuery
   থেকে নির্ধারিত হয়; আলাদা light/dark configuration নিজে manage করতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
CupertinoThemeData-এর গুরুত্বপূর্ণ properties:
- brightness: Brightness?; light বা dark appearance।
- primaryColor: Color; প্রধান action ও accent color।
- scaffoldBackgroundColor: Color; CupertinoPageScaffold-এর background।
- textTheme: CupertinoTextThemeData; Cupertino text styles।
- barBackgroundColor: Color; navigation bar-এর background।
- applyThemeToAll: bool; supported Cupertino widgets-এ theme প্রয়োগের আচরণ নিয়ন্ত্রণ করে।

অন্যান্য:
- CupertinoTheme.of(context): theme data access।
- CupertinoColors: Cupertino palette।
- CupertinoTextThemeData: Cupertino text style configuration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- primaryColor পরিবর্তন করে button-এর রং পর্যবেক্ষণ করুন।
- brightness: Brightness.dark দিয়ে dark theme পরীক্ষা করুন।
- CupertinoApp-এর theme ও darkTheme আলাদা করে নির্ধারণ করুন।
- CupertinoTheme দিয়ে একটি নির্দিষ্ট child subtree-তে আলাদা theme প্রয়োগ করুন।
- CupertinoTheme.of(context) সবসময় theme provider-এর descendant context থেকে
  কল করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTheme
- CupertinoThemeData
- CupertinoApp
- CupertinoPageScaffold
- CupertinoTextThemeData
- CupertinoColors
- BuildContext
- Brightness

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. primaryColor systemTeal থেকে অন্য Cupertino color-এ পরিবর্তন করুন।
2. brightness light ও dark করে পার্থক্য পর্যবেক্ষণ করুন।
3. navTitleTextStyle-এর বদলে textTheme-এর অন্য style ব্যবহার করুন।
4. একটি child subtree-তে পৃথক CupertinoTheme প্রয়োগ করুন।
5. theme ও darkTheme দিয়ে app-level theme configuration তৈরি করুন।
================================================================================
*/
