import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DefaultTargetPlatformPracticeApp());

class DefaultTargetPlatformPracticeApp extends StatelessWidget {
  const DefaultTargetPlatformPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('defaultTargetPlatform Practice')),
        body: Builder(
          builder: (context) {
            final frameworkPlatform = defaultTargetPlatform;
            final materialPlatform = Theme.of(context).platform;

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Framework platform: ${frameworkPlatform.name}'),
                  Text('Material theme platform: ${materialPlatform.name}'),
                  Text('Is Web: $kIsWeb'),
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
🇧🇩 2. DEFAULTTARGETPLATFORM – CONCEPT
================================================================================

📌 defaultTargetPlatform-এর কাজ:
   - Flutter framework বর্তমানে কোন TargetPlatform-এ চলছে তা জানায়।
   - Platform-specific behavior বা lower-level adaptive logic-এ ব্যবহার করা যায়।
   - এটি Widget নয়; foundation library-এর top-level read-only property।

📌 গুরুত্বপূর্ণ পার্থক্য:
   1. defaultTargetPlatform
      - Flutter framework-এর current TargetPlatform value।
      - Web-এ browser যে platform-এ চলছে, সেটি অনুযায়ী value দেয়।
      - Test environment-এ default value Android হতে পারে।

   2. Theme.of(context).platform
      - Material widget-এর adaptive styling/behavior-এর জন্য ব্যবহার করো।
      - ThemeData.platform দিয়ে override করা যায়।

   3. kIsWeb
      - Application Web-এর জন্য compile হয়েছে কি না জানায়।
      - এটি TargetPlatform value নয়; bool constant।

📌 শেখার লক্ষ্য:
   - TargetPlatform enum ব্যবহার করা।
   - defaultTargetPlatform ও ThemeData.platform-এর পার্থক্য বোঝা।
   - Web ও test environment-এর behavior বুঝতে পারা।

================================================================================
🇧🇩 3. DEFAULTTARGETPLATFORM – API REFERENCE
================================================================================

📌 A. defaultTargetPlatform

TargetPlatform get defaultTargetPlatform

   - Library: package:flutter/foundation.dart
   - Type: TargetPlatform
   - Read-only top-level property।
   - Current framework platform ফেরত দেয়।

📌 B. TargetPlatform

enum TargetPlatform {
  android,
  fuchsia,
  iOS,
  linux,
  macOS,
  windows,
}

   - Platform-adaptive behavior-এর target enum।

📌 C. ThemeData.platform

TargetPlatform get ThemeData.platform

   - Material widgets-এর platform-adaptive style/behavior নির্ধারণ করে।
   - ThemeData(platform: TargetPlatform.iOS) দিয়ে override করা যায়।

📌 D. debugDefaultTargetPlatformOverride

TargetPlatform? get/set debugDefaultTargetPlatformOverride

   - Debug build-এ defaultTargetPlatform override করে।
   - Test/debug use case-এর জন্য।
   - null set করলে actual platform-এর default value restore হয়।
   - Production runtime platform পরিবর্তনের জন্য ব্যবহার করো না।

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
   - Linux desktop।

5. TargetPlatform.macOS
   - macOS desktop।

6. TargetPlatform.windows
   - Windows desktop।

📌 Common comparison:

if (defaultTargetPlatform == TargetPlatform.android) {
  // Android target behavior
}

if (Theme.of(context).platform == TargetPlatform.iOS) {
  // Material widget-এর iOS-adaptive style
}

📌 Web:
   - Web application-এ defaultTargetPlatform সবসময় Android নয়।
   - Browser platform অনুযায়ী TargetPlatform value পাওয়া যায়।
   - Web build শনাক্ত করতে kIsWeb ব্যবহার করো।

================================================================================
🇧🇩 5. IMPORTANT NOTES AND PRACTICE
================================================================================

📌 Material UI:
   - Material widget-এর adaptive styling/behavior-এর জন্য Theme.of(context).platform
     ব্যবহার করো।
   - Lower-level framework logic-এর জন্য defaultTargetPlatform ব্যবহার করা যায়।

📌 Test environment:
   - Flutter tests-এ defaultTargetPlatform default হিসেবে Android হতে পারে,
     host operating system আলাদা হলেও।
   - Test-এ ThemeData.platform বা debugDefaultTargetPlatformOverride দিয়ে platform
     behavior পরীক্ষা করা যায়।

📌 Debug override example:

debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

// Test শেষ হলে reset:
debugDefaultTargetPlatformOverride = null;

📌 Practice Tasks:
   1. defaultTargetPlatform-এর value print করো।
   2. ThemeData.platform-এর value print করো।
   3. ThemeData(platform: TargetPlatform.iOS) দিয়ে Material widget test করো।
   4. Debug override দিয়ে platform-specific test চালাও।
   5. Web build-এ kIsWeb এবং defaultTargetPlatform-এর value তুলনা করো।

================================================================================
*/
