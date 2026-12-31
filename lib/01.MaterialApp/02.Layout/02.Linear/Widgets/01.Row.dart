import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RowPracticeApp());

class RowPracticeApp extends StatelessWidget {
  const RowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Row Widget Practice')),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                color: Colors.teal,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 80,
                height: 80,
                color: Colors.teal.shade300,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 80,
                height: 80,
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center Row-কে page-এর কেন্দ্রে রাখে।
4. Row-এর children list-এ তিনটি Container দেওয়া হয়েছে।
5. mainAxisAlignment.spaceEvenly horizontal main axis-এ দুই প্রান্ত ও children-এর
   মাঝখানে সমান free space বণ্টন করে।
6. crossAxisAlignment.center children-কে vertical cross axis-এ center করে।
7. প্রতিটি Container-এর child Text-কে Center দিয়ে মাঝখানে রাখা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ROW
================================================================================

📌 Row-এর কাজ:
   - একাধিক child widget-কে horizontal direction-এ সাজায়।
   - Row হলো Flex-এর specialized form; direction Axis.horizontal।
   - Row একটি MultiChildRenderObjectWidget; এটি children list গ্রহণ করে।

📌 Widget hierarchy:
   MaterialApp → Scaffold → Center → Row → Container → Center → Text

📌 Main ও Cross Axis:
   - Main axis: Horizontal।
   - Cross axis: Vertical।
   - mainAxisAlignment horizontal position ও spacing নিয়ন্ত্রণ করে।
   - crossAxisAlignment vertical alignment নিয়ন্ত্রণ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. children-এর default empty list।
   2. mainAxisAlignment default MainAxisAlignment.start।
   3. mainAxisSize default MainAxisSize.max।
   4. crossAxisAlignment default CrossAxisAlignment.center।
   5. textDirection null হলে ambient Directionality থেকে direction নেয়।
   6. verticalDirection default VerticalDirection.down।
   7. CrossAxisAlignment.baseline ব্যবহার করলে textBaseline দিতে হয়।
   8. spacing adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।
   9. Row নিজে scroll বা wrap করে না; প্রয়োজন হলে SingleChildScrollView বা Wrap
      ব্যবহার করো।

📌 Overflow:
   - Child-গুলোর মোট width available width ছাড়িয়ে গেলে RenderFlex overflow হতে পারে।
   - সমাধান হিসেবে Expanded, Flexible, horizontal SingleChildScrollView অথবা Wrap
     বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - Horizontal layout তৈরি করা।
   - Main/Cross axis alignment বোঝা।
   - Expanded ও Flexible ব্যবহার করা।
   - Row overflow শনাক্ত ও সমাধান করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ROW
================================================================================

Row({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  List<Widget> children = const <Widget>[],
  double spacing = 0.0,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. mainAxisAlignment
   - Type: MainAxisAlignment
   - Default: MainAxisAlignment.start
   - Horizontal main axis-এ children position ও spacing নিয়ন্ত্রণ করে।

3. mainAxisSize
   - Type: MainAxisSize
   - Default: MainAxisSize.max
   - Row main axis-এ minimum নাকি maximum available width নেবে তা নির্ধারণ করে।

4. crossAxisAlignment
   - Type: CrossAxisAlignment
   - Default: CrossAxisAlignment.center
   - Vertical cross axis-এ children align করে।

5. textDirection
   - Type: TextDirection?
   - Default: null
   - Horizontal direction নির্ধারণ করে; null হলে Directionality থেকে নেয়।

6. verticalDirection
   - Type: VerticalDirection
   - Default: VerticalDirection.down
   - Vertical cross-axis start/end direction নির্ধারণ করে।

7. textBaseline
   - Type: TextBaseline?
   - Default: null
   - CrossAxisAlignment.baseline-এর জন্য baseline type নির্ধারণ করে।

8. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Row-এর child widgets-এর list।

9. spacing
   - Type: double
   - Default: 0.0
   - Adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।

================================================================================
🇧🇩 4.1 MAINAXISALIGNMENT – ENUM VALUES
================================================================================

1. start
   - Main axis-এর শুরুতে children সাজায়।

2. end
   - Main axis-এর শেষে children সাজায়।

3. center
   - Main axis-এর মাঝখানে children সাজায়।

4. spaceBetween
   - Children-এর মাঝখানে সমান space; দুই প্রান্তে extra space নেই।

5. spaceAround
   - প্রতিটি child-এর চারপাশে সমান space; প্রান্তে অর্ধেক space।

6. spaceEvenly
   - দুই প্রান্ত ও children-এর মাঝখানে সমান space।

================================================================================
🇧🇩 4.2 CROSSAXISALIGNMENT – ENUM VALUES
================================================================================

1. start
   - Vertical cross-axis-এর শুরুতে; VerticalDirection অনুযায়ী top/bottom।

2. end
   - Vertical cross-axis-এর শেষে; VerticalDirection অনুযায়ী bottom/top।

3. center
   - Vertical cross-axis-এর center।

4. stretch
   - Children-কে available cross-axis height পর্যন্ত stretch করে।

5. baseline
   - Children-এর text baseline align করে; textBaseline required।

================================================================================
🇧🇩 4.3 MAINAXISSIZE – ENUM VALUES
================================================================================

1. MainAxisSize.max
   - Parent constraints যতটুকু অনুমতি দেয়, ততটুকু width নিতে চেষ্টা করে।
   - Default।

2. MainAxisSize.min
   - Children-এর প্রয়োজনীয় width অনুযায়ী যতটা সম্ভব ছোট হয়, parent constraints
     মেনে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Flex
   - Row ও Column-এর base multi-child layout widget।

2. Column
   - Children-কে vertical direction-এ সাজায়।

3. Expanded
   - Flex-এর remaining main-axis space child-কে fill করতে দেয়।

4. Flexible
   - Flex child-কে available space ব্যবহার করতে দেয়, কিন্তু সবসময় fill বাধ্য করে না।

5. Spacer
   - Flex-এর মধ্যে flexible empty space তৈরি করে।

6. Wrap
   - Available space শেষ হলে children-কে পরের line-এ সাজায়।

7. SingleChildScrollView
   - Row-কে horizontal scrollable region-এর মধ্যে রাখতে পারে।

8. SizedBox
   - Fixed gap বা dimension তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Row with icon and text

Row(
  children: const [
    Icon(Icons.email, color: Colors.teal),
    SizedBox(width: 8),
    Text('Email Address'),
  ],
);

📌 B. Row with Expanded

Row(
  children: [
    Expanded(
      child: Container(
        height: 60,
        color: Colors.teal,
        child: const Center(child: Text('Left')),
      ),
    ),
    Expanded(
      child: Container(
        height: 60,
        color: Colors.teal,
        child: const Center(child: Text('Right')),
      ),
    ),
  ],
);

📌 C. Row with Flexible

Row(
  children: [
    Flexible(
      child: Container(
        height: 60,
        color: Colors.teal,
        child: const Text('Flexible Widget'),
      ),
    ),
    Container(width: 80, height: 60, color: Colors.teal),
  ],
);

📌 D. Row with MainAxisSize.min

Row(
  mainAxisSize: MainAxisSize.min,
  children: const [
    Icon(Icons.home),
    Text('Home'),
  ],
);

📌 E. Row with spacing

Row(
  spacing: 12,
  children: const [
    Icon(Icons.home),
    Icon(Icons.search),
    Icon(Icons.person),
  ],
);

📌 F. Horizontal scrolling Row

SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: List.generate(
      10,
      (index) => Container(
        width: 100,
        height: 80,
        margin: const EdgeInsets.all(8),
        color: Colors.teal,
        child: Center(child: Text('Item $index')),
      ),
    ),
  ),
);

📌 G. Row overflow solution
   - Use Expanded/Flexible when children should share available width.
   - Use horizontal SingleChildScrollView when all children must retain natural size.
   - Use Wrap when children should move to another line.

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Row
- Flex
- Column
- MainAxisAlignment
- CrossAxisAlignment
- MainAxisSize
- Expanded
- Flexible
- Spacer
- Wrap
- SingleChildScrollView
- SizedBox
- TextDirection
- VerticalDirection
- TextBaseline

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Row with three colored Containers.
2. Compare all MainAxisAlignment values.
3. Compare all CrossAxisAlignment values.
4. Compare MainAxisSize.max and MainAxisSize.min.
5. Use Expanded to divide available width equally.
6. Use Flexible beside a fixed-width child.
7. Add spacing between children.
8. Create a horizontally scrollable Row.
9. Create a Row that overflows, then solve it with Expanded or scrolling.
10. Compare Row with Wrap.

================================================================================
*/
