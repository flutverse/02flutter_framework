import 'package:flutter/widgets.dart';

// This is imported to use Flutter's core widgets and functionality.
void main() {
  // The main function is the entry point of the application.
  runApp(
    // The runApp function takes the given Widget and makes it the root of the widget tree.
    Center(
      // The Center widget is a layout widget that centers its child within itself.
      child: const Column(
        // The Column widget is a layout widget that arranges its children vertically.
        children: [
          // The children property is a list of widgets that will be displayed in the Column.
          Text('First child'),
          Text('Second child'),
        ],
      ),
    ),
  );
}


/*
================================================================================
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
[App Launch]
      │
      ▼
1. void main() 
   ➔ Dart VM কোড এক্সিকিউশন শুরু করে
      │
      ▼
2. runApp(...) 
   ➔ ডিভাইস স্ক্রিনকে রুট ক্যানভাস হিসেবে প্রস্তুত করে
      │
      ▼
3. Center 
   ➔ পুরো স্ক্রিনের সাইজ নিয়ে তার কেন্দ্রবিন্দু (X, Y অক্ষের মাঝখান) বের করে
      │
      ▼
4. Column 
   ➔ উপাদানগুলোকে উপর-নিচ (ভার্টিক্যালি) সাজানোর একটি ফ্রেম তৈরি করে
      │
      ▼
5. [Text('First child'), Text('Second child')] 
   ➔ কলামের ভেতরে প্রথম ও দ্বিতীয় টেক্সট লাইন তৈরি হয়
🔍 লাইন-বাই-লাইন কী ঘটছে:
১. Center(...)
কী করে: এটি একটি Single Child উইজেট।
ফ্লো: runApp() এটিকে পুরো স্ক্রিনের সমান মাপ দেয়। Center উইজেটটি তার ভেতরে থাকা চাইল্ডকে (Column) স্ক্রিনের একদম মাঝখানে ধরে রাখে।
২. child: const Column(...)
কী করে: এটি একটি Multi-Child উইজেট।
ফ্লো: Column তার ভেতরের উপাদানগুলোকে একটির নিচে আরেকটি (উপর-নিচ) সাজায়। এখানে const ব্যবহার করার কারণে মেমোরিতে এই কলামটি একবারই তৈরি হবে, অপ্রয়োজনে বারবার তৈরি হয়ে ফোনের র‍্যাম খরচ করবে না।
৩. children: [ Text(...), Text(...) ]
কী করে: কলামের ভেতরের লিস্ট বা উইজেটের তালিকা।
ফ্লো:
সবার উপরে বসে Text('First child')
ঠিক তার নিচে অবস্থান নেয় Text('Second child')

*/