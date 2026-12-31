// File: 01.CupertinoIcons.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Icon;

void main() => runApp(const CupertinoIconApp());

class CupertinoIconApp extends StatelessWidget {
  const CupertinoIconApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: CupertinoIconPage(),
  );
}

class CupertinoIconPage extends StatelessWidget {
  const CupertinoIconPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Cupertino Icons'),
    ),
    child: const SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.heart_fill,
              size: 72,
              color: CupertinoColors.systemPink,
              semanticLabel: 'Favorite',
            ),
            SizedBox(height: 16),
            Text('Cupertino heart icon'),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

CupertinoIcons হলো Cupertino icon font-এর IconData constant-এর collection।
এখানে CupertinoIcons.heart_fill একটি IconData value, যা Icon widget-এ
দেওয়া হয়েছে। Icon widget glyph আঁকে; CupertinoIcons নিজে Widget নয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoApp:
   - Cupertino application-এর root widget।

2. CupertinoPageScaffold:
   - iOS-style page structure সরবরাহ করে।

3. CupertinoIcons.heart_fill:
   - একটি নির্দিষ্ট heart glyph-এর IconData constant।

4. Icon:
   - icon glyph render করে।
   - icon, size, color ও semanticLabel-এর মতো property নেয়।

5. semanticLabel:
   - screen reader-এর জন্য icon-এর অর্থপূর্ণ নাম দেয়।
   - decorative icon হলে প্রয়োজন অনুযায়ী excludeFromSemantics ব্যবহার করা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOICONS
================================================================================

📌 CupertinoIcons কী?
CupertinoIcons হলো Flutter-এর Cupertino icon set-এর named IconData
constant-গুলোর collection। এগুলো Apple-style interface-এর পরিচিত symbol
দেখাতে ব্যবহার করা হয়।

📌 গুরুত্বপূর্ণ পার্থক্য:
- CupertinoIcons: static IconData constant-এর collection।
- IconData: icon glyph-এর metadata ধারণ করে।
- Icon: IconData ব্যবহার করে UI-তে glyph render করা Widget।
- CupertinoButton বা অন্য interactive widget: icon-কে action-এর সঙ্গে যুক্ত
  করতে পারে; শুধু Icon widget নিজে button নয়।

📌 ব্যবহার:
- Navigation, settings, communication, media ও status-এর মতো পরিচিত symbol।
- Icon-এর size ও color UI-এর প্রয়োজন অনুযায়ী নির্ধারণ করা যায়।
- Accessibility-এর জন্য অর্থপূর্ণ semantic label দিন।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ICON
================================================================================

Icon({
  required IconData icon,
  double? size,
  Color? color,
  String? semanticLabel,
  TextDirection? textDirection,
  bool? applyTextScaling,
  BlendMode? blendMode,
  bool? fill,
  List<Shadow>? shadows,
})

প্রধান properties:
- icon: render করার IconData।
- size: icon-এর logical pixel size।
- color: icon-এর color।
- semanticLabel: accessibility-এর জন্য label।
- textDirection: icon-এর direction-sensitive rendering-এর জন্য text direction।
- applyTextScaling: text scaling-এর সঙ্গে icon size scale হবে কি না।
- blendMode: icon color blending mode।
- fill: variable icon-এর fill configuration, যেখানে সমর্থিত।
- shadows: icon-এর shadow list।

CupertinoIcons:
- CupertinoIcons.heart_fill: filled heart icon।
- CupertinoIcons.heart: outline heart icon।
- CupertinoIcons.home: home icon।
- CupertinoIcons.search: search icon।
- CupertinoIcons.settings: settings icon।

নোট:
CupertinoIcons-এর constant set Flutter SDK version অনুযায়ী বাড়তে পারে।
নিজের SDK-তে উপলভ্য constant API reference বা IDE autocomplete দিয়ে দেখুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IconData
   - fontFamily: icon font-এর family name।
   - codePoint: glyph-এর code point।
   - fontPackage: icon font অন্য package-এ থাকলে package name।

2. CupertinoIcons
   - Cupertino icon set-এর predefined IconData constants।

3. IconThemeData
   - color: descendant icon-এর default color।
   - size: descendant icon-এর default size।
   - opacity: descendant icon-এর opacity।

4. IconTheme
   - IconThemeData descendant Icon widget-এ সরবরাহ করে।

5. CupertinoButton
   - child: button-এর content; এখানে Icon ব্যবহার করা যায়।
   - onPressed: button press callback।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. CupertinoIcons.heart এবং CupertinoIcons.heart_fill-এর visual difference
   পর্যবেক্ষণ করুন।

B. size ও color পরিবর্তন করে বিভিন্ন UI context-এ পরীক্ষা করুন।

C. Icon-কে CupertinoButton-এর child হিসেবে ব্যবহার করে interactive example
   তৈরি করুন।

D. IconTheme দিয়ে একাধিক descendant icon-এর default size ও color নির্ধারণ করুন।

E. semanticLabel যোগ করে screen reader accessibility যাচাই করুন।

F. RTL text direction-এ direction-sensitive icon-এর আচরণ পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoIcons: Cupertino IconData constants।
- IconData: icon glyph metadata।
- Icon: icon render করে।
- IconTheme: descendant icon-এর theme সরবরাহ করে।
- IconThemeData: icon-এর default size, color ও opacity।
- CupertinoButton: Cupertino-style action button।
- CupertinoPageScaffold: iOS-style page layout।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. heart ও heart_fill icon পাশাপাশি দেখান।
2. home, search ও settings icon দিয়ে একটি row তৈরি করুন।
3. প্রতিটি icon-এর size ও color পরিবর্তন করুন।
4. Icon-কে CupertinoButton-এর child হিসেবে ব্যবহার করুন।
5. IconTheme দিয়ে একই row-এর সব icon style করুন।
6. অর্থপূর্ণ semanticLabel যোগ করে accessibility পরীক্ষা করুন।
7. আপনার Flutter SDK-তে উপলভ্য আরও পাঁচটি CupertinoIcons constant খুঁজে ব্যবহার করুন।

================================================================================
*/
