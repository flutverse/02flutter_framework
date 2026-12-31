import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MainVsCrossAxisPracticeApp());

class MainVsCrossAxisPracticeApp extends StatelessWidget {
  const MainVsCrossAxisPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Main Axis vs Cross Axis')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Row: Main = Horizontal, Cross = Vertical'),
                const SizedBox(height: 8),
                Container(
                  width: 320,
                  height: 90,
                  color: Colors.grey.shade300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(width: 40, color: Colors.teal),
                      Container(width: 40, color: Colors.teal),
                      Container(width: 40, color: Colors.teal),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Column: Main = Vertical, Cross = Horizontal'),
                const SizedBox(height: 8),
                Container(
                  width: 320,
                  height: 180,
                  color: Colors.grey.shade300,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(height: 30, color: Colors.teal),
                      Container(height: 30, color: Colors.teal),
                      Container(height: 30, color: Colors.teal),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CONCEPT OVERVIEW – MAIN AXIS AND CROSS AXIS
================================================================================

📌 Main Axis:
   - Flex direction বরাবর যে axis-এ children সাজানো হয়।
   - MainAxisAlignment এই axis বরাবর child position ও spacing নিয়ন্ত্রণ করে।

📌 Cross Axis:
   - Main axis-এর perpendicular axis।
   - CrossAxisAlignment এই axis বরাবর child alignment নিয়ন্ত্রণ করে।

📌 Row ও Column-এর axis mapping:

1. Row
   - Main Axis: Horizontal।
   - Cross Axis: Vertical।

2. Column
   - Main Axis: Vertical।
   - Cross Axis: Horizontal।

3. Flex
   - direction: Axis.horizontal হলে Row-এর মতো।
   - direction: Axis.vertical হলে Column-এর মতো।

📌 গুরুত্বপূর্ণ:
   - Row-এর horizontal start/end TextDirection দ্বারা প্রভাবিত হয়।
   - Column-এর vertical start/end VerticalDirection দ্বারা প্রভাবিত হয়।
   - CrossAxisAlignment.baseline ব্যবহার করতে Row-তে textBaseline দিতে হয়।

================================================================================
🇧🇩 3. HOW ALIGNMENT WORKS
================================================================================

1. MainAxisAlignment
   - Main axis-এ children-এর আগে, মাঝে ও পরে free space কীভাবে বণ্টন হবে তা নির্ধারণ করে।
   - MainAxisSize.max হলে Flex available main-axis space নিতে পারে।
   - MainAxisSize.min হলে children-এর প্রয়োজনীয় space অনুযায়ী size নেয়।

2. CrossAxisAlignment
   - Cross axis-এ child start, end, center বা stretch হবে কি না নির্ধারণ করে।
   - baseline value text baseline অনুযায়ী child align করে।
   - CrossAxisAlignment.stretch child-কে cross-axis constraints অনুযায়ী stretch করে।

3. Parent constraints
   - MainAxisAlignment-এর space* values কাজ করতে main axis-এ free space থাকতে হয়।
   - MainAxisSize.min বা unbounded main axis-এ space distribution প্রত্যাশিতভাবে
     নাও দেখা যেতে পারে।

================================================================================
🇧🇩 4. MAINAXISALIGNMENT – ENUM VALUES
================================================================================

1. MainAxisAlignment.start
   - Main axis-এর শুরুতে children সাজায়।
   - Default value।

2. MainAxisAlignment.end
   - Main axis-এর শেষে children সাজায়।

3. MainAxisAlignment.center
   - Main axis-এর মাঝখানে children সাজায়।

4. MainAxisAlignment.spaceBetween
   - Children-এর মাঝখানে সমান space; দুই প্রান্তে extra space থাকে না।

5. MainAxisAlignment.spaceAround
   - প্রতিটি child-এর চারপাশে সমান space; দুই প্রান্তের space মাঝের gap-এর অর্ধেক।

6. MainAxisAlignment.spaceEvenly
   - দুই প্রান্ত ও children-এর মাঝখানে সমান space।

📌 Row ও Column-এর default mainAxisAlignment হলো MainAxisAlignment.start।

================================================================================
🇧🇩 4.1 CROSSAXISALIGNMENT – ENUM VALUES
================================================================================

1. CrossAxisAlignment.start
   - Cross axis-এর শুরুতে children align করে।
   - Default নয়।

2. CrossAxisAlignment.end
   - Cross axis-এর শেষে children align করে।

3. CrossAxisAlignment.center
   - Cross axis-এর মাঝখানে children align করে।
   - Row ও Column-এর default value।

4. CrossAxisAlignment.stretch
   - Children-কে cross axis-এ available extent পর্যন্ত stretch করে।

5. CrossAxisAlignment.baseline
   - Text baseline অনুযায়ী children align করে।
   - Horizontal Flex (সাধারণত Row) এবং textBaseline value প্রয়োজন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MainAxisSize
   - Flex main axis-এ min নাকি max size নেবে তা নির্ধারণ করে।

2. Axis
   - Flex-এর direction horizontal নাকি vertical নির্ধারণ করে।

3. TextDirection
   - Horizontal direction-এর start/end resolve করে।

4. VerticalDirection
   - Vertical direction-এর start/end resolve করে।

5. TextBaseline
   - Alphabetic বা ideographic baseline নির্ধারণ করে।

6. Row / Column / Flex
   - Main ও cross axis alignment parameters গ্রহণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Main axis center in Row

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: const [
    Icon(Icons.home),
    Icon(Icons.star),
  ],
);

📌 B. Cross axis end in Row

SizedBox(
  height: 100,
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: const [
      Icon(Icons.home, size: 24),
      Icon(Icons.star, size: 48),
    ],
  ),
);

📌 C. Main axis spaceBetween in Column

SizedBox(
  height: 200,
  child: Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: const [
      Text('Top'),
      Text('Middle'),
      Text('Bottom'),
    ],
  ),
);

📌 D. Cross axis stretch in Column

SizedBox(
  width: 240,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(height: 40, color: Colors.teal),
      Container(height: 40, color: Colors.teal),
    ],
  ),
);

📌 E. Baseline alignment in Row

Row(
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: const [
    Text('A', style: TextStyle(fontSize: 24)),
    Text('B', style: TextStyle(fontSize: 48)),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Row
- Column
- Flex
- MainAxisAlignment
- CrossAxisAlignment
- MainAxisSize
- Axis
- TextDirection
- VerticalDirection
- TextBaseline

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Row with MainAxisAlignment.center and CrossAxisAlignment.end.
2. Create a Column with MainAxisAlignment.spaceEvenly.
3. Compare spaceBetween, spaceAround and spaceEvenly.
4. Use CrossAxisAlignment.stretch in a Row.
5. Use CrossAxisAlignment.stretch in a Column.
6. Align different-sized Text widgets with baseline alignment.
7. Change Row to Column and observe how the axes swap.
8. Change TextDirection and VerticalDirection and observe start/end behavior.

================================================================================
*/
