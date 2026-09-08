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
          title: const Text('Two-pane master detail'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isWide = constraints.maxWidth > 700;
              return Row(
                children: <Widget>[
                  SizedBox(
                    width: isWide ? 220 : 100,
                    child: ListView(
                      children: const <Widget>[
                        ListTile(title: Text('Item 1')),
                        ListTile(title: Text('Item 2')),
                        ListTile(title: Text('Item 3')),
                      ],
                    ),
                  ),
                  const Expanded(
                    child: Center(child: Text('Master-detail content')),
                  ),
                ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Two-pane master detail)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Two-pane master detail ]

📌 Two-pane master detail-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি master-detail layout-এ responsive split pane ব্যবহার করে, widescreen-এ information hierarchy স্পষ্ট করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
