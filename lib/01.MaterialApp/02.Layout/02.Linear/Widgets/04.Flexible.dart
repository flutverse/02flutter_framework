import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FlexiblePracticeApp());

class FlexiblePracticeApp extends StatelessWidget {
  const FlexiblePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Flexible Widget Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('FlexFit.loose'),
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.loose,
                    child: SizedBox(
                      width: 100,
                      height: 80,
                      child: Container(color: Colors.teal),
                    ),
                  ),
                  Container(width: 80, height: 80, color: Colors.teal.shade300),
                ],
              ),
              const SizedBox(height: 24),
              const Text('FlexFit.tight'),
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.tight,
                    child: SizedBox(
                      width: 100,
                      height: 80,
                      child: Container(color: Colors.teal.shade700),
                    ),
                  ),
                  Container(width: 80, height: 80, color: Colors.teal.shade300),
                ],
              ),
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
2. Center Column-কে body-এর মধ্যে রাখে।
3. প্রথম Row-তে Flexible(fit: FlexFit.loose) ব্যবহার করা হয়েছে।
4. Loose fit-এ child allocated maximum width-এর চেয়ে ছোট হতে পারে; এখানে
   SizedBox নিজের width 100 রাখে।
5. দ্বিতীয় Row-তে Flexible(fit: FlexFit.tight) ব্যবহার করা হয়েছে।
6. Tight fit-এ child-কে allocated main-axis space পুরোটা নিতে হয়।
7. দুই Row-তেই fixed orange Container-এর width 80; তাই Flexible-এর available
   remaining space তুলনা করা যায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FLEXIBLE
================================================================================

📌 Flexible-এর কাজ:
   - Row, Column বা Flex-এর remaining main-axis space child-এর জন্য allocate করে।
   - fit অনুযায়ী child allocated space পুরো নেবে, নাকি তার চেয়ে ছোট হতে পারবে
     তা নির্ধারণ করে।
   - Flexible হলো ParentDataWidget<FlexParentData>।
   - Expanded হলো Flexible-এর subclass এবং FlexFit.tight ব্যবহার করে।

📌 Flex space distribution:
   1. Flex প্রথমে non-flex children layout করে।
   2. Fixed spacing ও non-flex children-এর space বাদ দেয়।
   3. Remaining finite main-axis space flex factor অনুযায়ী ভাগ করে।
   4. Flexible-এর fit অনুযায়ী child tight বা loose constraints পায়।

📌 FlexFit:
   - FlexFit.loose: Child allocated space-এর মধ্যে নিজের প্রয়োজনীয় size নিতে পারে।
   - FlexFit.tight: Child allocated space পুরোপুরি পূরণ করে।

📌 Important rules:
   1. Flexible অবশ্যই Row, Column বা Flex-এর child হতে হবে।
   2. Flexible-কে সাধারণত Flex-এর direct child হিসেবে রাখো; মাঝখানে অন্য
      RenderObjectWidget দিলে ParentData error হতে পারে।
   3. flex > 0 হলে child flex অনুযায়ী remaining space পায়। flex = 0 হলে child inflexible হিসেবে নিজের size নেয়।
   4. fit-এর default FlexFit.loose।
   5. Unbounded main-axis-এ non-zero flex ব্যবহার করলে layout rules মানতে হবে;
      mainAxisSize.max বা tight fit unbounded layout-এ assertion তৈরি করতে পারে।
   6. Flexible child-কে নিজে hide বা scroll করে না।

📌 শেখার লক্ষ্য:
   - Flex space distribution বোঝা।
   - flex ও fit ব্যবহার করা।
   - FlexFit.loose এবং FlexFit.tight তুলনা করা।
   - Expanded ও Flexible-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLEXIBLE
================================================================================

Flexible({
  Key? key,
  int flex = 1,
  FlexFit fit = FlexFit.loose,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. flex
   - Type: int
   - Default: 1
   - Remaining main-axis space-এর কত অংশ child পাবে তা নির্ধারণ করে।
   - flex > 0 হলে remaining space ভাগ করে; flex = 0 হলে child inflexible হিসেবে নিজের size নেয়।

3. fit
   - Type: FlexFit
   - Default: FlexFit.loose
   - Child allocated space পুরো নেবে নাকি নিজের প্রয়োজনীয় size নিতে পারবে তা নির্ধারণ করে।

4. child
   - Type: Widget
   - Required: Yes
   - Flex-এর মধ্যে layout হওয়া widget।

================================================================================
🇧🇩 4.1 FLEXFIT – ENUM VALUES
================================================================================

1. FlexFit.loose
   - Child allocated main-axis space-এর সর্বোচ্চ সীমা পায়।
   - Child চাইলে ছোট size নিতে পারে।
   - Flexible-এর default fit।

2. FlexFit.tight
   - Child-কে allocated main-axis space পুরোটা নিতে বাধ্য করে।
   - Expanded এই fit ব্যবহার করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Expanded
   - Flexible-এর subclass; FlexFit.tight ব্যবহার করে।

2. FlexParentData
   - Flex child-এর flex factor ও fit parent data ধারণ করে।

3. Flex
   - Row ও Column-এর base layout widget।

4. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

5. MainAxisAlignment
   - Main axis-এ children-এর position ও spacing নির্ধারণ করে।

6. CrossAxisAlignment
   - Cross axis-এ children-এর alignment নির্ধারণ করে।

7. Spacer
   - Flexible empty space তৈরি করে; internally tight Flexible ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Flexible with different flex values

Row(
  children: [
    Flexible(
      flex: 1,
      child: Container(height: 80, color: Colors.teal),
    ),
    Flexible(
      flex: 2,
      child: Container(height: 80, color: Colors.teal.shade700),
    ),
  ],
);

📌 B. Flexible with loose fit and natural child size

Row(
  children: [
    Flexible(
      fit: FlexFit.loose,
      child: const SizedBox(
        width: 100,
        height: 80,
        child: ColoredBox(color: Colors.teal),
      ),
    ),
    Container(width: 80, height: 80, color: Colors.teal.shade300),
  ],
);

📌 C. Flexible with tight fit

Row(
  children: [
    Flexible(
      fit: FlexFit.tight,
      child: const SizedBox(
        width: 100,
        height: 80,
        child: ColoredBox(color: Colors.teal),
      ),
    ),
    Container(width: 80, height: 80, color: Colors.teal.shade300),
  ],
);

📌 D. Flexible inside Column

Column(
  children: [
    Flexible(
      child: Container(
        width: double.infinity,
        color: Colors.teal,
      ),
    ),
    Container(
      height: 80,
      width: double.infinity,
      color: Colors.teal.shade300,
    ),
  ],
);

📌 E. Expanded and Flexible together

Row(
  children: [
    Expanded(
      child: Container(height: 80, color: Colors.teal),
    ),
    Flexible(
      fit: FlexFit.loose,
      child: const SizedBox(
        width: 100,
        height: 80,
        child: ColoredBox(color: Colors.teal.shade300),
      ),
    ),
  ],
);

📌 F. Flexible with Text

Row(
  children: [
    Flexible(
      child: const Text(
        'This long text can wrap within its allocated width.',
      ),
    ),
    const Icon(Icons.arrow_forward),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Flexible
- Expanded
- FlexFit
- FlexParentData
- Flex
- Row
- Column
- Spacer
- MainAxisSize
- MainAxisAlignment
- CrossAxisAlignment
- SizedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Row with Flexible(fit: FlexFit.loose).
2. Change fit to FlexFit.tight and compare child size.
3. Use flex values 1:2 and compare allocations.
4. Place Flexible inside a Column.
5. Combine Flexible with a fixed-size child.
6. Use Flexible with Text and observe text wrapping.
7. Compare Flexible with Expanded.
8. Use Flexible with Spacer in a Row.
9. Test Flexible in bounded and unbounded main-axis layouts.
10. Fix a ParentData error caused by placing Flexible under the wrong parent.

================================================================================
*/
