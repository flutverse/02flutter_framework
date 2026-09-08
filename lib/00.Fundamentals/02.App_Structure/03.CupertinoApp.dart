// imported the Flutter's Cupertino widgets and functionality.
import 'package:flutter/cupertino.dart';

// The main function is the entry point of the application.
void main() {
  // The runApp function takes the given Widget and makes it the root of the widget tree.
  runApp(
    // The MyApp class is a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
    MyApp(),
  );
}

// The MyApp class is a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
class MyApp extends StatelessWidget {
  // The constructor for the MyApp class takes an optional key parameter and passes it to the superclass constructor.
  const MyApp({super.key});
  // The build method is overridden to define the visual layout of the widget.
  @override
  // The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // The CupertinoApp widget is used to create a Cupertino-style application structure with built-in navigation, theming, and other features.
    return const CupertinoApp(
      // The home property is used to define the main content of the application, which is displayed below the navigation bar.
      home: CupertinoPageScaffold(
        // The navigationBar property is used to create a Cupertino-style navigation bar with a title.
        navigationBar: CupertinoNavigationBar(middle: Text('CupertinoApp')),
        // The child property is used to define the main content of the application, which is displayed below the navigation bar.
        child: Center(child: Text('Hello, Cupertino!')),
      ),
    );
  }
}


/*
================================================================================
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
[OS App Launch]
       │
       ▼
1. void main() ➔ runApp(MyApp())
       │
       ▼
2. MyApp (StatelessWidget) উইজেট ট্রিতে মাউন্ট হলো
       │
       ▼
3. CupertinoApp সক্রিয় হলো:
   ├── Apple HIG (Human Interface Guidelines) থিম চালু করল
   ├── iOS-এর নিজস্ব SF Pro ফন্ট স্টাইল ইনজেক্ট করল
   └── মসৃণ আইওএস সোয়াইপ-ব্যাক জেসচার (Swipe-to-back) প্রস্তুত করল
       │
       ▼
4. home: CupertinoPageScaffold পর্দার আইওএস লেআউট তৈরি করল:
   ├── navigationBar: CupertinoNavigationBar ➔ আইফোনের ব্লার/ফ্রস্টেড হেডার বার
   └── child: Center ➔ স্ক্রিনের কেন্দ্রে 'Hello, Cupertino!' টেক্সট বসাল
🔍 লাইন-বাই-লাইন আর্কিটেকচার বিশ্লেষণ:
১. import 'package:flutter/cupertino.dart';
কী করে: এটি অ্যাপলের আইওএস (iOS) ডিজাইন সিস্টেমের অফিশিয়াল লাইব্রেরি।
ফ্লো: মেটেরিয়াল ডিজাইনের ফাইলগুলো বাদ দিয়ে শুধুমাত্র আইফোনের মতো লুক ও ফিল দেওয়ার প্রয়োজনীয় সব উইজেট মেমোরিতে লোড করে।
২. return const CupertinoApp(...)
কী করে: পুরো অ্যাপ্লিকেশনের আইওএস রুট ফ্রেমওয়ার্ক।
ফ্লো: এটি ব্যাকগ্রাউন্ডে WidgetsApp-কে আইওএস স্টাইলিং দিয়ে মুড়িয়ে দেয়। ফলে অ্যাপে আইফোনের মতো ডায়ালগ, পিকার (CupertinoPicker), অ্যাকশন শিট এবং স্প্রিং অ্যানিমেশন স্বয়ংক্রিয়ভাবে সক্রিয় হয়ে যায়।
৩. home: CupertinoPageScaffold(...)
মজার বিষয়: MaterialApp-এ যেখানে আপনি লিখেছেন Scaffold, এখানে তার নাম হলো CupertinoPageScaffold।
এটি আইওএসের পেজ লেআউট তৈরি করে, যার ব্যাকগ্রাউন্ড হালকা অফ-হোয়াইট বা হালকা ধূসর আমেজ ধারণ করে।
৪. navigationBar: CupertinoNavigationBar(middle: Text('CupertinoApp'))
একটি দারুণ পরিবর্তন:
মেটেরিয়ালে AppBar-এর ভেতরে শিরোনামের জন্য ছিল title।
কিন্তু কিউপারটিনোতে এর নাম middle!
কারণ: অ্যাপলের নিয়মে হেডার বারের টাইটেল সবসময় বারের ঠিক মাঝখানে (Center-aligned) থাকে। এছাড়া এই বারের ব্যাকগ্রাউন্ডে অ্যাপলের সিগনেচার "ফ্রস্টেড গ্লাস" বা ব্লার (Translucent Blur) ইফেক্ট কাজ করে।
৫. child: Center(child: Text('Hello, Cupertino!'))
আরও একটি সূক্ষ্ম পার্থক্য:
Scaffold-এ পেজের মূল কনটেন্ট দেওয়ার জায়গাকে বলা হতো body।
কিন্তু CupertinoPageScaffold-এ এটিকে বলা হয় child!
Center উইজেট টেক্সটটিকে স্ক্রিনের ঠিক মাঝখানে স্থাপন করে এবং লেখাটি অ্যাপলের নিজস্ব ঝকঝকে টাইপোগ্রাফিতে প্রদর্শিত হয়।
*/