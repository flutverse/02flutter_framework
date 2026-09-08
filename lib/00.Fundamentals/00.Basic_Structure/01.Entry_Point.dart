import 'package:flutter/widgets.dart';

// This is imported to use Flutter's core widgets and functionality.
void main() {
  // The main function is the entry point of the application.
  runApp(
    // The runApp function takes the given Widget and makes it the root of the widget tree.
    Container(color: Color(0xFF00FF00)),
    // Widget is the base class for all Flutter widgets. Here, we are using a Container widget to display a colored square on the screen.
  );
}

/*
================================================================================  
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
[App Started]
      │
      ▼
1. import 'package:flutter/widgets.dart'; 
   ➔ শুধুমাত্র কোর উইজেট সিস্টেম লোড হয় (মেটেরিয়াল বা কিউপারটিনোর বাড়তি কোনো ভার নেই)
      │
      ▼
2. void main() 
   ➔ Dart VM কোড রান করা শুরু করে
      │
      ▼
3. runApp(...) 
   ➔ ফ্লাটার ইঞ্জিন সক্রিয় হয় এবং ডিভাইস স্ক্রিনকে ক্যানভাস হিসেবে প্রস্তুত করে
      │
      ▼
4. Container(color: Color(0xFF00FF00)) 
   ➔ সবুজ রঙের একটি বক্স তৈরি হয়
      │
      ▼
5. Full Screen Render Pass
   ➔ স্ক্রিন জুড়ে সম্পূর্ণ নিয়ন সবুজ (Green) ডিসপ্লে প্রদর্শিত হয়
🔍 লাইন-বাই-লাইন এবং ব্যাকগ্রাউন্ডে কী ঘটছে:
১. import 'package:flutter/widgets.dart';
কী করে: এটি ফ্লাটারের মৌলিক লাইব্রেরি।
ফ্লো: মেটেরিয়াল ডিজাইন (material.dart) বা আইওএস ডিজাইন (cupertino.dart)-এর কোনো বাড়তি ফাইল লোড না করে শুধুমাত্র الأساسি উইজেট আর্কিটেকচার মেমোরিতে নেয়।
২. void main() { ... }
কী করে: অ্যাপ্লিকেশনের প্রবেশদ্বার (Entry Point)।
ফ্লো: ডিভাইস যখন অ্যাপ চালু করে, তখন অপারেটিং সিস্টেম সবার আগে এই main() মেথডটি খুঁজে বের করে কল করে।
৩. runApp(...)
কী করে: উইজেটকে স্ক্রিনের সাথে যুক্ত করে।
ফ্লো:
এটি স্বয়ংক্রিয়ভাবে ইঞ্জিনের সাথে যোগাযোগ স্থাপন করে (WidgetsFlutterBinding)।
ডিভাইসের সম্পূর্ণ দৈর্ঘ্য ও প্রস্থের সমান একটি রুট ফ্রেম (RenderView) তৈরি করে।
এর ভেতরে থাকা উইজেটটিকে রুট এলিমেন্ট হিসেবে স্ক্রিনে স্থাপন করে।
৪. Container(color: Color(0xFF00FF00))
কী করে: 0xFF00FF00 হলো হেক্সাডেসিমেল কোড (সম্পূর্ণ নিয়ন গ্রিন বা উজ্জ্বল সবুজ)।
ফ্লো ও গুরুত্বপূর্ণ বিষয়:
কমেন্টে বলা হয়েছে "display a colored square", কিন্তু বাস্তবে এটি একটি ছোট চারকোনা স্কয়ার হবে না, বরং পুরো স্ক্রিন জুড়ে সবুজ হয়ে যাবে।
কারণ (Flutter Layout Rule): runApp()-এর ভেতরে যে উইজেটটি সরাসরি দেওয়া হয়, ফ্লাটার ফ্রেমওয়ার্ক তাকে পুরো স্ক্রিনের মাপ জোরপূর্বক চাপিয়ে দেয় (BoxConstraints.tight(screenSize))। 
ফলে কন্টেইনারটি স্ক্রিনের প্রতিটি পিক্সেল জুড়ে প্রসারিত হয়ে পুরো স্ক্রিন সবুজ রঙে ঢেকে ফেলে।
*/
