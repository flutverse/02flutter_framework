import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SafeAreaPracticeApp());

class SafeAreaPracticeApp extends StatelessWidget {
  const SafeAreaPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SafeArea Practice')),
        body: SafeArea(
          left: true,
          top: true,
          right: true,
          bottom: true,
          minimum: const EdgeInsets.all(12),
          child: Container(
            width: double.infinity,
            color: Colors.teal.shade100,
            alignment: Alignment.center,
            child: const Text('Safe content'),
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold app bar এবং body area তৈরি করে।
3. SafeArea body content-কে system UI ও display cutout-এর safe padding থেকে
   দূরে রাখে।
4. left, top, right ও bottom নির্ধারণ করে কোন কোন side-এর safe padding প্রয়োগ হবে।
5. minimum: EdgeInsets.all(12) safe padding-এর পাশাপাশি minimum 12 logical pixels
   spacing নিশ্চিত করে।
6. Container SafeArea-এর safe region-এর মধ্যে content দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SAFEAREA
================================================================================

📌 SafeArea-এর কাজ:
   - Device notch, status bar, rounded screen corner এবং system gesture area-এর
     মতো unsafe region থেকে content দূরে রাখে।
   - MediaQuery-এর padding ব্যবহার করে safe inset প্রয়োগ করে।
   - Child subtree-এর MediaQuery padding update করে, যাতে nested SafeArea একই
     padding বারবার প্রয়োগ না করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. SafeArea একটি StatelessWidget।
   2. left, top, right ও bottom-এর default true।
   3. minimum-এর default EdgeInsets.zero।
   4. maintainBottomViewPadding-এর default false।
   5. maintainBottomViewPadding true হলে bottom safe area-এর জন্য
      MediaQuery.viewPadding ব্যবহার করে।
   6. SafeArea keyboard-এর viewInsets সরিয়ে দেয় না; keyboard handling-এর জন্য
      MediaQuery.viewInsets বা Scaffold behavior বিবেচনা করতে হয়।
   7. SafeArea সাধারণত Scaffold body-এর content-এর চারপাশে ব্যবহার করা হয়।

📌 শেখার লক্ষ্য:
   - Safe inset বোঝা।
   - SafeArea-এর side flags ব্যবহার করা।
   - minimum ও maintainBottomViewPadding-এর কাজ বোঝা।
   - MediaQuery padding ও viewPadding-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SAFEAREA
================================================================================

SafeArea({
  Key? key,
  bool left = true,
  bool top = true,
  bool right = true,
  bool bottom = true,
  EdgeInsets minimum = EdgeInsets.zero,
  bool maintainBottomViewPadding = false,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. left
   - Type: bool
   - Default: true
   - Left safe padding প্রয়োগ করবে কি না।

3. top
   - Type: bool
   - Default: true
   - Top safe padding প্রয়োগ করবে কি না।

4. right
   - Type: bool
   - Default: true
   - Right safe padding প্রয়োগ করবে কি না।

5. bottom
   - Type: bool
   - Default: true
   - Bottom safe padding প্রয়োগ করবে কি না।

6. minimum
   - Type: EdgeInsets
   - Default: EdgeInsets.zero
   - Safe inset-এর পাশাপাশি minimum padding নির্ধারণ করে।

7. maintainBottomViewPadding
   - Type: bool
   - Default: false
   - Bottom safe area-এর জন্য MediaQuery.viewPadding ব্যবহার করবে কি না।

8. child
   - Type: Widget?
   - Default: null
   - যে content-কে safe area-এর মধ্যে রাখা হবে।

================================================================================
🇧🇩 4.1 MEDIAQUERY – RELATED SAFE AREA VALUES
================================================================================

MediaQueryData-এর relevant properties:

1. padding
   - System UI-এর কারণে বর্তমানে obscured edge inset।

2. viewPadding
   - System UI-এর persistent safe inset; keyboard আসা-যাওয়ার সঙ্গে একইভাবে
     পরিবর্তিত হয় না।

3. viewInsets
   - Keyboard-এর মতো system UI দ্বারা সম্পূর্ণ obscured area নির্দেশ করে।

4. size
   - বর্তমান logical screen size।

📌 SafeArea child subtree-এর জন্য ব্যবহৃত side-এর MediaQuery.padding remove করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MediaQuery
   - Screen metrics, padding, viewPadding ও viewInsets সরবরাহ করে।

2. MediaQueryData
   - Screen এবং system inset-related values ধারণ করে।

3. Scaffold
   - App page structure এবং keyboard inset behavior পরিচালনা করে।

4. Padding
   - নির্দিষ্ট inner spacing তৈরি করে; system safe inset নিজে detect করে না।

5. SliverSafeArea
   - CustomScrollView-এর sliver content-এর জন্য safe-area behavior দেয়।

6. EdgeInsets
   - minimum safe spacing নির্ধারণে ব্যবহৃত হয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Safe area on all sides

SafeArea(
  child: const Text('Safe content'),
);

📌 B. Only top and bottom

SafeArea(
  left: false,
  right: false,
  child: const Text('Top and bottom safe'),
);

📌 C. Add minimum spacing

SafeArea(
  minimum: const EdgeInsets.all(16),
  child: const Text('Safe content with minimum spacing'),
);

📌 D. Maintain bottom view padding

SafeArea(
  maintainBottomViewPadding: true,
  child: const Text('Bottom view padding maintained'),
);

📌 E. Read safe padding

final padding = MediaQuery.paddingOf(context);
final viewPadding = MediaQuery.viewPaddingOf(context);
final viewInsets = MediaQuery.viewInsetsOf(context);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SafeArea
- SliverSafeArea
- MediaQuery
- MediaQueryData
- EdgeInsets
- Scaffold
- Padding
- View
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Wrap a Scaffold body with SafeArea.
2. Disable left and right safe padding.
3. Change the minimum EdgeInsets.
4. Compare maintainBottomViewPadding true and false.
5. Read MediaQuery.padding and MediaQuery.viewPadding.
6. Open the keyboard and inspect MediaQuery.viewInsets.
7. Use SliverSafeArea inside a CustomScrollView.
8. Test the layout on a device with a display cutout.

================================================================================
*/
