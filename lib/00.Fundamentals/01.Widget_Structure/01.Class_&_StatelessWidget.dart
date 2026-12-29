import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Class & StatelessWidget')),
        body: const Center(
          child: Text(
            'My first named widget',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
/*

================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: StatelessWidget)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ [ 🎯 StatelessWidget (MyApp) ] ➔ Text

📌 Class & StatelessWidget-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একটি নামযুক্ত class তৈরি করা যা StatelessWidget-কে extends করে।
   - অপরিবর্তনশীল (immutable) UI তৈরি করা।
   - build() method-এর মাধ্যমে Widget tree-এর একটি অংশ return করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - super.key: optional Key parent constructor-এ পাঠায়; Widget identity ও
     tree reconciliation-এ Key সহায়তা করে।
   - build(BuildContext context): Widget tree-এর একটি অংশ return করে।
   - context: বর্তমান Widget-এর tree অবস্থান-সম্পর্কিত তথ্য ও ancestor
     Widget/InheritedWidget access করার interface। এটি GPS ঠিকানা নয়।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - রানটাইমে নিজের যেহেতু কোনো পরিবর্তন করা যায় না (immutable blueprint)।
   - শুধুমাত্র একটি build() মেথড রিটার্ন করে।
   - const constructor compile-time constant Widget তৈরি করতে দেয়।
   - একই constant configuration-এর জন্য Dart canonical instance reuse করতে পারে;
     তবে const নিজে সব ক্ষেত্রে দৃশ্যমান performance improvement নিশ্চিত করে না।

4. Child Relationship:
   - StatelessWidget নিজে কোনো child মালিক নয়।
   - এর build()-এর রিটার্ন করা উইজেটই চাইল্ড হয়ে থাকে।
   - অন্য কোনো উইজেটের চাইল্ড হিসেবে ব্যবহার করা যাবে।

5. State Management:
   - StatelessWidget নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - ডেটা পরিবর্তন প্রয়োজন হলে StatefulWidget ব্যবহার করতে হবে।

6. গুরুত্বপূর্ণ বিষয়:
   - StatelessWidget immutable; পরিবর্তনশীল UI data সাধারণত parent থেকে
     constructor-এর মাধ্যমে final field-এ পাঠানো হয়।
   - build() method অবশ্যই override করতে হয়।
   - super.key optional; Key প্রয়োজন হলে parent constructor-এ পাঠানো হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - void main() এবং runApp()-এর ভূমিকা বোঝা।
   - class এবং extends StatelessWidget বুঝতে পারা।
   - const কনস্ট্রাক্টর ও super.key-এর প্রয়োজনীয়তা শেখা।
   - build(BuildContext context)-এর কাজ ও রিটার্ন টাইপ বোঝা।

================================================================================
🇧🇩 3. STATELESSWIDGET – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

StatelessWidget(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any valid Key (ValueKey, ObjectKey, UniqueKey, etc.)
  key: null,
);


================================================================================
🇧🇩 4. BUILDCONTEXT – COMMONLY USED MEMBERS
================================================================================

📌 BuildContext-এর instance নিজে তৈরি করা হয় না।
   Flutter framework build() method-এর parameter হিসেবে context দেয়।

@override
Widget build(BuildContext context) {
  // 1. widget
  // Type: Widget
  // কাজ: এই context-এর সঙ্গে যুক্ত Widget পাওয়া।
  final currentWidget = context.widget;

  // 2. mounted
  // Type: bool
  // কাজ: এই BuildContext এখনও Widget tree-এর সঙ্গে যুক্ত কি না জানা।
  final isMounted = context.mounted;

  // 3. findRenderObject()
  // Return: RenderObject?
  // কাজ: এই context-এর সঙ্গে যুক্ত RenderObject খুঁজে পাওয়া।
  final renderObject = context.findRenderObject();

  return const Text('BuildContext example');
}

📌 মনে রাখুন:
   - BuildContext কোনো constructor-সহ সাধারণ data object নয়।
   - context.widget একটি property; findRenderObject() একটি method।
   - context.mounted asynchronous কাজ শেষে context ব্যবহার নিরাপদ কি না
     যাচাই করতে সহায়তা করে।
   - BuildContext-এর আরও API আছে; প্রয়োজন অনুযায়ী আলাদাভাবে শিখুন।

================================================================================

🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. StatelessWidget with const constructor

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => const Text('Hello');
}

📌 B. StatelessWidget receiving data via constructor

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});
  @override
  Widget build(BuildContext context) => Text('Hello, $name');
}

📌 C. StatelessWidget inside MaterialApp

MaterialApp(
  home: Scaffold(
    body: Center(child: MyApp()),
  ),
);

📌 G. Important Related Widgets:
   - StatelessWidget
   - StatefulWidget
   - Widget
   - BuildContext
   - Key
   - MaterialApp
   - Scaffold

📌 H. Practice Tasks:
   1. Create a StatelessWidget that shows your name in Text.
   2. Add a const constructor and pass super.key.
   3. Wrap your StatelessWidget inside MaterialApp and run it.
   4. Pass a String into your StatelessWidget via constructor.
   5. Use your StatelessWidget as the home of MaterialApp.
   6. Create two StatelessWidgets and show both in a Column.
   7. Compare const vs non-const constructor behavior.

================================================================================
*/