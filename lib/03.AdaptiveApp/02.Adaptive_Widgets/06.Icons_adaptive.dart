import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Icons.adaptive')),
        body: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.adaptive.share, color: Colors.teal, size: 40),
              SizedBox(width: 20),
              Icon(Icons.share, color: Colors.teal, size: 40),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে দুটি Icon পাশাপাশি দেখানো হয়েছে।

প্রথম Icon:
  Icons.adaptive.share

দ্বিতীয় Icon:
  Icons.share

প্রথমটি platform-adaptive icon data ব্যবহার করে।
দ্বিতীয়টি নির্দিষ্ট Material share icon ব্যবহার করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatelessWidget থেকে তৈরি।
   - Application-এর UI তৈরি করে।

2. MaterialApp

   - Material application-এর root Widget।

3. Scaffold

   - Application screen-এর basic visual structure তৈরি করে।

4. Center

   - Child-কে screen-এর মাঝখানে রাখে।

5. Row

   - দুটি Icon পাশাপাশি প্রদর্শন করে।

6. Icons.adaptive.share

   - Platform অনুযায়ী উপযুক্ত share IconData প্রদান করে।

7. Icons.share

   - Material share IconData প্রদান করে।

8. color

   - Icon-এর color নির্ধারণ করে।

9. size

   - Icon-এর size নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC – ICONS.ADAPTIVE
================================================================================

Icon হলো Flutter-এর একটি visual Widget।

এটি বিভিন্ন action, object, feature অথবা information বোঝাতে
ছোট graphical symbol প্রদর্শন করে।

উদাহরণ:

- Share
- Search
- Settings
- Home
- Delete
- Favorite
- Notifications

Icon এবং IconData:

Icon:
  - একটি Widget।
  - Screen-এ icon render করে।

IconData:
  - Icon-এর graphical data নির্দেশ করে।
  - কোন glyph প্রদর্শন করতে হবে তা নির্ধারণ করে।

Icons:
  - Material icon constants-এর collection।

Icons.adaptive:
  - Platform-adaptive icon data-এর collection।
  - কিছু নির্দিষ্ট icon-এর জন্য platform অনুযায়ী উপযুক্ত IconData দেয়।

Icons.adaptive এবং Icons:

Icons.share:
  - Material share icon।

Icons.adaptive.share:
  - Platform অনুযায়ী adaptive share icon।

গুরুত্বপূর্ণ:

- সব Icon-এর adaptive counterpart নেই।
- Icons.adaptive ব্যবহার করলেই পুরো application adaptive হয় না।
- এটি responsive layout তৈরি করে না।
- Adaptive icon data ব্যবহার করলেও Icon Widget দিয়ে সেটি প্রদর্শন করতে হয়।

IconTheme:

- একটি subtree-এর Icon-এর default styling নির্ধারণ করে।
- IconThemeData ব্যবহার করে color, size, opacity ইত্যাদি কনফিগার করা যায়।

Accessibility:

- অর্থবহ Icon-এর জন্য semanticLabel ব্যবহার করা যায়।
- শুধু decorative Icon হলে প্রয়োজন অনুযায়ী excludeFromSemantics ব্যবহার করা যায়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Icon()

   Constructor:

     Icon(
       IconData? icon, {
       Key? key,
       double? size,
       double? fill,
       double? weight,
       double? grade,
       double? opticalSize,
       Color? color,
       List<Shadow>? shadows,
       String? semanticLabel,
       TextDirection? textDirection,
       bool? applyTextScaling,
       BlendMode? blendMode,
       bool? applyColorFilter,
     })

   Important Properties:

   icon
     - প্রদর্শনযোগ্য IconData।

   size
     - Icon-এর logical size।

   color
     - Icon-এর color।

   fill
     - Variable icon font-এর fill variation।

   weight
     - Variable icon font-এর weight variation।

   grade
     - Variable icon font-এর grade variation।

   opticalSize
     - Variable icon font-এর optical size variation।

   semanticLabel
     - Screen reader-এর জন্য অর্থবহ label।

   shadows
     - Icon-এর shadow নির্ধারণ করে।

   textDirection
     - Icon-এর text direction নির্ধারণ করে।

   applyTextScaling
     - Text scaling Icon-এর উপর প্রয়োগ হবে কি না নির্ধারণ করে।

2. Icons

   - Material icon constants-এর collection।

   উদাহরণ:

     Icons.home
     Icons.search
     Icons.settings
     Icons.share
     Icons.favorite
     Icons.delete

3. Icons.adaptive

   - Platform-adaptive IconData collection।

   উদাহরণ:

     Icons.adaptive.share
     Icons.adaptive.more
     Icons.adaptive.arrow_back

4. IconTheme

   - Icon-এর default theme configuration প্রদান করে।

5. IconThemeData

   - IconTheme-এর styling data সংরক্ষণ করে।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Icon
   - Icon প্রদর্শনের Widget।

2. IconData
   - Icon-এর graphical data।

3. Icons
   - Material icon constants।

4. Icons.adaptive
   - Adaptive icon data collection।

5. IconTheme
   - Icon-এর inherited theme প্রদান করে।

6. IconThemeData
   - Icon styling configuration।

7. IconButton
   - Clickable Icon button।

8. ImageIcon
   - ImageProvider থেকে icon প্রদর্শন করে।

9. Material
   - Material visual surface প্রদান করে।

10. Semantics
    - Accessibility information প্রদান করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Icon

   Icon(
     Icons.home,
     size: 40,
     color: Colors.teal,
   )

B. Adaptive Icon

   Icon(
     Icons.adaptive.share,
     size: 40,
   )

C. Custom Size

   Icon(
     Icons.settings,
     size: 60,
   )

D. Custom Color

   Icon(
     Icons.favorite,
     color: Colors.teal,
   )

E. Semantic Label

   Icon(
     Icons.search,
     semanticLabel: 'Search',
   )

F. Icon Theme

   IconTheme(
     data: const IconThemeData(
       color: Colors.teal,
       size: 40,
     ),
     child: const Icon(Icons.home),
   )

G. Important Notes

   - Icon Widget IconData গ্রহণ করে।
   - Icons হলো Material icon constants-এর collection।
   - Icons.adaptive হলো adaptive IconData collection।
   - সব Material icon-এর adaptive version নেই।
   - Icon-এর size logical pixel-এ নির্ধারিত হয়।
   - IconTheme-এর মাধ্যমে default icon styling নির্ধারণ করা যায়।
   - semanticLabel accessibility-এর জন্য গুরুত্বপূর্ণ।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Icon
2. IconData
3. Icons
4. IconTheme
5. IconThemeData
6. IconButton
7. ImageIcon
8. Semantics
9. Material
10. TextDirection

================================================================================
08. PRACTICE TASKS
================================================================================

1. একটি সাধারণ Icon তৈরি করুন।
2. Icons.adaptive.share ব্যবহার করুন।
3. Icons.share-এর সঙ্গে তুলনা করুন।
4. Icon-এর size পরিবর্তন করুন।
5. Icon-এর color পরিবর্তন করুন।
6. semanticLabel ব্যবহার করুন।
7. IconTheme ব্যবহার করে একাধিক Icon-এর styling নির্ধারণ করুন।
8. IconButton-এর মধ্যে Icon ব্যবহার করুন।
9. Icons এবং Icons.adaptive-এর পার্থক্য লিখুন।
10. Android ও iOS-এ adaptive icon পরীক্ষা করুন।

================================================================================
*/
