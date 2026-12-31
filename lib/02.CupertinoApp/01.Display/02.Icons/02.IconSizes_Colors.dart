// File: 02.IconSizes_Colors.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Icon;

void main() => runApp(const IconStyleApp());

class IconStyleApp extends StatelessWidget {
  const IconStyleApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: IconStylePage(),
  );
}

class IconStylePage extends StatelessWidget {
  const IconStylePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Icon Size and Color'),
    ),
    child: const SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.bell_fill,
              size: 24,
              color: CupertinoColors.systemTeal,
              semanticLabel: 'Notifications',
            ),
            SizedBox(height: 20),
            Icon(
              CupertinoIcons.bell_fill,
              size: 48,
              color: CupertinoColors.systemTeal,
              semanticLabel: 'Notifications',
            ),
            SizedBox(height: 20),
            Icon(
              CupertinoIcons.bell_fill,
              size: 72,
              color: CupertinoColors.systemTeal,
              semanticLabel: 'Notifications',
            ),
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

একই Cupertino icon তিনটি আলাদা size-এ দেখানো হয়েছে। এতে Icon-এর size property
কীভাবে glyph-এর মাপ পরিবর্তন করে তা বোঝা যায়। color property glyph-এর রং
নির্ধারণ করে এবং semanticLabel accessibility description দেয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoIcons.bell_fill:
   - notification bell-এর IconData constant।

2. Icon.size:
   - logical pixel-এ icon-এর মাপ নির্ধারণ করে।
   - size না দিলে IconTheme বা default icon size ব্যবহৃত হয়।

3. Icon.color:
   - icon-এর foreground color নির্ধারণ করে।
   - color না দিলে ambient IconTheme-এর color ব্যবহৃত হতে পারে।

4. Icon.semanticLabel:
   - screen reader-এ icon-এর অর্থপূর্ণ পরিচয় দেয়।
   - decorative icon হলে label না দিয়ে প্রয়োজনমতো semantics exclude করুন।

5. SizedBox:
   - icon-গুলোর মধ্যে নির্দিষ্ট vertical spacing তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ICON SIZE AND COLOR
================================================================================

📌 Icon size:
Icon-এর size logical pixel-এ নির্ধারিত হয়। এটি icon-এর visual dimension
নিয়ন্ত্রণ করে; surrounding layout-এর constraints অনুযায়ী render হতে হয়।

📌 Icon color:
Icon.color সরাসরি glyph-এর রং নির্ধারণ করে। এটি null হলে IconTheme-এর
inherited color অথবা framework default ব্যবহৃত হতে পারে।

📌 Theme বনাম local property:
- IconThemeData.size এবং IconThemeData.color একাধিক descendant icon-এর
  default appearance নির্ধারণ করতে পারে।
- Icon-এর নিজস্ব size বা color দিলে সেটি inherited default-কে override করে।
- Disabled state-এর জন্য প্রয়োজনমতো opacity বা উপযুক্ত disabled color ব্যবহার
  করুন; শুধু color বদলালেই interaction disabled হয় না।

📌 Accessibility:
অর্থপূর্ণ icon-এর জন্য semanticLabel দিন। Icon যদি পাশের Text-এর একই অর্থ
পুনরাবৃত্তি করে, তাহলে duplicate screen-reader announcement এড়ানোর জন্য
semantics design বিবেচনা করুন।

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

এই lesson-এর প্রধান properties:
- icon: যে IconData render হবে।
- size: icon-এর logical pixel size।
- color: icon-এর foreground color।
- semanticLabel: accessibility description।
- textDirection: direction-sensitive icon rendering-এর text direction।
- applyTextScaling: text scaling-এর সঙ্গে icon size scale হবে কি না।
- blendMode: icon color-এর blending behavior।
- fill: সমর্থিত variable icon-এর fill setting।
- shadows: icon-এর shadow list।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IconThemeData
   - size: descendant Icon-এর default size।
   - color: descendant Icon-এর default color।
   - opacity: descendant Icon-এর default opacity।

2. IconTheme
   - data: IconThemeData সরবরাহ করে।
   - of(context): বর্তমান IconThemeData পাওয়া যায়।

3. CupertinoColors
   - systemTeal: system teal dynamic color।
   - systemBlue, systemRed, systemGreen ইত্যাদি platform color-ও রয়েছে।

4. CupertinoIcons
   - predefined Cupertino IconData constants-এর collection।

5. Color
   - icon-এর foreground color নির্ধারণে ব্যবহৃত হয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. একই icon-এর size 16, 24, 32, 48 ও 64 দিয়ে তুলনা করুন।

B. color পরিবর্তন করে light ও dark appearance-এ contrast যাচাই করুন।

C. IconTheme দিয়ে parent scope-এর সব icon-এর default size ও color নির্ধারণ করুন।

D. Icon-এর local size ও color দিয়ে inherited IconTheme override করে দেখুন।

E. semanticLabel যোগ করে screen reader-এ icon কীভাবে ঘোষিত হয় তা পরীক্ষা করুন।

F. ছোট screen-এ বড় icon বসিয়ে overflow ও spacing পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Icon: IconData render করে।
- IconData: icon glyph metadata।
- IconTheme: icon theme সরবরাহ করে।
- IconThemeData: default size, color ও opacity।
- CupertinoIcons: Cupertino icon constants।
- CupertinoColors: Cupertino semantic/dynamic colors।
- SizedBox: নির্দিষ্ট dimension বা spacing দেয়।
- Semantics: accessibility information নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. একটি bell icon 24, 48 ও 72 logical pixel-এ দেখান।
2. একই size রেখে তিনটি আলাদা color ব্যবহার করুন।
3. IconTheme দিয়ে parent-এর icon color ও size নির্ধারণ করুন।
4. একটি icon-এ local color দিয়ে inherited color override করুন।
5. অর্থপূর্ণ semanticLabel যোগ করুন।
6. Light ও dark appearance-এ contrast পরীক্ষা করুন।
7. Responsive layout-এ icon size পরিবর্তনের একটি উদাহরণ তৈরি করুন।

================================================================================
*/
