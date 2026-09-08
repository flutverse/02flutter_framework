// imported the Flutter's Material Design widgets and functionality.
import 'package:flutter/material.dart';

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
    // The MaterialApp widget is used to create a Material Design application structure with built-in navigation, theming, and other features.
    return MaterialApp(
      // The Scaffold widget provides a basic visual structure for the application, including an app bar and a body.
      home: Scaffold(
        // The appBar property is used to create a material design app bar with a title.
        appBar: AppBar(
          // The title property is used to set the title of the app bar, which is displayed at the top of the screen.
          title: const Text('MaterialApp'),
        ),
        // The body property is used to define the main content of the application, which is displayed below the app bar.
        body: const Text('Hello, Material!'),
      ),
    );
  }
}


/*
================================================================================
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
[OS App Launcher]
       │
       ▼
1. void main() ➔ runApp(MyApp())
       │
       ▼
2. MyApp (StatelessWidget) তৈরি হলো
       │
       ▼
3. MaterialApp সক্রিয় হলো:
   ├── WidgetsApp কে ব্যাকগ্রাউন্ডে রান করল
   ├── Google Material থিম (রং, শ্যাডো, টাইপোগ্রাফি) সেট করল
   └── পেজ নেভিগেশন ও স্ক্রিন মেজারমেন্ট প্রস্তুত করল
       │
       ▼
4. home: Scaffold স্ক্রিনের সম্পূর্ণ লেআউট ফ্রেম দাঁড় করাল:
   ├── appBar: AppBar ➔ পর্দার শীর্ষে সুন্দর হেডার বার ও টাইটেল বসাল
   └── body: Text ➔ অ্যাপ বারের ঠিক নিচে মূল কনটেন্ট প্রদর্শন করল
🔍 লাইন-বাই-লাইন আর্কিটেকচার বিশ্লেষণ:
১. import 'package:flutter/material.dart';
বড় পরিবর্তন: আগে আপনি flutter/widgets.dart ইমপোর্ট করছিলেন। এবার মেটেরিয়াল লাইব্রেরি ইমপোর্ট করলেন। এটি ফ্লাটারের সবচেয়ে জনপ্রিয় লাইব্রেরি, যার মধ্যে কোর উইজেটসহ গুগলের সমস্ত বাটন, কার্ড, অ্যাপ বার ও অ্যানিমেশন অন্তর্ভুক্ত থাকে।
২. return MaterialApp(...)
এটি অ্যাপের অভিভাবক (Root Container)।
এটি আপনার অ্যাপে স্বয়ংক্রিয়ভাবে ফন্ট সাইজ, লেখার দিক (LTR), মসৃণ পেজ ট্রানজিশন এবং মেটেরিয়াল কালার প্যালেট সরবরাহ করে।
৩. home: Scaffold(...) — (একটি অসাধারণ কনসেপ্ট)
Scaffold কী? ভবন নির্মাণের সময় যেমন চারপাশে বাঁশ বা লোহার মাচা (Scaffolding) তৈরি করা হয় যাতে শ্রমিকরা নিরাপদে দেয়াল বা ছাদ বানাতে পারে, ঠিক তেমনি ফ্লাটারে একটি পূর্ণাঙ্গ পেজের মাচা হলো Scaffold!
এটি ছাড়া অ্যাপ বানালে অ্যাপবার, ড্রয়ার বা বটম নেভিগেশন বার কোথায় বসবে তার কোনো ভিত্তি থাকে না।
৪. appBar: AppBar(title: const Text('MaterialApp'))
এটি স্বয়ংক্রিয়ভাবে স্ক্রিনের ওপরের অংশে স্ট্যান্ডার্ড উচ্চতার (সাধারণত 56 পিক্সেল) একটি মেটেরিয়াল বার তৈরি করে।
ডিভাইসের স্ট্যাটাস বার (ব্যাটারি, ঘড়ি, ওয়াইফাই আইকন)-এর নিচে এটি নিরাপদে টাইটেল প্রদর্শন করে।
৫. body: const Text('Hello, Material!')
body হলো আপনার স্ক্রিনের মূল ক্যানভাস।
AppBar-এর ঠিক নিচ থেকে শুরু করে স্ক্রিনের বাকি সম্পূর্ণ অংশটি হলো বডি। এখানে আপনার টেক্সটটি পরিষ্কার মেটেরিয়াল ব্যাকগ্রাউন্ডে স্বাচ্ছন্দ্যে রেন্ডার হবে।
*/