import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SizedBoxPracticeApp());

class SizedBoxPracticeApp extends StatelessWidget {
  const SizedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SizedBox Practice')),
        body: Center(
          child: SizedBox(
            width: 180,
            height: 100,
            child: ColoredBox(
              color: Colors.teal.shade100,
              child: const Center(child: Text('SizedBox')),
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
3. Center SizedBox-কে available space-এর কেন্দ্রে রাখে।
4. SizedBox width: 180 এবং height: 100 দিয়ে child-এর জন্য নির্দিষ্ট size
   constraints তৈরি করে।
5. ColoredBox ওই নির্ধারিত area-তে background color আঁকে।
6. Inner Center Text-কে SizedBox-এর মাঝখানে রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SIZEDBOX
================================================================================

📌 SizedBox-এর কাজ:
   - নির্দিষ্ট width এবং height constraint তৈরি করে।
   - Child-কে নির্দিষ্ট dimension-এর মধ্যে রাখে।
   - Child ছাড়াও fixed gap বা empty space তৈরি করতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. SizedBox একটি SingleChildRenderObjectWidget।
   2. width, height এবং child optional।
   3. width ও height দেওয়া হলে child-এর জন্য tight constraints তৈরি হয়।
   4. width বা height null হলে সেই axis-এ parent constraints কার্যকর থাকে।
   5. child null হলে নির্দিষ্ট dimension-এর empty box তৈরি হয়।
   6. SizedBox.expand parent-এর maximum available size নিতে চেষ্টা করে।
   7. SizedBox.shrink zero size-এর box তৈরি করে।
   8. SizedBox.square square dimension তৈরি করে।

📌 গুরুত্বপূর্ণ পার্থক্য:
   - SizedBox(width: 20) একটি width constraint তৈরি করে।
   - const SizedBox(width: 20, height: 20) fixed-size empty space-ও হতে পারে।
   - Container আরও বেশি decoration, padding, margin এবং alignment feature দেয়।
   - Spacer হলো Flex layout-এর remaining space ভাগ করে নেওয়ার widget।

📌 শেখার লক্ষ্য:
   - Fixed width ও height নির্ধারণ করা।
   - Empty spacing তৈরি করা।
   - expand, shrink ও square constructor ব্যবহার করা।
   - Parent constraints-এর সঙ্গে SizedBox-এর আচরণ বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SIZEDBOX
================================================================================

SizedBox({
  Key? key,
  double? width,
  double? height,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. width
   - Type: double?
   - Default: null
   - Child-এর width constraint নির্ধারণ করে।

3. height
   - Type: double?
   - Default: null
   - Child-এর height constraint নির্ধারণ করে।

4. child
   - Type: Widget?
   - Default: null
   - যে widget-কে নির্দিষ্ট constraints-এর মধ্যে রাখা হবে।

📌 Named Constructors:

1. SizedBox.expand({Key? key, Widget? child})
   - Parent-এর maximum available width ও height নেওয়ার চেষ্টা করে।

2. SizedBox.shrink({Key? key, Widget? child})
   - Zero width ও height constraints তৈরি করে।

3. SizedBox.square({Key? key, double? dimension, Widget? child})
   - একই dimension দিয়ে width ও height নির্ধারণ করে।

4. SizedBox.fromSize({Key? key, Size? size, Widget? child})
   - Size object থেকে width ও height নেয়।

5. SizedBox(width: ..., height: ...)
   - সাধারণ constructor দিয়ে custom dimension নির্ধারণ করে।

================================================================================
🇧🇩 4.1 SIZE – RELATED VALUE CLASS
================================================================================

Size(width, height)

📌 Common values:
   - Size.zero
   - Size.infinite
   - Size.square(dimension)
   - Size.fromWidth(width)
   - Size.fromHeight(height)

📌 SizedBox.fromSize(size: const Size(160, 80)) ব্যবহার করে Size object থেকে
   width ও height নির্ধারণ করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ConstrainedBox
   - Child-এর জন্য BoxConstraints নির্ধারণ করে।

2. Container
   - Size constraints-এর পাশাপাশি decoration, padding, margin ও alignment দেয়।

3. Spacer
   - Row, Column বা Flex-এর remaining space ভাগ করে নেয়।

4. Expanded
   - Flex-এর main axis-এ available space পূরণ করে।

5. Flexible
   - Flex child-এর available space ব্যবহার নিয়ন্ত্রণ করে।

6. Size
   - Width ও height-এর pair ধারণ করে।

7. BoxConstraints
   - Minimum ও maximum width/height constraint ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed size

const SizedBox(
  width: 160,
  height: 80,
  child: ColoredBox(color: Colors.teal),
);

📌 B. Empty horizontal gap

Row(
  children: const [
    Text('First'),
    SizedBox(width: 16),
    Text('Second'),
  ],
);

📌 C. Empty vertical gap

Column(
  children: const [
    Text('First'),
    SizedBox(height: 16),
    Text('Second'),
  ],
);

📌 D. Expand

const SizedBox.expand(
  child: ColoredBox(color: Colors.teal),
);

📌 E. Shrink

const SizedBox.shrink();

📌 F. Square

const SizedBox.square(
  dimension: 100,
  child: ColoredBox(color: Colors.teal),
);

📌 G. From Size

const SizedBox.fromSize(
  size: Size(180, 100),
  child: ColoredBox(color: Colors.teal),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SizedBox
- Size
- BoxConstraints
- ConstrainedBox
- Container
- Spacer
- Expanded
- Flexible
- Row
- Column
- Flex

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SizedBox with fixed width and height.
2. Create horizontal and vertical gaps between widgets.
3. Compare SizedBox.expand() and SizedBox.shrink().
4. Create a square using SizedBox.square().
5. Use SizedBox.fromSize() with a Size object.
6. Compare SizedBox with Container.
7. Use SizedBox inside Row and Column.
8. Test how parent constraints affect SizedBox dimensions.

================================================================================
*/
