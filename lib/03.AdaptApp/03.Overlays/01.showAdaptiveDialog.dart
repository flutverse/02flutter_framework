import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('showAdaptiveDialog'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ElevatedButton(
            child: const Text('Adaptive dialog'),
            onPressed: () {
              showAdaptiveDialog<void>(
                context: context,
                barrierDismissible: true,
                builder: (context) => AlertDialog.adaptive(
                  title: const Text('Adaptive update'),
                  content: const Text(
                    'This dialog adapts to the current platform.',
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: showAdaptiveDialog)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 showAdaptiveDialog ]

📌 showAdaptiveDialog-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই ফাংশনটি platform-aware modal dialog দেখায়; Android/iOS-এ ভিন্ন স্টাইলসহ ব্যবহারকারীকে রিয়েল-টাইম feedback দেয়।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
