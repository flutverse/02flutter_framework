// File: 06.iOS_Auto_DarkMode.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const AppearanceApp());

class AppearanceApp extends StatelessWidget {
  const AppearanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        // brightness null হলে platform/system brightness follow করে.
        primaryColor: CupertinoColors.systemTeal,
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
      ),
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
CupertinoApp-এর একটিমাত্র theme ব্যবহার করা হয়েছে। CupertinoThemeData.brightness
unspecified (null) থাকায় effective brightness platform/system appearance থেকে
নির্ধারিত হয়। Device appearance পরিবর্তন করে ফলাফল পরীক্ষা করুন।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp.theme একটি CupertinoThemeData সরবরাহ করে।
2. CupertinoThemeData.brightness null রাখা হয়েছে, তাই platform brightness follow হয়।
3. CupertinoColors.systemGroupedBackground dynamic color হিসেবে appearance অনুযায়ী resolve হয়।
4. CupertinoTheme.brightnessOf(context) কার্যকর Cupertino brightness দেয়।
5. brightness অনুযায়ী moon বা sun icon দেখানো হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – AUTOMATIC DARK MODE
================================================================================
CupertinoApp-এ MaterialApp-এর মতো darkTheme বা themeMode property নেই।
CupertinoThemeData.brightness null রাখলে CupertinoTheme platform/system brightness
অনুসরণ করে। CupertinoDynamicColor-ও context অনুযায়ী light/dark value resolve করে।
নির্দিষ্ট appearance জোর করে দিতে CupertinoThemeData.copyWith(brightness: ...)
ব্যবহার করে CupertinoTheme subtree wrap করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoApp:
- theme: CupertinoThemeData?; top-level Cupertino theme।

CupertinoThemeData:
- brightness: Brightness?; null হলে platform/system brightness অনুসরণ করে।
- copyWith({Brightness? brightness, ...}) → CupertinoThemeData; override theme copy।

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