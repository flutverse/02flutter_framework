import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ExpandedPracticeApp());

class ExpandedPracticeApp extends StatelessWidget {
  const ExpandedPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Expanded Widget Practice')),
        body: Center(
          child: Row(
            children: [
              Expanded(
                child: Container(height: 80, color: Colors.teal),
              ),
              Expanded(
                child: Container(height: 80, color: Colors.teal.shade300),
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold page structure তৈরি করে।
3. Center Row-কে available body space-এর মধ্যে রাখে।
4. Row-এর দুটি Expanded child remaining horizontal space ভাগ করে নেয়।
5. দুই Expanded-এর default flex value 1; তাই তারা সমান width পায়।
6. Expanded child-কে allocated width পুরোপুরি ব্যবহার করতে বাধ্য করে।
7. Container-এর height 80; Expanded শুধু Row-এর main axis অর্থাৎ width নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – EXPANDED
================================================================================

📌 Expanded-এর কাজ:
   - Row, Column বা Flex-এর remaining main-axis space child-কে fill করতে দেয়।
   - Expanded হলো Flexible-এর specialized form; fit সবসময় FlexFit.tight।
   - এটি ParentDataWidget<FlexParentData>।

📌 Flex space distribution:
   1. Flex প্রথমে non-flex children layout করে।
   2. Fixed spacing ও non-flex children-এর space বাদ দেয়।
   3. Remaining finite main-axis space flex factor অনুযায়ী ভাগ করে।
   4. Expanded child allocated space পুরোপুরি নেয়।

📌 Formula:

   Child allocation =
     Remaining main-axis space × (Child flex / Total flex)

📌 Example:
   Remaining width = 900
   First flex = 1
   Second flex = 2
   Total flex = 3

   First child = 900 × (1 / 3) = 300
   Second child = 900 × (2 / 3) = 600

📌 Important rules:
   1. Expanded অবশ্যই Row, Column বা Flex-এর child হতে হবে।
   2. Expanded-এর মাঝে অন্য RenderObjectWidget wrapper থাকলে ParentData error
      হতে পারে; সাধারণত Expanded-কে Flex-এর direct child হিসেবে রাখো।
   3. StatelessWidget বা StatefulWidget wrapper Expanded-এর আগে থাকতে পারে,
      যদি final render tree-তে Expanded সঠিক Flex parent পায়।
   4. Expanded-এর জন্য finite remaining main-axis space প্রয়োজন।
   5. Vertical SingleChildScrollView-এর Column-এ Expanded ব্যবহার করলে unbounded
      height-এর কারণে layout error হতে পারে।
   6. Expanded child-কে main axis-এ tight constraints দেয়।

📌 শেখার লক্ষ্য:
   - Remaining space ভাগ করা।
   - flex ratio ব্যবহার করা।
   - Row ও Column-এ Expanded ব্যবহার করা।
   - Expanded ও Flexible-এর পার্থক্য বোঝা।
   - Unbounded main-axis layout error এড়ানো।

================================================================================
🇧🇩 4. MAIN API REFERENCE – EXPANDED
================================================================================

Expanded({
  Key? key,
  int flex = 1,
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
   - flex > 0 হলে child flex অনুযায়ী remaining space পায়।
   - flex = 0 হলে FlexParentData অনুযায়ী child inflexible হিসেবে নিজের size নেয়;
     তাই Expanded দিয়ে space expand করাতে positive flex ব্যবহার করো।

3. child
   - Type: Widget
   - Required: Yes
   - Allocated space পূরণ করবে এমন widget।

📌 Expanded-এর fit:
   - FlexFit.tight
   - Expanded-এর fit পরিবর্তন করা যায় না।
   - Flexible ব্যবহার করলে FlexFit.loose বা FlexFit.tight বেছে নেওয়া যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Flexible
   - Flex child-কে allocated space ব্যবহার করতে দেয়; default fit FlexFit.loose।

2. FlexFit
   - tight: Child allocated space পুরোপুরি পূরণ করে।
   - loose: Child allocated space-এর মধ্যে নিজের প্রয়োজনীয় size নিতে পারে।

3. FlexParentData
   - Flex-এর child-এর flex factor ও parent data ধারণ করে।

4. Flex
   - Row ও Column-এর base layout widget।

5. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

6. MainAxisAlignment
   - Main axis-এ children-এর position ও spacing নির্ধারণ করে।

7. CrossAxisAlignment
   - Cross axis-এ children-এর alignment নির্ধারণ করে।

8. Spacer
   - Flex-এর মধ্যে flexible empty space তৈরি করে; internally tight Flexible ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Different flex values

Row(
  children: [
    Expanded(
      flex: 1,
      child: Container(height: 80, color: Colors.teal),
    ),
    Expanded(
      flex: 2,
      child: Container(height: 80, color: Colors.teal.shade300),
    ),
  ],
);

📌 B. Expanded inside Column

Column(
  children: [
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.teal,
        child: const Center(child: Text('Top')),
      ),
    ),
    Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.teal.shade300,
        child: const Center(child: Text('Bottom')),
      ),
    ),
  ],
);

📌 C. Expanded with Text

Row(
  children: [
    Expanded(
      child: Text(
        'This is a long text that uses the available horizontal space.',
      ),
    ),
    const Icon(Icons.arrow_forward),
  ],
);

📌 D. Expanded with Images

Row(
  children: [
    Expanded(
      child: Image.network(
        'https://picsum.photos/500/300',
        height: 150,
        fit: BoxFit.cover,
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      child: Image.network(
        'https://picsum.photos/500/301',
        height: 150,
        fit: BoxFit.cover,
      ),
    ),
  ],
);

📌 E. Expanded with Spacer

Row(
  children: const [
    Text('Home'),
    Spacer(),
    Icon(Icons.person),
  ],
);

📌 F. Expanded inside a Card

Card(
  child: Row(
    children: [
      const Icon(Icons.person, size: 40),
      Expanded(
        child: ListTile(
          title: const Text('User Name'),
          subtitle: const Text('user@example.com'),
        ),
      ),
      const Icon(Icons.arrow_forward_ios),
    ],
  ),
);

📌 G. Fixed size + Expanded

Row(
  children: [
    Container(
      width: 100,
      height: 80,
      color: Colors.teal,
    ),
    Expanded(
      child: Container(
        height: 80,
        color: Colors.teal.shade300,
      ),
    ),
  ],
);

📌 H. Expanded in a bounded scrollable region

SizedBox(
  height: 300,
  child: Column(
    children: [
      Expanded(
        child: Container(color: Colors.teal),
      ),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Expanded
- Flexible
- Flex
- FlexFit
- FlexParentData
- Row
- Column
- Spacer
- MainAxisSize
- MainAxisAlignment
- CrossAxisAlignment
- SizedBox
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Divide a Row into two equal Expanded children.
2. Use flex values 1:2 and compare widths.
3. Use flex values 1:2:3 in three children.
4. Place Expanded inside a Column and divide height.
5. Combine a fixed-width Container with Expanded.
6. Place Text inside Expanded and observe wrapping.
7. Compare Expanded with Flexible(fit: FlexFit.loose).
8. Use Spacer to create flexible empty space.
9. Place Expanded inside a bounded SizedBox and inside an unbounded scroll view;
   compare the results.
10. Fix an Expanded ParentData or unbounded-constraint error.

================================================================================
*/
