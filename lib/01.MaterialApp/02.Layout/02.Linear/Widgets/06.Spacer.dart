import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SpacerPracticeApp());

class SpacerPracticeApp extends StatelessWidget {
  const SpacerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Spacer Widget Practice')),
        body: Center(
          child: Row(
            children: const [
              Icon(Icons.menu),
              Spacer(flex: 2),
              Icon(Icons.search),
              Spacer(flex: 1),
              Icon(Icons.person),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. Center Row-কে body-এর মধ্যে রাখে।
3. Row-এর main axis horizontal।
4. Spacer(flex: 2) প্রথম icon-এর পরে তুলনামূলক বেশি flexible space নেয়।
5. Spacer(flex: 1) পরের icon-এর পরে তুলনামূলক কম flexible space নেয়।
6. দুই Spacer-এর flex ratio 2:1।
7. Row-এর bounded width থেকে fixed child-এর space বাদ দিয়ে অবশিষ্ট space
   Spacer-গুলোর মধ্যে ভাগ হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SPACER
================================================================================

📌 Spacer-এর কাজ:
   - Row, Column বা Flex-এর children-এর মাঝে flexible empty space তৈরি করে।
   - Remaining main-axis space flex factor অনুযায়ী নেয়।
   - Spacer-এর child parameter নেই; এটি নিজেই empty space তৈরি করে।

📌 Internal behavior:
   - Spacer একটি StatelessWidget।
   - এটি internally Flexible(fit: FlexFit.tight) এবং SizedBox.shrink() ব্যবহার করে।
   - তাই Spacer allocated main-axis space পুরোটা নেয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. flex-এর default value 1।
   2. flex > 0 হলে Spacer remaining space নেয়; flex = 0 হলে flexible space নেয় না।
   3. Spacer অবশ্যই Row, Column বা Flex-এর child হতে হবে।
   4. Parent Flex-এর main axis-এ finite available space থাকতে হবে।
   5. Spacer child widget গ্রহণ করে না।
   6. Spacer-এর কারণে MainAxisAlignment.spaceBetween/spaceAround/spaceEvenly
      প্রত্যাশিতভাবে কাজ নাও করতে পারে, কারণ Spacer নিজেই remaining space নিয়ে নেয়।
   7. Scroll view-এর unbounded main axis-এ Spacer ব্যবহার করলে flex layout error
      হতে পারে।

📌 শেখার লক্ষ্য:
   - Flexible gap তৈরি করা।
   - flex ratio দিয়ে unequal space বণ্টন করা।
   - Spacer ও SizedBox-এর পার্থক্য বোঝা।
   - Unbounded main-axis সমস্যা এড়ানো।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SPACER
================================================================================

Spacer({
  Key? key,
  int flex = 1,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. flex
   - Type: int
   - Default: 1
   - Sibling flex children-এর তুলনায় Spacer কতটুকু remaining space পাবে তা নির্ধারণ করে।
   - flex > 0 হলে remaining space নেয়; flex = 0 হলে space allocate হয় না।

📌 Spacer-এর child, width, height, alignment বা fit parameter নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Flexible
   - Flex child-এর জন্য flex ও fit parent data সরবরাহ করে।

2. FlexFit.tight
   - Child-কে allocated main-axis space পুরো নিতে বাধ্য করে।
   - Spacer internally এই fit ব্যবহার করে।

3. SizedBox.shrink
   - Zero-size child হিসেবে Spacer-এর internal child।

4. Expanded
   - Child-সহ tight flexible space তৈরি করে।

5. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

6. MainAxisAlignment
   - Main axis-এ children-এর position ও spacing নিয়ন্ত্রণ করে।

7. FlexParentData
   - Flex child-এর flex factor ও fit data ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Equal flexible gaps

Row(
  children: const [
    Icon(Icons.home),
    Spacer(),
    Icon(Icons.search),
    Spacer(),
    Icon(Icons.person),
  ],
);

📌 B. Unequal flexible gaps

Row(
  children: const [
    Icon(Icons.menu),
    Spacer(flex: 2),
    Icon(Icons.search),
    Spacer(flex: 1),
    Icon(Icons.person),
  ],
);

📌 C. Spacer inside Column

SizedBox(
  height: 300,
  child: Column(
    children: const [
      Text('Top'),
      Spacer(),
      Text('Bottom'),
    ],
  ),
);

📌 D. Spacer with fixed spacing

Row(
  children: const [
    Text('Left'),
    SizedBox(width: 8),
    Spacer(),
    Text('Right'),
  ],
);

📌 E. Spacer with Expanded

Row(
  children: [
    const Icon(Icons.menu),
    const Spacer(),
    Expanded(
      child: Container(
        height: 48,
        color: Colors.teal,
        alignment: Alignment.center,
        child: const Text('Flexible content'),
      ),
    ),
  ],
);

📌 F. Avoid unbounded main-axis use

// Avoid placing Spacer in a vertical Column that receives
// unbounded height from a vertical SingleChildScrollView.

SingleChildScrollView(
  child: Column(
    children: const [
      Text('Content'),
      SizedBox(height: 24),
      Text('More content'),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Spacer
- Flexible
- Expanded
- FlexFit
- FlexParentData
- Flex
- Row
- Column
- MainAxisSize
- MainAxisAlignment
- SizedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Row with two Spacer widgets.
2. Compare Spacer() and Spacer(flex: 2).
3. Use Spacer inside a Column with a fixed height.
4. Combine Spacer with fixed SizedBox spacing.
5. Combine Spacer with Expanded.
6. Compare Spacer with SizedBox.
7. Observe how Spacer affects MainAxisAlignment.spaceBetween.
8. Test Spacer inside a vertical SingleChildScrollView and understand the error.
9. Create a header Row with logo, flexible gap and profile icon.

================================================================================
*/
