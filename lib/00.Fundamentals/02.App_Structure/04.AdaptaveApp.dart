import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const AdaptiveApp());
}

class AdaptiveApp extends StatelessWidget {
  const AdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Choose the app shell for the current platform.
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return CupertinoApp(
        title: 'Adaptive App',
        theme: const CupertinoThemeData(brightness: Brightness.light),
        home: const IOSHomepage(),
      );
    }

    return MaterialApp(
      title: 'Adaptive App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const AndroidHomePage(),
    );
  }
}

class IOSHomepage extends StatelessWidget {
  const IOSHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('iOS Home Page'),
      ),
      child: Center(
        child: CupertinoButton(onPressed: () {}, child: const Text('Press Me')),
      ),
    );
  }
}

class AndroidHomePage extends StatelessWidget {
  const AndroidHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Android Home Page')),
      body: Center(
        child: ElevatedButton(onPressed: () {}, child: const Text('Press Me')),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: AdaptiveApp)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   [ 🎯 AdaptiveApp ] ➔ MaterialApp / CupertinoApp ➔ Scaffold / CupertinoPageScaffold

📌 AdaptiveApp-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - রানটাইমে প্ল্যাটফর্ম (iOS vs Android/others) চেক করে উপযুক্ত অ্যাপ শেল (MaterialApp বা CupertinoApp) রিটার্ন করা।
   - অ্যান্ড্রয়েডে Material Design, আইফোনে Cupertino (iOS) লুক প্রদান করা।
   - Flutter-এর TargetPlatform abstraction ব্যবহার করে platform-appropriate UI নির্বাচন করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - defaultTargetPlatform: Flutter foundation-এর TargetPlatform value; UI adaptation-এর জন্য ব্যবহৃত হয় এবং test-এ override করা যায়।
   - TargetPlatform.iOS: আইওএস প্ল্যাটফর্ম চেক।
   - MaterialApp / CupertinoApp: প্ল্যাটফর্ম অনুযায়ী রুট অ্যাপ উইজেট।
   - IOSHomepage / AndroidHomePage: প্ল্যাটফর্ম-নির্দিষ্ট হোমপেজ।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - প্ল্যাটফর্ম-নির্ভর UI (Adaptive UI)।
   - iOS-এ CupertinoApp, Android/others-এ MaterialApp।
   -flutter/foundation.dart থেকে defaultTargetPlatform ব্যবহার করা।

4. Child Relationship:
   - AdaptiveApp একটি wrapper/conditional রুট উইজেট।
   - এর ভেতর থেকে MaterialApp বা CupertinoApp রিটার্ন করে।
   - প্ল্যাটফর্ম অনুযায়ী আলাদা হোমপেজ ক্লাস ব্যবহার করা।

5. State Management:
   - AdaptiveApp নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - বিল্ড-টাইমে প্ল্যাটফর্ম চেক করে একবার রুট উইজেট সিলেক্ট করে।

6. গুরুত্বপূর্ণ বিষয়:
   - defaultTargetPlatform সরাসরি OS kernel-এর সঙ্গে কথা বলে না; এটি Flutter-এর platform abstraction।
   - Web-এও defaultTargetPlatform একটি TargetPlatform value দেয়; browser/platform configuration অনুযায়ী value নির্ধারিত হয়। এই উদাহরণে iOS ছাড়া বাকি সব platform-এ MaterialApp ব্যবহৃত হবে।
   - CupertinoApp-এ navigationBar.middle, MaterialApp-এ appBar.title।

📌 শেখার লক্ষ্য (Learning Objectives):
   - defaultTargetPlatform এবং TargetPlatform.iOS ব্যবহার করে UI-এর জন্য platform check করা।
   - dart:io-এর Platform.operatingSystem web-এ ব্যবহার করা যায় না; web check করতে kIsWeb ব্যবহার করা যায়।
   - defaultTargetPlatform UI adaptation-এর জন্য, আর Platform.operatingSystem native OS শনাক্ত করতে ব্যবহৃত হয়।
   - শর্তসাপেক্ষে MaterialApp বা CupertinoApp রিটার্ন করা।
   - প্ল্যাটফর্ম-নির্দিষ্ট উইজেট (CupertinoButton vs ElevatedButton) ব্যবহার করা।

================================================================================
🇧🇩 3. ADAPTIVEAPP – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

// AdaptiveApp is a custom pattern, not a Flutter widget.
// It uses defaultTargetPlatform to conditionally return MaterialApp or CupertinoApp.


================================================================================
🇧🇩 4. DEFAULTTARGETPLATFORM / TARGETPLATFORM – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// defaultTargetPlatform (from flutter/foundation.dart)
// Type: TargetPlatform
// Values:
//   TargetPlatform.android
//   TargetPlatform.iOS
//   TargetPlatform.linux
//   TargetPlatform.macOS
//   TargetPlatform.windows
//   TargetPlatform.fuchsia

// TargetPlatform (enum)
// Values are selected by Flutter's platform configuration and can be overridden in tests.
// Values: TargetPlatform.android, .iOS, .linux, .macOS, .windows, .fuchsia


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Adaptive Pattern

if (defaultTargetPlatform == TargetPlatform.iOS) {
  return CupertinoApp(...);
}
return MaterialApp(...);

📌 B. Platform-specific Widget Helper

Widget getPlatformButton() {
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return CupertinoButton(child: Text('iOS'), onPressed: () {});
  }
  return ElevatedButton(child: Text('Android'), onPressed: () {});
}

📌 C. Separate Platform Theme Examples

// CupertinoApp-এর জন্য:
const cupertinoTheme = CupertinoThemeData(brightness: Brightness.light);

// MaterialApp-এর জন্য:
final materialTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: Colors.blue,
);

📌 G. Important Related Widgets:
   - MaterialApp
   - CupertinoApp
   - defaultTargetPlatform
   - TargetPlatform
   - CupertinoThemeData
   - ThemeData
   - Scaffold
   - CupertinoPageScaffold

📌 H. Practice Tasks:
   1. Create an app that shows MaterialApp on Android and CupertinoApp on iOS.
   2. Add a platform-specific button (ElevatedButton vs CupertinoButton).
   3. Use different colors for iOS and Android themes.
   4. Add routes for both platforms.
   5. Test on web/desktop and observe which branch is taken.
   6. Create a helper function getAdaptiveScaffold() that returns Scaffold or CupertinoPageScaffold.
   7. Compare defaultTargetPlatform vs Platform.operatingSystem (from dart:io).

================================================================================
*/