// File: 06.iOS_Auto_DarkMode.dart
import 'package:flutter/cupertino.dart';

void main() => runApp(const AppearanceApp());

class AppearanceApp extends StatelessWidget {
  const AppearanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.systemTeal,
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
      ),
      darkTheme: const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: CupertinoColors.systemTeal,
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
      ),
      themeMode: ThemeMode.system,
      home: const AppearancePage(),
    );
  }
}

class AppearancePage extends StatelessWidget {
  const AppearancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final mode = brightness == Brightness.dark ? 'Dark' : 'Light';

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('System Appearance'),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                brightness == Brightness.dark
                    ? CupertinoIcons.moon_fill
                    : CupertinoIcons.sun_max_fill,
                size: 48,
                color: CupertinoTheme.of(context).primaryColor,
              ),
              const SizedBox(height: 16),
              Text('Current appearance: $mode'),
              const SizedBox(height: 8),
              const Text(
                'Change the device appearance to test automatic switching.',
                textAlign: TextAlign.center,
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
CupertinoApp-এর theme, darkTheme ও themeMode ব্যবহার করে system appearance
অনুযায়ী light/dark theme নির্বাচন করা হয়েছে। Device appearance পরিবর্তন করে
ফলাফল পরীক্ষা করুন।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. theme light appearance-এর CupertinoThemeData।
2. darkTheme dark appearance-এর CupertinoThemeData।
3. themeMode: ThemeMode.system platform setting অনুসরণ করে।
4. CupertinoTheme.brightnessOf(context) কার্যকর Cupertino brightness দেয়।
5. brightness অনুযায়ী moon বা sun icon দেখানো হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – AUTOMATIC DARK MODE
================================================================================
Automatic dark mode মানে app নিজে সময় নির্ধারণ করে না; platform-এর current
brightness অনুসারে উপযুক্ত theme নির্বাচন করে। CupertinoApp-এ theme ও darkTheme
দেওয়া এবং themeMode system রাখা হলে device appearance পরিবর্তনের সঙ্গে app theme
পরিবর্তিত হয়। নির্দিষ্ট theme জোর করে ব্যবহার করতে ThemeMode.light বা dark দিন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoApp:
- theme: CupertinoThemeData?; light/default theme।
- darkTheme: CupertinoThemeData?; dark theme।
- themeMode: ThemeMode; কোন theme সক্রিয় হবে তা নির্ধারণ করে।

ThemeMode:
- system: platform brightness অনুসরণ করে।
- light: সবসময় light theme।
- dark: সবসময় dark theme।

Brightness:
- light
- dark

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTheme.brightnessOf(context): effective Cupertino brightness।
- MediaQuery.platformBrightnessOf(context): platform brightness।
- CupertinoTheme.of(context): active theme data।
- CupertinoDynamicColor.resolveFrom(context): context অনুযায়ী color resolve।
- WidgetsBindingObserver: platform brightness পরিবর্তনের custom handling-এর
  প্রয়োজন হলে ব্যবহার করা যায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- themeMode system, light ও dark করে তুলনা করুন।
- light এবং dark theme-এর background আলাদা করুন।
- CupertinoColors-এর dynamic system color ব্যবহার করুন।
- text ও background-এর contrast দুই appearance-এ যাচাই করুন।
- শুধু Cupertino theme নয়, app-এর custom color-ও উভয় mode-এ পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoApp
- CupertinoThemeData
- CupertinoTheme
- CupertinoDynamicColor
- MediaQuery
- ThemeMode
- Brightness
- WidgetsBindingObserver

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. device appearance light ও dark করে app পরীক্ষা করুন।
2. ThemeMode.light এবং ThemeMode.dark প্রয়োগ করে দেখুন।
3. দুই theme-এর primaryColor আলাদা করুন।
4. একটি dynamic color দিয়ে background তৈরি করুন।
5. automatic theme পরিবর্তনের ফলাফল নিজের ভাষায় ব্যাখ্যা করুন।
================================================================================
*/