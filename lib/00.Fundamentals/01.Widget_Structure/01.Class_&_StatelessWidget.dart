// Step 1: Import Flutter's UI toolkit
import 'package:flutter/widgets.dart';

// Step 2: The starting gate of Dart
void main() {
  // Step 3: Tell Flutter to start drawing the app on the screen
  runApp(
    //Step 4: Custom named Class is used as the root widget of the application.
    const MyApp(),
  );
}

// Step 5: Create a custom named class that extends StatelessWidget to define the structure and behavior of the widget.
class MyApp extends StatelessWidget {
  // Step 6: Define a constructor for the MyApp class that takes an optional key parameter and passes it to the superclass constructor.
  const MyApp({super.key});
  // Step 7: Override the build method to define the visual layout of the widget.
  @override
  // Step 8: The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // Step 9: Return a Text widget that displays the string 'My first named widget' on the screen.
    return const Text('My first named widget');
  }
}

/*
================================================================================
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Step-by-Step Flow)
code
Text
[অপারেটিং সিস্টেম অ্যাপ চালু করল]
        │
        ▼
Step 1: import 'package:flutter/widgets.dart'; 
        ➔ ফ্লাটারের কোর উইজেট সিস্টেম মেমোরিতে লোড হলো
        │
        ▼
Step 2: void main() 
        ➔ Dart VM এক্সিকিউশন গেট খুলে দিল
        │
        ▼
Step 3 & 4: runApp(const MyApp()) 
        ➔ রুট ফ্রেম তৈরি হলো এবং MyApp-এর কনস্ট্যান্ট ইনস্ট্যান্স কল হলো
        │
        ▼
Step 5 & 6: class MyApp extends StatelessWidget 
        ➔ ফ্লাটার ব্যাকগ্রাউন্ডে একটি StatelessElement তৈরি করে উইজেট ট্রিতে বসাল
        │
        ▼
Step 7 & 8: Widget build(BuildContext context) 
        ➔ ফ্লাটার ইঞ্জিন MyApp-কে জিজ্ঞাসা করল: "তোমার ভেতরের UI কী?"
        │
        ▼
Step 9: return const Text('My first named widget'); 
        ➔ টেক্সট উইজেটটি ইঞ্জিনের হাতে তুলে দেওয়া হলো স্ক্রিনে আঁকার জন্য
🔍 স্টেপ ১ থেকে ৯: সহজ ভাষায় বিস্তারিত বিশ্লেষণ
• Step 1: import 'package:flutter/widgets.dart';
ফ্লাটারের মৌলিক লাইব্রেরি যুক্ত করা হয়েছে। এটি ছাড়া StatelessWidget, BuildContext, runApp বা Text কোনো কিছুই ডার্ট চিনতে পারত না।
• Step 2: void main()
ডার্টের স্টার্টিং গেট। কোড যেখান থেকে চলা শুরু করে।
• Step 3 & 4: runApp(const MyApp());
runApp() স্ক্রিন প্রস্তুত করে এবং const MyApp()-কে রুট উইজেট (গাছের মূল কাণ্ড) হিসেবে গ্রহণ করে।
const লেখার কারণে অ্যাপ চলাকালীন মেমোরিতে MyApp-এর অবজেক্ট বারবার তৈরি না হয়ে একবারই স্থায়ীভাবে জমা থাকে।
• Step 5: class MyApp extends StatelessWidget
বড় পরিবর্তন: আগে আপনি সরাসরি runApp(Center(...)) লিখছিলেন। এবার আপনি নিজের নামে একটি উইজেট বানালেন—MyApp।
extends StatelessWidget মানে হলো এই উইজেটের ভেতরের ডেটা রানটাইমে নিজে থেকে পরিবর্তিত হবে না (অপরিবর্তনশীল ব্লু-প্রিন্ট)।
• Step 6: const MyApp({super.key});
উইজেটের কনস্ট্রাক্টর।
{super.key} ফ্রেমওয়ার্ককে একটি পরিচিতি নম্বর (ID/Key) দেয়, যাতে উইজেট ট্রিতে ফ্লাটার এই উইজেটটিকে সঠিকভাবে ট্র্যাক করতে পারে।
• Step 7 & 8: @override Widget build(BuildContext context)
@override: প্যারেন্ট ক্লাসের নিয়ম নিজের মতো করে লেখার অনুমতি।
build() মেথড: এই মেথডটির কাজ হলো UI রিটার্ন করা।
BuildContext context: এটি হলো উইজেট ট্রিতে MyApp-এর সঠিক জিপিএস লোকেশন বা ঠিকানা।
• Step 9: return const Text('My first named widget');
build() মেথডটি একটি Text উইজেট ফেরত দিচ্ছে, যা স্ক্রিনে প্রদর্শিত হবে।
*/
