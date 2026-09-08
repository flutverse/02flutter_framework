// File: 05.PhysicalModel.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.PhysicalModel Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: PhysicalModel(
          color: Colors.white,
          shadowColor: Colors.black54,
          elevation: 8,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: const Padding(
            padding: EdgeInsets.all(28),
            child: Text("Physical model"),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: PhysicalModel)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 PhysicalModel ]

📌 PhysicalModel-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - material-like physical surface ও elevation তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
