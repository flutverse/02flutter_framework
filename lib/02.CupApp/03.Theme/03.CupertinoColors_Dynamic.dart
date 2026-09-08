// File: 03.CupertinoColors_Dynamic.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    const dynamicColor = CupertinoDynamicColor.withBrightness(
      // 🏷️ color: আলোতে ব্যবহৃত রঙ
      // 🔹 Default: required
      // 📋 All Options: [Color]
      color: Color(0xFFEAF5FF),
      // 🏷️ darkColor: অন্ধকারে ব্যবহৃত রঙ
      // 🔹 Default: required
      // 📋 All Options: [Color]
      darkColor: Color(0xFF1B2C40),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoColors Dynamic Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: Colors.teal,
          // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Builder(
            builder: (context) {
              final resolvedColor = dynamicColor.resolveFrom(context);
              final brightness = CupertinoTheme.brightnessOf(context);
              final textColor = brightness == Brightness.dark
                  ? CupertinoColors.white
                  : CupertinoColors.black;

              return Container(
                width: 320,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: resolvedColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: resolvedColor.withAlpha(120),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Dynamic System Color',
                      // 🏷️ style: ব্রাইটনেস অনুযায়ী টেক্সট স্টাইল
                      // 🔹 Default: DefaultTextStyle
                      // 📋 All Options: [TextStyle?, null]
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'This color adapts to light or dark mode automatically.',
                      // 🏷️ style: ডাইনামিক রঙের সাথে সামঞ্জস্যপূর্ণ টেক্সট
                      // 🔹 Default: DefaultTextStyle
                      // 📋 All Options: [TextStyle?, null]
                      style: TextStyle(
                        fontSize: 16,
                        color: textColor.withAlpha(190),
                      ),
                      textAlign: TextAlign.center,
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoDynamicColor)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ Builder ➔ Container ➔ Text

📌 CupertinoDynamicColor-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - আলো ও অন্ধকার মোডে স্বয়ংক্রিয়ভাবে ভিন্ন রঙ প্রদান করে।
2. প্যারামিটার ম্যাপিং:
   - color ও darkColor দুটি ভিন্ন রঙের ভেরিয়েশনকে brightness অনুযায়ী resolve করে।
================================================================================
*/
