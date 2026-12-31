import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FlexPracticeApp());

class FlexPracticeApp extends StatelessWidget {
  const FlexPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Flex Widget Practice')),
        body: Center(
          child: Flex(
            direction: Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 8,
            children: [
              Container(
                width: 70,
                height: 70,
                color: Colors.teal,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 70,
                height: 70,
                color: Colors.teal.shade300,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 70,
                height: 70,
                color: Colors.teal.shade700,
                child: const Center(child: Text('Three')),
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
2. Center Flex-কে body-এর মধ্যে রাখে।
3. direction: Axis.horizontal children-কে পাশাপাশি সাজায়।
4. mainAxisAlignment.spaceEvenly horizontal main axis-এর free space সমানভাবে
   বণ্টন করে।
5. crossAxisAlignment.center children-কে vertical cross axis-এ center করে।
6. spacing: 8 adjacent children-এর মাঝে 8 logical pixels gap যোগ করে।
7. তিনটি Container হলো Flex-এর children।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FLEX
================================================================================

📌 Flex-এর কাজ:
   - একাধিক child-কে একটি নির্বাচিত axis বরাবর সাজায়।
   - direction: Axis.horizontal হলে children horizontal-এ সাজে।
   - direction: Axis.vertical হলে children vertical-এ সাজে।
   - Flex হলো Row ও Column-এর base multi-child layout widget।

📌 Widget hierarchy:
   MaterialApp → Scaffold → Center → Flex → Container

📌 Row, Column ও Flex:
   - Row = Flex(direction: Axis.horizontal)।
   - Column = Flex(direction: Axis.vertical)।
   - Flex-এ direction runtime-এ নির্বাচন করা যায়।

📌 Main ও Cross Axis:
   - Horizontal direction: Main axis horizontal, cross axis vertical।
   - Vertical direction: Main axis vertical, cross axis horizontal।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. direction required।
   2. children default empty list।
   3. mainAxisAlignment default MainAxisAlignment.start।
   4. mainAxisSize default MainAxisSize.max।
   5. crossAxisAlignment default CrossAxisAlignment.center।
   6. textDirection null হলে ambient Directionality থেকে নেয়।
   7. verticalDirection default VerticalDirection.down।
   8. CrossAxisAlignment.baseline ব্যবহার করলে horizontal direction ও textBaseline
      প্রয়োজন।
   9. spacing adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।
   10. Flex নিজে scroll বা wrap করে না।

📌 Overflow:
   - Non-flex children-এর মোট size available main-axis space ছাড়ালে RenderFlex
     overflow হতে পারে।
   - Expanded/Flexible কেবল finite main-axis space থাকলে উপযোগী।
   - Natural-size content scroll করতে SingleChildScrollView ব্যবহার করো।
   - Children next line-এ নিতে Wrap ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Axis.horizontal ও Axis.vertical ব্যবহার করা।
   - Main/Cross axis বুঝতে পারা।
   - Row ও Column-এর সঙ্গে Flex-এর সম্পর্ক বোঝা।
   - Flex space distribution ও overflow সমাধান বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLEX
================================================================================

Flex({
  Key? key,
  required Axis direction,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  Clip clipBehavior = Clip.none,
  List<Widget> children = const <Widget>[],
  double spacing = 0.0,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. direction
   - Type: Axis
   - Required: Yes
   - Main axis horizontal নাকি vertical হবে তা নির্ধারণ করে।

3. mainAxisAlignment
   - Type: MainAxisAlignment
   - Default: MainAxisAlignment.start
   - Main axis-এ children-এর position ও spacing নিয়ন্ত্রণ করে।

4. mainAxisSize
   - Type: MainAxisSize
   - Default: MainAxisSize.max
   - Flex main axis-এ minimum নাকি maximum available size নেবে তা নির্ধারণ করে।

5. crossAxisAlignment
   - Type: CrossAxisAlignment
   - Default: CrossAxisAlignment.center
   - Cross axis-এ children align করে।

6. textDirection
   - Type: TextDirection?
   - Default: null
   - Horizontal direction ও start/end resolution নিয়ন্ত্রণ করে।
   - null হলে Directionality থেকে নেয়।

7. verticalDirection
   - Type: VerticalDirection
   - Default: VerticalDirection.down
   - Vertical direction ও start/end resolution নিয়ন্ত্রণ করে।

8. textBaseline
   - Type: TextBaseline?
   - Default: null
   - CrossAxisAlignment.baseline-এর জন্য baseline type নির্ধারণ করে।

9. clipBehavior
   - Type: Clip
   - Default: Clip.none
   - Flex-এর content bounds-এর বাইরে paint হলে clipping হবে কি না নিয়ন্ত্রণ করে।

10. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Flex-এর child widgets-এর list।

11. spacing
    - Type: double
    - Default: 0.0
    - Adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।

================================================================================
🇧🇩 4.1 DIRECTION – AXIS ENUM
================================================================================

1. Axis.horizontal
   - Children horizontal direction-এ সাজে।

2. Axis.vertical
   - Children vertical direction-এ সাজে।

================================================================================
🇧🇩 4.2 FLEX ALIGNMENT – RELATED ENUMS
================================================================================

1. MainAxisAlignment
   - start, end, center, spaceBetween, spaceAround, spaceEvenly।

2. MainAxisSize
   - min, max।

3. CrossAxisAlignment
   - start, end, center, stretch, baseline।

4. TextDirection
   - ltr, rtl।

5. VerticalDirection
   - up, down।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Row
   - Horizontal Flex-এর specialized widget।

2. Column
   - Vertical Flex-এর specialized widget।

3. Expanded
   - Allocated main-axis space child-কে পুরো fill করতে বাধ্য করে।

4. Flexible
   - Child-কে allocated main-axis space-এর মধ্যে loose বা tight fit দেয়।

5. Spacer
   - Flex-এর মধ্যে flexible empty space তৈরি করে।

6. Wrap
   - Available space শেষ হলে children-কে পরের run-এ সাজায়।

7. SingleChildScrollView
   - একটি child subtree-কে scrollable করে।

8. FlexParentData
   - Flex child-এর flex factor ও fit data ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Horizontal Flex

Flex(
  direction: Axis.horizontal,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 B. Vertical Flex

Flex(
  direction: Axis.vertical,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 C. MainAxisAlignment

Flex(
  direction: Axis.horizontal,
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 D. CrossAxisAlignment

Flex(
  direction: Axis.horizontal,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Container(width: 60, height: 60, color: Colors.teal),
    Container(width: 60, height: 100, color: Colors.teal.shade300),
    Container(width: 60, height: 80, color: Colors.teal.shade700),
  ],
);

📌 E. Flex with Expanded

Flex(
  direction: Axis.horizontal,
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

📌 F. Flex with spacing

Flex(
  direction: Axis.horizontal,
  spacing: 12,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 G. MainAxisSize.min

Flex(
  direction: Axis.horizontal,
  mainAxisSize: MainAxisSize.min,
  children: const [
    Icon(Icons.home),
    Text('Home'),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Flex
- Axis
- Row
- Column
- Expanded
- Flexible
- Spacer
- MainAxisAlignment
- MainAxisSize
- CrossAxisAlignment
- FlexFit
- FlexParentData
- TextDirection
- VerticalDirection
- Wrap
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create Flex with Axis.horizontal.
2. Change direction to Axis.vertical.
3. Compare the result with Row and Column.
4. Use MainAxisAlignment.spaceBetween.
5. Use CrossAxisAlignment.stretch.
6. Use Expanded with flex values 1:2.
7. Add spacing between children.
8. Compare MainAxisSize.min and max.
9. Create a Flex overflow and solve it using scrolling or Wrap.
10. Build a responsive layout that selects Axis based on available width.

================================================================================
*/
