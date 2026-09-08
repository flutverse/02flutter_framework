import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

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
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
[অপারেটিং সিস্টেম অ্যাপ চালু করল]
               │
               ▼
1. void main() ➔ runApp(const AdaptiveApp())
               │
               ▼
2. defaultTargetPlatform চেক করা হলো:
   "এই ফোনটি কি একটি iPhone (iOS)?"
               │
      ┌────────┴────────┐
     YES               NO (Android, Web, Windows, etc.)
      │                 │
      ▼                 ▼
[iOS Branch]        [Android Branch]
3. CupertinoApp      3. MaterialApp
      │                 │
      ▼                 ▼
4. iOSHomepage      4. AndroidHomePage
   ├── Cupertino-      ├── Scaffold
   │   PageScaffold    ├── AppBar
   ├── Cupertino-      └── ElevatedButton
   │   NavigationBar        (মেটেরিয়াল এলিভেটেড বাটন)
   └── Cupertino-
       Button 
       (আইওএস ফ্ল্যাট বাটন)
🔍 লাইন-বাই-লাইন আর্কিটেকচার বিশ্লেষণ:
১. তিনটি লাইব্রেরি একসাথে কেন?
flutter/foundation.dart: ফ্লাটারের মূল প্ল্যাটফর্ম চেকার (defaultTargetPlatform) আনার জন্য।
flutter/cupertino.dart: আইওএস উইজেটগুলো পাওয়ার জন্য।
flutter/material.dart: অ্যান্ড্রয়েড উইজেটগুলো পাওয়ার জন্য।
২. defaultTargetPlatform == TargetPlatform.iOS — (সিদ্ধান্ত গ্রহণকারী গেট)
এটি কোনো সাধারণ ভ্যারিয়েবল নয়। এটি সরাসরি হোস্ট অপারেটিং সিস্টেমের কার্নেলের সাথে কথা বলে নিশ্চিত করে বর্তমান ডিভাইসটি অ্যাপল আইওএস কি না।
ফোনটি আইফোন হলে এটি true রিটার্ন করে, অন্যথায় অ্যান্ড্রয়েড বা ডেস্কটপ হলে false রিটার্ন করে।
৩. দুটি আলাদা হোমপেজ আর্কিটেকচার:
উপাদান	iOSHomepage (Apple HIG)	AndroidHomePage (Google Material)
রুট ফ্রেম	CupertinoPageScaffold	Scaffold
হেডার বার	CupertinoNavigationBar (মাঝখানে টাইটেল)	AppBar (বামে টাইটেল)
বাটনের ধরন	CupertinoButton	ElevatedButton
ক্লিক ইফেক্ট	অপাসিটি বা স্বচ্ছতা কমে হালকা ম্লান হয় (Fade effect)	রঙের ঢেউ খেলে যায় (Material Ink Ripple effect)
*/
