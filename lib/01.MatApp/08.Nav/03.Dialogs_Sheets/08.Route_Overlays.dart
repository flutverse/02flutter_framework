// File: 08.Route_Overlays.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('08.Route Overlays Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              final entry = OverlayEntry(
                builder: (context) => const Positioned(
                  top: 120,
                  left: 80,
                  child: Material(child: Text('Overlay')),
                ),
              );
              Overlay.of(context).insert(entry);
            },
            child: const Text('Show overlay'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Overlay)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Overlay ]

📌 Overlay-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - route overlay layer-এ floating content বসানো।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
