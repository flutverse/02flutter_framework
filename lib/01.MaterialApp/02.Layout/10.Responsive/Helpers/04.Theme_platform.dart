import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ThemePlatformPracticeApp());

class ThemePlatformPracticeApp extends StatelessWidget {
  const ThemePlatformPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ThemePlatformHomePage(),
    );
  }
}

class ThemePlatformHomePage extends StatelessWidget {
  const ThemePlatformHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    final isIOSFamily =
        platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;

    return Scaffold(
      appBar: AppBar(title: const Text('ThemeData.platform Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Theme platform: ${platform.name}'),
            Text('Framework platform: ${defaultTargetPlatform.name}'),
            Text('Is Web: $kIsWeb'),
            const SizedBox(height: 16),
            if (isIOSFamily)
              const Text('Material widgets use iOS/macOS adaptive conventions')
            else
              const Text('Material widgets use this platform theme'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Material button tapped')),
              ),
              child: const Text('Material button'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. THEMEDATA.PLATFORM – CONCEPT
================================================================================

📌 ThemeData.platform-এর কাজ:
   - Material widgets কোন TargetPlatform-এর conventions অনুসরণ করবে তা নির্ধারণ করে।
   - Theme.of(context).platform দিয়ে current theme platform পাওয়া যায়।
   - Default value সাধারণত defaultTargetPlatform-এর current value।

📌 এটি OS detector নয়:
   - ThemeData.platform হলো Material theme configuration।
   - এটি device/browser-এর actual operating system পরিবর্তন বা শনাক্ত করে না।
   - Test বা demo-তে Material widget-এর platform-adaptive behavior simulate করতে
     ThemeData.platform override করা যায়।

📌 Material vs Cupertino:
   - ThemeData.platform Material widgets-এর adaptive behavior/style নির্ধারণ করে।
   - এটি Material widget-কে Cupertino widget-এ convert করে না।
   - Native Cupertino UI দরকার হলে Cupertino widgets/CupertinoTheme ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - ThemeData.platform ও defaultTargetPlatform-এর পার্থক্য বোঝা।
   - Material widget-এর adaptive conventions নিয়ন্ত্রণ করা।
   - Platform override-এর সঠিক ব্যবহার বোঝা।

================================================================================
🇧🇩 3. THEMEDATA.PLATFORM – API REFERENCE
================================================================================

📌 A. ThemeData.platform

TargetPlatform get ThemeData.platform

   - Type: TargetPlatform
   - Read-only property।
   - Material widgets-এর target platform নির্ধারণ করে।
   - ThemeData constructor-এর platform parameter দিয়ে configure করা যায়।

📌 B. ThemeData constructor – platform parameter

ThemeData({
  TargetPlatform? platform,
  // Other ThemeData parameters...
})

   - Type: TargetPlatform?
   - null হলে defaultTargetPlatform থেকে current platform নেওয়া হয়।
   - Non-null হলে Material theme ওই TargetPlatform-এর conventions অনুসরণ করে।

📌 C. Theme.of(context).platform

TargetPlatform get Theme.of(context).platform

   - Current BuildContext-এর nearest ThemeData-এর platform ফেরত দেয়।
   - Theme.of(context) nearest Theme ancestor থেকে ThemeData নেয়।

================================================================================
🇧🇩 4. THEME PLATFORM – TARGETPLATFORM VALUES
================================================================================

1. TargetPlatform.android
2. TargetPlatform.fuchsia
3. TargetPlatform.iOS
4. TargetPlatform.linux
5. TargetPlatform.macOS
6. TargetPlatform.windows

📌 Example:

final platform = Theme.of(context).platform;

if (platform == TargetPlatform.iOS) {
  // Material widgets-এর iOS-adaptive behavior
}

📌 Override example:

MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    platform: TargetPlatform.iOS,
  ),
  home: const MyPage(),
);

📌 এই override শুধু Material theme-এর platform behavior পরিবর্তন করে; actual OS নয়।

================================================================================
🇧🇩 5. RELATED API AND IMPORTANT NOTES
================================================================================

1. defaultTargetPlatform
   - Flutter framework-এর current TargetPlatform value।

2. kIsWeb
   - Application Web-এর জন্য compile হয়েছে কি না জানায়।

3. Theme.of(context)
   - Nearest ThemeData access করে।

4. ThemeData
   - Material app-এর theme configuration ধারণ করে।

5. CupertinoTheme
   - Cupertino widget family-এর theme configuration।

📌 কখন কোনটি ব্যবহার করবে:

- Material widget-এর adaptive style/behavior → Theme.of(context).platform
- Flutter framework-এর current target platform → defaultTargetPlatform
- Web build detection → kIsWeb
- Cupertino widget styling → CupertinoTheme

📌 Important:
   - ThemeData.platform override করলে Material widgets-এর conventions বদলায়।
   - এটি সব application UI-কে automatically Cupertino UI-তে রূপান্তর করে না।
   - Full ThemeData properties-এর জন্য ThemeData-এর নিজস্ব lesson/reference ব্যবহার করো;
     এখানে শুধু platform property-এর scope রাখা হয়েছে।

📌 Practice Tasks:
   1. Theme.of(context).platform print করো।
   2. defaultTargetPlatform-এর সঙ্গে compare করো।
   3. ThemeData(platform: TargetPlatform.iOS) দিয়ে Material button/scroll behavior test করো।
   4. ThemeData(platform: TargetPlatform.android) দিয়ে আবার test করো।
   5. CupertinoTheme ও ThemeData.platform-এর দায়িত্ব তুলনা করো।

================================================================================
*/
