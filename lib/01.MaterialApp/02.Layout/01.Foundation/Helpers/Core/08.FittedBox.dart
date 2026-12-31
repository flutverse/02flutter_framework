import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FittedBoxPracticeApp());

class FittedBoxPracticeApp extends StatelessWidget {
  const FittedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FittedBox Practice')),
        body: Center(
          child: SizedBox(
            width: 180,
            height: 100,
            child: ColoredBox(
              color: Colors.teal.shade100,
              child: const FittedBox(
                fit: BoxFit.contain,
                alignment: Alignment.center,
                child: Text(
                  'Scalable content',
                  style: TextStyle(fontSize: 40),
                ),
              ),
            ),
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
2. Scaffold একটি Material page structure তৈরি করে।
3. Center SizedBox-কে page-এর কেন্দ্রে রাখে।
4. SizedBox width ও height দিয়ে FittedBox-এর জন্য bounded area তৈরি করে।
5. ColoredBox ওই area-তে background color আঁকে।
6. FittedBox-এর child হলো বড় font size-এর Text।
7. BoxFit.contain Text-কে নির্ধারিত area-এর মধ্যে aspect ratio বজায় রেখে scale করে।
8. alignment: Alignment.center scaled child-কে মাঝখানে রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FITTEDBOX
================================================================================

📌 FittedBox-এর কাজ:
   - Child-কে নিজের layout bounds-এর মধ্যে scale ও position করে।
   - Fit behavior নির্ধারণ করতে BoxFit enum ব্যবহার করে।
   - এটি child-এর intrinsic layout size নিজে বদলায় না; paint/layout-এর সময়
     child-কে fit অনুযায়ী transform করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. FittedBox একটি SingleChildRenderObjectWidget।
   2. fit-এর default BoxFit.contain।
   3. alignment-এর default Alignment.center।
   4. clipBehavior-এর default Clip.none।
   5. child optional।
   6. Scaling দৃশ্যমান করতে parent-এর কাছ থেকে bounded constraints দরকার।
   7. BoxFit.fill aspect ratio বদলে দিতে পারে; contain/cover সাধারণত aspect ratio
      বজায় রাখে।

📌 BoxFit-এর ব্যবহার:
   - contain: পুরো child দেখা যায়; প্রয়োজন হলে ফাঁকা জায়গা থাকে।
   - cover: bounds পুরো পূরণ করে; child-এর কিছু অংশ crop হতে পারে।
   - fill: bounds পূরণ করে; aspect ratio বদলে যেতে পারে।
   - fitWidth / fitHeight: width বা height অনুযায়ী fit করে।
   - none: child-এর natural size ব্যবহার করে।
   - scaleDown: child বড় হলে ছোট করে, কিন্তু বড় করে না।

📌 শেখার লক্ষ্য:
   - FittedBox-এর fit ও alignment বোঝা।
   - BoxFit-এর বিভিন্ন value তুলনা করা।
   - bounded constraints-এর গুরুত্ব বোঝা।
   - clipBehavior-এর প্রভাব পর্যবেক্ষণ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FITTEDBOX
================================================================================

FittedBox({
  Key? key,
  BoxFit fit = BoxFit.contain,
  AlignmentGeometry alignment = Alignment.center,
  Clip clipBehavior = Clip.none,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. fit
   - Type: BoxFit
   - Default: BoxFit.contain
   - Child কীভাবে available bounds-এর মধ্যে fit হবে তা নির্ধারণ করে।

3. alignment
   - Type: AlignmentGeometry
   - Default: Alignment.center
   - Fitted child-কে bounds-এর মধ্যে position করে।

4. clipBehavior
   - Type: Clip
   - Default: Clip.none
   - Child paint করার সময় overflow হলে clipping behavior নির্ধারণ করে।

5. child
   - Type: Widget?
   - Default: null
   - যে widget scale ও fit করা হবে।

================================================================================
🇧🇩 4.1 BOXFIT – ENUM VALUES
================================================================================

1. BoxFit.contain
   - পুরো child visible রাখে; unused space থাকতে পারে।

2. BoxFit.cover
   - Available bounds পুরো পূরণ করে; কিছু অংশ crop হতে পারে।

3. BoxFit.fill
   - Width ও height আলাদাভাবে scale করে; aspect ratio বিকৃত হতে পারে।

4. BoxFit.fitWidth
   - Width অনুযায়ী fit করে।

5. BoxFit.fitHeight
   - Height অনুযায়ী fit করে।

6. BoxFit.none
   - Child-এর natural size-এ আঁকে।

7. BoxFit.scaleDown
   - প্রয়োজন হলে child ছোট করে; বড় করে না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BoxFit
   - FittedBox-এর fit behavior নির্ধারণের enum।

2. Alignment / AlignmentDirectional
   - Child-এর position নির্ধারণ করে।

3. AlignmentGeometry
   - Alignment ও AlignmentDirectional-এর common base type।

4. FittedSizes
   - applyBoxFit() থেকে fitted source ও destination size ধারণ করে।

5. applyBoxFit()
   - Source ও destination size এবং BoxFit অনুযায়ী fitting calculation করে।

6. Clip
   - Child-এর overflow paint clipping behavior নির্ধারণ করে।

7. SizedBox / ConstrainedBox
   - FittedBox-এর জন্য bounded dimensions তৈরি করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. BoxFit.contain

SizedBox(
  width: 180,
  height: 100,
  child: FittedBox(
    fit: BoxFit.contain,
    child: const Text('Long content', style: TextStyle(fontSize: 40)),
  ),
);

📌 B. BoxFit.cover

SizedBox(
  width: 180,
  height: 100,
  child: FittedBox(
    fit: BoxFit.cover,
    child: const Text('Long content', style: TextStyle(fontSize: 40)),
  ),
);

📌 C. BoxFit.fill

SizedBox(
  width: 180,
  height: 100,
  child: FittedBox(
    fit: BoxFit.fill,
    child: const Icon(Icons.star, size: 100),
  ),
);

📌 D. BoxFit.scaleDown

SizedBox(
  width: 180,
  height: 100,
  child: FittedBox(
    fit: BoxFit.scaleDown,
    child: const Text('Small or large content'),
  ),
);

📌 E. Custom alignment

SizedBox(
  width: 180,
  height: 100,
  child: FittedBox(
    alignment: Alignment.bottomRight,
    child: const Text('Bottom right'),
  ),
);

📌 F. Clip overflow

SizedBox(
  width: 120,
  height: 60,
  child: FittedBox(
    fit: BoxFit.none,
    clipBehavior: Clip.hardEdge,
    child: const Text('Long content', style: TextStyle(fontSize: 40)),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FittedBox
- BoxFit
- FittedSizes
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- Clip
- SizedBox
- ConstrainedBox
- Text

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place a large Text inside a fixed-size FittedBox.
2. Compare BoxFit.contain and BoxFit.cover.
3. Test BoxFit.fill and observe aspect ratio distortion.
4. Compare BoxFit.none with BoxFit.scaleDown.
5. Change alignment and observe child position.
6. Test Clip.none and Clip.hardEdge.
7. Remove the SizedBox constraints and compare the result.
8. Use FittedBox with an Icon and an Image.

================================================================================
*/
