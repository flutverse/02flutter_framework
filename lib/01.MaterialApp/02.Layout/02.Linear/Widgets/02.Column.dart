import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColumnPracticeApp());

class ColumnPracticeApp extends StatelessWidget {
  const ColumnPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Column Widget Practice')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 60,
                color: Colors.teal,
                child: const Center(child: Text('One')),
              ),
              Container(
                width: 100,
                height: 60,
                color: Colors.teal.shade300,
                child: const Center(child: Text('Two')),
              ),
              Container(
                width: 100,
                height: 60,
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
3. Center Column-কে page-এর কেন্দ্রে রাখে।
4. Column-এর children list-এ তিনটি Container দেওয়া হয়েছে।
5. mainAxisAlignment.spaceEvenly vertical main axis-এ দুই প্রান্ত ও children-এর
   মাঝখানে সমান free space বণ্টন করে।
6. crossAxisAlignment.center children-কে horizontal cross axis-এ center করে।
7. প্রতিটি Container-এর child Text-কে Center দিয়ে মাঝখানে রাখা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – COLUMN
================================================================================

📌 Column-এর কাজ:
   - একাধিক child widget-কে vertical direction-এ সাজায়।
   - Column হলো Flex-এর specialized form; direction Axis.vertical।
   - Column একটি MultiChildRenderObjectWidget; এটি children list গ্রহণ করে।

📌 Widget hierarchy:
   MaterialApp → Scaffold → Center → Column → Container → Center → Text

📌 Main ও Cross Axis:
   - Main axis: Vertical।
   - Cross axis: Horizontal।
   - mainAxisAlignment vertical position ও spacing নিয়ন্ত্রণ করে।
   - crossAxisAlignment horizontal alignment নিয়ন্ত্রণ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. children-এর default empty list।
   2. mainAxisAlignment default MainAxisAlignment.start।
   3. mainAxisSize default MainAxisSize.max।
   4. crossAxisAlignment default CrossAxisAlignment.center।
   5. textDirection null হলে ambient Directionality থেকে নেয়।
   6. verticalDirection default VerticalDirection.down।
   7. spacing adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।
   8. CrossAxisAlignment.baseline vertical Flex direction-এ supported নয়।
   9. Column নিজে scroll বা wrap করে না; প্রয়োজন হলে SingleChildScrollView বা
      ListView ব্যবহার করো।

📌 Overflow:
   - Children-এর মোট height available height ছাড়িয়ে গেলে RenderFlex overflow হতে পারে।
   - সমাধান হিসেবে Expanded, Flexible, SingleChildScrollView অথবা ListView
     বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - Vertical layout তৈরি করা।
   - Main/Cross axis alignment বোঝা।
   - Expanded ও Flexible ব্যবহার করা।
   - Column overflow শনাক্ত ও সমাধান করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLUMN
================================================================================

Column({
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
   - Vertical main axis-এ children position ও spacing নিয়ন্ত্রণ করে।

3. mainAxisSize
   - Type: MainAxisSize
   - Default: MainAxisSize.max
   - Column main axis-এ minimum নাকি maximum available height নেবে তা নির্ধারণ করে।

4. crossAxisAlignment
   - Type: CrossAxisAlignment
   - Default: CrossAxisAlignment.center
   - Horizontal cross axis-এ children align করে।

5. textDirection
   - Type: TextDirection?
   - Default: null
   - Horizontal cross-axis start/end নির্ধারণ করে; null হলে Directionality থেকে নেয়।

6. verticalDirection
   - Type: VerticalDirection
   - Default: VerticalDirection.down
   - Vertical main-axis start/end direction নির্ধারণ করে।

7. textBaseline
   - Type: TextBaseline?
   - Default: null
   - Flex API-তে baseline type parameter; Column-এর vertical direction-এ
     CrossAxisAlignment.baseline supported নয়।

8. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - Column-এর child widgets-এর list।

9. spacing
   - Type: double
   - Default: 0.0
   - Adjacent children-এর মাঝে fixed logical-pixel gap যোগ করে।

================================================================================
🇧🇩 4.1 MAINAXISALIGNMENT – ENUM VALUES
================================================================================

1. start
   - Main axis-এর শুরুতে children সাজায়; সাধারণত top।

2. end
   - Main axis-এর শেষে children সাজায়; সাধারণত bottom।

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
   - Horizontal cross-axis-এর start side-এ; TextDirection অনুযায়ী left/right।

2. end
   - Horizontal cross-axis-এর end side-এ; TextDirection অনুযায়ী right/left।

3. center
   - Horizontal cross-axis-এর center।

4. stretch
   - Children-কে available cross-axis width পর্যন্ত stretch করে।

5. baseline
   - Column-এর vertical main-axis direction-এ supported নয়।

================================================================================
🇧🇩 4.3 MAINAXISSIZE – ENUM VALUES
================================================================================

1. MainAxisSize.max
   - Parent constraints যতটুকু অনুমতি দেয়, ততটুকু height নিতে চেষ্টা করে।
   - Default।

2. MainAxisSize.min
   - Children-এর প্রয়োজনীয় height অনুযায়ী যতটা সম্ভব ছোট হয়, parent constraints
     মেনে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Flex
   - Row ও Column-এর base multi-child layout widget।

2. Row
   - Children-কে horizontal direction-এ সাজায়।

3. Expanded
   - Flex-এর remaining main-axis space child-কে fill করতে দেয়।

4. Flexible
   - Flex child-কে available space ব্যবহার করতে দেয়, কিন্তু সবসময় fill বাধ্য করে না।

5. Spacer
   - Flex-এর মধ্যে flexible empty space তৈরি করে।

6. Wrap
   - Available space শেষ হলে children-কে পরের line-এ সাজায়।

7. SingleChildScrollView
   - Column-কে vertical scrollable region-এর মধ্যে রাখতে পারে।

8. ListView
   - বড় বা dynamic vertical list-এর জন্য scrollable widget।

9. SizedBox
   - Fixed gap বা dimension তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Column with icon and text

Column(
  children: const [
    Icon(Icons.person, color: Colors.teal, size: 40),
    SizedBox(height: 8),
    Text('User Profile'),
  ],
);

📌 B. Column with Expanded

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
        color: Colors.teal,
        child: const Center(child: Text('Bottom')),
      ),
    ),
  ],
);

📌 C. Column with Flexible

Column(
  children: [
    Flexible(
      child: Container(
        width: double.infinity,
        height: 100,
        color: Colors.teal,
        child: const Text('Flexible Widget'),
      ),
    ),
    Container(
      width: double.infinity,
      height: 80,
      color: Colors.teal,
    ),
  ],
);

📌 D. Column with MainAxisSize.min

Column(
  mainAxisSize: MainAxisSize.min,
  children: const [
    Icon(Icons.home),
    Text('Home'),
  ],
);

📌 E. Column with spacing

Column(
  spacing: 12,
  children: const [
    Text('First'),
    Text('Second'),
    Text('Third'),
  ],
);

📌 F. Column with SingleChildScrollView

SingleChildScrollView(
  child: Column(
    children: [
      Container(height: 300, color: Colors.teal),
      Container(height: 300, color: Colors.teal.shade300),
      Container(height: 300, color: Colors.teal.shade700),
    ],
  ),
);

📌 G. Column overflow solutions
   - Use Expanded/Flexible when children should share available height.
   - Use SingleChildScrollView for a small, single scrollable page.
   - Use ListView for a long or dynamic list.
   - Use Wrap only when children should move to another line.

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Column
- Flex
- Row
- MainAxisAlignment
- CrossAxisAlignment
- MainAxisSize
- Expanded
- Flexible
- Spacer
- Wrap
- SingleChildScrollView
- ListView
- SizedBox
- TextDirection
- VerticalDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Column with three colored Containers.
2. Compare all MainAxisAlignment values.
3. Compare CrossAxisAlignment.start, end, center and stretch.
4. Compare MainAxisSize.max and MainAxisSize.min.
5. Use Expanded to divide available height equally.
6. Use Flexible beside a fixed-height child.
7. Add spacing between children.
8. Create a vertically scrollable Column.
9. Create a Column that overflows, then solve it with scrolling.
10. Compare Column with Row.

================================================================================
*/
