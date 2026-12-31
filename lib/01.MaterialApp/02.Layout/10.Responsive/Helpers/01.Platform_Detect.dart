import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PlatformDetectPracticeApp());

class PlatformDetectPracticeApp extends StatelessWidget {
  const PlatformDetectPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Platform Detection Practice')),
        body: Builder(
          builder: (context) {
            final platform = defaultTargetPlatform;
            final isWeb = kIsWeb;

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Target platform: ${platform.name}'),
                  Text('Running on Web: $isWeb'),
                  const SizedBox(height: 16),
                  if (isWeb)
                    const Text('Web-specific layout')
                  else if (platform == TargetPlatform.iOS)
                    const Text('iOS-specific layout')
                  else if (platform == TargetPlatform.android)
                    const Text('Android-specific layout')
                  else
                    const Text('Desktop or other platform layout'),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. PLATFORM DETECTION – CONCEPT
================================================================================

📌 Platform detection-এর কাজ:
   - Application কোন target platform-এ চলছে তা শনাক্ত করা।
   - Platform অনুযায়ী UI convention, interaction বা feature নির্বাচন করতে সাহায্য করে।
   - Web-এ application চলছে কি না তা আলাদাভাবে শনাক্ত করতে kIsWeb ব্যবহার করা হয়।

📌 এটি Widget নয়:
   - Platform detection একটি helper/API concept।
   - defaultTargetPlatform একটি TargetPlatform value ফেরত দেয়।
   - kIsWeb একটি compile-time bool constant।
   - TargetPlatform একটি enum।

📌 গুরুত্বপূর্ণ পার্থক্য:
   1. defaultTargetPlatform
      - Flutter framework-এর current target platform ফেরত দেয়।
      - Web-এ browser যে platform-এ চলছে, সেটি অনুযায়ী value দেয়।
      - Test environment-এ default value Android হতে পারে।

   2. kIsWeb
      - Application Web-এর জন্য compile হয়েছে কি না জানায়।
      - Web শনাক্ত করার জন্য নির্ভরযোগ্য compile-time flag।

   3. Theme.of(context).platform
      - Material widget-এর adaptive styling/behavior-এর জন্য platform value দেয়।
      - ThemeData.platform override করা যেতে পারে।

   4. dart:io Platform
      - Native operating system-এর platform information দেয়।
      - Web-compatible source file-এ সরাসরি dart:io import করা যাবে না।
      - Critical native system API call-এর প্রয়োজন হলে ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Web detection ও target platform detection আলাদা করা।
   - Material UI-এর জন্য Theme.of(context).platform ব্যবহার করা।
   - Test platform override-এর সীমাবদ্ধতা বোঝা।

================================================================================
🇧🇩 3. PLATFORM DETECTION – API REFERENCE
================================================================================

📌 A. defaultTargetPlatform

TargetPlatform get defaultTargetPlatform

   - Flutter framework বর্তমানে কোন target platform-এ চলছে তা ফেরত দেয়।
   - Import: package:flutter/foundation.dart
   - Read-only top-level property।

📌 B. kIsWeb

const bool kIsWeb

   - Application Web-এর জন্য compile হয়েছে কি না জানায়।
   - Import: package:flutter/foundation.dart
   - Compile-time constant।

📌 C. TargetPlatform

enum TargetPlatform {
  android,
  fuchsia,
  iOS,
  linux,
  macOS,
  windows,
}

   - defaultTargetPlatform এবং ThemeData.platform-এর value type।
   - এটি enum; Widget নয়।

📌 D. Theme.of(context).platform

TargetPlatform get ThemeData.platform

   - Material widget-এর platform-adaptive styling ও behavior-এর জন্য ব্যবহার হয়।
   - ThemeData(platform: TargetPlatform.iOS) দিয়ে override করা যায়।

📌 E. debugDefaultTargetPlatformOverride

TargetPlatform? get/set debugDefaultTargetPlatformOverride

   - Debug build-এ defaultTargetPlatform override করে।
   - Test/debug use case-এর জন্য; production runtime platform পরিবর্তনের জন্য নয়।
   - null set করলে actual platform-এর default value restore হয়।
   - Import: package:flutter/foundation.dart

================================================================================
🇧🇩 4. TARGETPLATFORM – ENUM VALUES
================================================================================

1. TargetPlatform.android
   - Android।

2. TargetPlatform.fuchsia
   - Fuchsia।

3. TargetPlatform.iOS
   - iOS।

4. TargetPlatform.linux
   - Linux।

5. TargetPlatform.macOS
   - macOS।

6. TargetPlatform.windows
   - Windows।

📌 Common comparison:

defaultTargetPlatform == TargetPlatform.android
defaultTargetPlatform == TargetPlatform.iOS
Theme.of(context).platform == TargetPlatform.macOS

📌 Web check:

if (kIsWeb) {
  // Web-specific behavior
}

================================================================================
🇧🇩 5. IMPORTANT NOTES AND PRACTICE
================================================================================

📌 Web behavior:
   - Web-এ defaultTargetPlatform সবসময় Android নয়।
   - এটি browser যে platform-এ চলছে তার উপযুক্ত TargetPlatform value দেয়।
   - Web application শনাক্ত করতে kIsWeb ব্যবহার করো।

📌 Test behavior:
   - Flutter test environment-এ defaultTargetPlatform default হিসেবে Android হতে পারে,
     host operating system আলাদা হলেও।
   - Test-এ ThemeData.platform বা debugDefaultTargetPlatformOverride ব্যবহার করা যায়।

📌 Material UI:
   - Material widget-এর platform adaptation-এর জন্য Theme.of(context).platform
     ব্যবহার করো; সরাসরি defaultTargetPlatform পড়া সব ক্ষেত্রে প্রয়োজন নেই।

📌 dart:io:
   - Platform.isAndroid/Platform.isIOS native OS check-এর জন্য।
   - dart:io web-এ ব্যবহারযোগ্য নয়; Web-compatible shared file-এ সরাসরি import কোরো না।

📌 Practice Tasks:
   1. defaultTargetPlatform দিয়ে target platform print করো।
   2. kIsWeb দিয়ে Web-specific content দেখাও।
   3. ThemeData.platform override করে Material widget-এর behavior পরীক্ষা করো।
   4. Test environment-এ debugDefaultTargetPlatformOverride ব্যবহার করে platform test করো।
   5. Web এবং native build-এ platform detection result তুলনা করো।

================================================================================
*/
