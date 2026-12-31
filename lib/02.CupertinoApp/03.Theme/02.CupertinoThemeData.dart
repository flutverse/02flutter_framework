// File: 02.CupertinoThemeData.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const ThemeDataApp());

class ThemeDataApp extends StatelessWidget {
  const ThemeDataApp({super.key});

  @override
  Widget build(BuildContext context) {
    const data = CupertinoThemeData(
      brightness: Brightness.dark,
      primaryColor: CupertinoColors.systemTeal,
      scaffoldBackgroundColor: CupertinoColors.black,
      barBackgroundColor: CupertinoColors.darkBackgroundGray,
      textTheme: CupertinoTextThemeData(
        textStyle: TextStyle(fontSize: 17, color: CupertinoColors.white),
        navTitleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: CupertinoColors.white,
        ),
      ),
    );

    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: data,
      home: ThemeDataPage(),
    );
  }
}

class ThemeDataPage extends StatelessWidget {
  const ThemeDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Theme Data'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Custom text style', style: theme.textTheme.textStyle),
              const SizedBox(height: 12),
              Text(
                'Configured navigation title style',
                style: theme.textTheme.navTitleTextStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              CupertinoButton.filled(
                onPressed: () => showCupertinoDialog<void>(
                  context: context,
                  builder: (dialogContext) => CupertinoAlertDialog(
                    title: const Text('CupertinoThemeData'),
                    content: const Text('Theme configuration is active.'),
                    actions: [
                      CupertinoDialogAction(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                ),
                child: const Text('Show details'),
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
CupertinoThemeData দিয়ে app-এর brightness, primary color, background এবং
typography configure করা হয়েছে। UI-তে configured text style ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoThemeData একটি immutable theme configuration object।
2. CupertinoApp-এর theme property-তে এটি দেওয়া হয়েছে।
3. brightness dark appearance নির্দেশ করে।
4. primaryColor প্রধান action color নির্ধারণ করে।
5. textTheme-এর CupertinoTextThemeData typography নির্ধারণ করে।
6. CupertinoTheme.of(context) থেকে কার্যকর theme data পাওয়া যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTHEMEDATA
================================================================================
CupertinoThemeData কোনো widget নয়; এটি CupertinoTheme-এর configuration class।
এতে Cupertino UI-এর brightness, color এবং text style-এর মতো বৈশিষ্ট্য
নির্ধারণ করা হয়। CupertinoApp-এর theme অথবা CupertinoTheme-এর data property-তে
এটি ব্যবহার করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- brightness: Brightness?; light বা dark appearance।
- primaryColor: Color; প্রধান action color।
- scaffoldBackgroundColor: Color; page scaffold-এর background।
- barBackgroundColor: Color; navigation bar background।
- textTheme: CupertinoTextThemeData; text style collection।
- applyThemeToAll: bool; বর্তমানে CupertinoSwitch ও Material Switch.adaptive-এর মতো
  supported widget-এ Cupertino primaryColor প্রয়োগ করে; default false।
- copyWith(...): বিদ্যমান data থেকে পরিবর্তিত theme data তৈরি করে।
- resolveFrom(BuildContext): context অনুযায়ী dynamic color-সহ theme resolve করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTextThemeData: Cupertino typography configuration।
- CupertinoTheme: theme data subtree-তে সরবরাহ করে।
- CupertinoTheme.of(context): কার্যকর theme data দেয়।
- CupertinoApp.theme: app-এর light/default theme।
- Brightness: light ও dark enum value।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- primaryColor ও scaffoldBackgroundColor পরিবর্তন করে দেখুন।
- textTheme-এ navLargeTitleTextStyle ও actionTextStyle configure করুন।
- copyWith() দিয়ে শুধু একটি property পরিবর্তন করুন।
- brightness null রেখে system appearance follow করুন; নির্দিষ্ট brightness দিয়ে
  light/dark appearance পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoThemeData
- CupertinoTextThemeData
- CupertinoTheme
- CupertinoApp
- CupertinoPageScaffold
- CupertinoDynamicColor
- Brightness

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি light CupertinoThemeData তৈরি করুন।
2. navTitleTextStyle-এর font size পরিবর্তন করুন।
3. copyWith() ব্যবহার করে primaryColor পরিবর্তন করুন।
4. brightness property দিয়ে light ও dark appearance configure করুন।
================================================================================
*/