// File: 02.LongPressDraggable.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.LongPressDraggable Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Draggable<String>(
          data: 'item',
          feedback: Material(
            color: Colors.transparent,
            child: Chip(label: const Text('Dragging')),
          ),
          childWhenDragging: const Icon(Icons.hourglass_empty),
          child: const Chip(label: Text('Drag me')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Draggable<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Draggable<String> ]

📌 Draggable<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - drag source ও feedback তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
