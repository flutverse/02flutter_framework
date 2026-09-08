// import the Flutter's core widgets and functionality.
import 'package:flutter/widgets.dart';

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
    // The WidgetsApp widget is used to create a basic application structure without the Material Design components.
    return WidgetsApp(
      // The color property is set to white (0xFFFFFFFF) to define the background color of the application.
      color: Color(0xFFFFFFFF),
      // The builder property is a callback function that takes a BuildContext and a child widget, and returns a Widget to be displayed on the screen.
      builder: (context, child) => const Text('Hello, Flutter!'),
    );
  }
}


/*
================================================================================
📱 কোডের এক্সিকিউশন ফ্লো ডায়াগ্রাম (Execution Flow)
code
Text
🔍 লাইন-বাই-লাইন বিস্তারিত বিশ্লেষণ:
১. runApp(MyApp());
ডার্ট main() থেকে MyApp ক্লাসের একটি ইনস্ট্যান্স তৈরি করে পুরো ডিভাইস স্ক্রিনের মূল কাণ্ড হিসেবে সেট করে দেয়।
(প্রো-টিপ: যেহেতু MyApp-এর কনস্ট্রাক্টর const, তাই এটিকে runApp(const MyApp()); লেখা মেমোরির জন্য আরও সাশ্রয়ী।)
২. class MyApp extends StatelessWidget
আপনার অ্যাপ্লিকেশনের মূল রুট ক্লাস। এটি অপরিবর্তনশীল (Stateless), অর্থাৎ এর ভেতরের স্ট্রাকচার রানটাইমে ফিক্সড থাকে।
৩. return WidgetsApp(...)
ফ্লাটারের সবচেয়ে লো-লেভেল (Low-level) রুট অ্যাপ্লিকেশন উইজেট।
গুগল মেটেরিয়াল (MaterialApp) কিংবা অ্যাপল কিউপারটিনো (CupertinoApp)—উভয়ই কিন্তু ভেতরে ভেতরে এই WidgetsApp-এর ওপর ভিত্তি করেই তৈরি!
৪. color: Color(0xFFFFFFFF) — (একটি চমকপ্রদ তথ্য)
আপনার কমেন্টে লিখেছেন: "to define the background color"।
বাস্তব ঘটনা: এই color প্রোপার্টিটি কিন্তু ফোনের পর্দার ব্যাকগ্রাউন্ড রঙ নয়! এটি মূলত আপনার ফোনের "Recent Apps / Task Switcher" উইন্ডোতে অ্যাপটির শীর্ষ বার বা কার্ডে প্রদর্শিত ব্র্যান্ড কালার হিসেবে কাজ করে।
৫. builder: (context, child) => const Text('Hello, Flutter!')
সাধারণ অ্যাপে আমরা পেজ রাউটিং (home বা routes) ব্যবহার করি।
কিন্তু আপনি এখানে সরাসরি builder ব্যবহার করেছেন। builder রাউটিং বাইপাস করে সরাসরি বলে দেয়: "স্ক্রিনে সোজা এই Text উইজেটটিকে আঁকো!"

*/