import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const WrapPracticeApp());

class WrapPracticeApp extends StatelessWidget {
  const WrapPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Wrap Widget Practice')),
        body: Center(
          child: Wrap(
            direction: Axis.horizontal,
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            runAlignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: const [
              Chip(label: Text('One')),
              Chip(label: Text('Two')),
              Chip(label: Text('Three')),
              Chip(label: Text('Four')),
              Chip(label: Text('Five')),
              Chip(label: Text('Six')),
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
2. Center Wrap-কে available body space-এর মধ্যে রাখে।
3. direction: Axis.horizontal children-কে horizontal run-এ সাজায়।
4. available width শেষ হলে Wrap পরের run তৈরি করে।
5. spacing: 8 একই run-এর adjacent children-এর মাঝে gap রাখে।
6. runSpacing: 8 আলাদা run-এর মাঝে gap রাখে।
7. alignment: WrapAlignment.center প্রতিটি run-এর children center করে।
8. runAlignment: WrapAlignment.center available cross-axis space-এর মধ্যে
   run-গুলো center করে।
9. crossAxisAlignment: WrapCrossAlignment.center একই run-এর children cross axis-এ
   center করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – WRAP
================================================================================

📌 Wrap-এর কাজ:
   - Row/Column-এর মতো children সাজায়, কিন্তু main-axis space শেষ হলে নতুন run
     তৈরি করে।
   - Horizontal direction-এ নতুন run সাধারণত নিচে তৈরি হয়।
   - Vertical direction-এ নতুন run সাধারণত পাশে তৈরি হয়।
   - Responsive chip, tag, button group ও ছোট item collection-এর জন্য উপযোগী।

📌 Widget type:
   - Wrap একটি MultiChildRenderObjectWidget।
   - এটি children: List<Widget> গ্রহণ করে।

📌 Alignment-এর পার্থক্য:
   1. alignment: একই run-এর main axis-এ child-দের position/spacing নিয়ন্ত্রণ করে।
   2. runAlignment: cross axis-এ একাধিক run-এর position/spacing নিয়ন্ত্রণ করে।
   3. crossAxisAlignment: একই run-এর child-দের cross-axis alignment নিয়ন্ত্রণ করে।

📌 Spacing:
   - spacing: একই run-এর adjacent child-এর gap।
   - runSpacing: adjacent run-এর gap।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. direction default Axis.horizontal।
   2. alignment ও runAlignment default WrapAlignment.start।
   3. crossAxisAlignment default WrapCrossAlignment.start।
   4. spacing ও runSpacing default 0.0।
   5. textDirection null হলে ambient Directionality ব্যবহার হয়।
   6. verticalDirection default VerticalDirection.down।
   7. clipBehavior default Clip.none।
   8. Wrap children-কে scroll করে না; content বড় হলে scrollable parent প্রয়োজন।

📌 শেখার লক্ষ্য:
   - Horizontal ও vertical wrapping করা।
   - spacing ও runSpacing-এর পার্থক্য বোঝা।
   - alignment, runAlignment ও crossAxisAlignment আলাদা করে বোঝা।
   - Wrap ও Row/Column-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – WRAP
================================================================================

Wrap({
  Key? key,
  Axis direction = Axis.horizontal,
  WrapAlignment alignment = WrapAlignment.start,
  double spacing = 0.0,
  WrapAlignment runAlignment = WrapAlignment.start,
  double runSpacing = 0.0,
  WrapCrossAlignment crossAxisAlignment = WrapCrossAlignment.start,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  Clip clipBehavior = Clip.none,
  List<Widget> children = const <Widget>[],
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. direction
   - Type: Axis
   - Default: Axis.horizontal
   - Horizontal বা vertical run direction নির্ধারণ করে।

3. alignment
   - Type: WrapAlignment
   - Default: WrapAlignment.start
   - প্রতিটি run-এর main axis-এ children align করে।

4. spacing
   - Type: double
   - Default: 0.0
   - একই run-এর children-এর মাঝে gap।

5. runAlignment
   - Type: WrapAlignment
   - Default: WrapAlignment.start
   - Cross axis-এ run-গুলোর alignment ও spacing নির্ধারণ করে।

6. runSpacing
   - Type: double
   - Default: 0.0
   - Adjacent run-গুলোর মাঝে gap।

7. crossAxisAlignment
   - Type: WrapCrossAlignment
   - Default: WrapCrossAlignment.start
   - একই run-এর children-এর cross-axis alignment নির্ধারণ করে।

8. textDirection
   - Type: TextDirection?
   - Default: null
   - Horizontal direction ও start/end resolution নিয়ন্ত্রণ করে।

9. verticalDirection
   - Type: VerticalDirection
   - Default: VerticalDirection.down
   - Vertical direction ও run ordering নিয়ন্ত্রণ করে।

10. clipBehavior
    - Type: Clip
    - Default: Clip.none
    - Wrap-এর child overflow clipping behavior নির্ধারণ করে।

11. children
    - Type: List<Widget>
    - Default: const <Widget>[]
    - Wrap-এর child widgets-এর list।

================================================================================
🇧🇩 4.1 WRAPALIGNMENT – ENUM VALUES
================================================================================

1. WrapAlignment.start
   - Run-এর শুরুতে children সাজায়।

2. WrapAlignment.end
   - Run-এর শেষে children সাজায়।

3. WrapAlignment.center
   - Run-এর মাঝখানে children সাজায়।

4. WrapAlignment.spaceBetween
   - Children-এর মাঝে সমান space দেয়; run-এর দুই প্রান্তে extra space নেই।

5. WrapAlignment.spaceAround
   - Children-এর চারপাশে সমান space দেয়।

6. WrapAlignment.spaceEvenly
   - Run-এর দুই প্রান্ত ও children-এর মাঝে সমান space দেয়।

📌 WrapAlignment alignment ও runAlignment—দুই parameter-এই ব্যবহার হয়।

================================================================================
🇧🇩 4.2 WRAPCROSSALIGNMENT – ENUM VALUES
================================================================================

1. WrapCrossAlignment.start
   - একই run-এর child-দের cross-axis start-এ align করে।

2. WrapCrossAlignment.end
   - একই run-এর child-দের cross-axis end-এ align করে।

3. WrapCrossAlignment.center
   - একই run-এর child-দের cross-axis center-এ align করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Row
   - এক run-এ horizontal children সাজায়; নিজে automatic wrap করে না।

2. Column
   - এক column-এ vertical children সাজায়; নিজে automatic wrap করে না।

3. Flow
   - CustomFlowDelegate দিয়ে custom multi-child positioning করে।

4. WrapAlignment
   - Run-এর main-axis ও run alignment নির্ধারণ করে।

5. WrapCrossAlignment
   - একই run-এর children cross-axis alignment নির্ধারণ করে।

6. Axis
   - Horizontal বা vertical direction নির্ধারণ করে।

7. SingleChildScrollView
   - Wrap-এর content viewport ছাড়ালে scrolling দিতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Wrap with spacing and multiple runs

Wrap(
  spacing: 8,
  runSpacing: 12,
  children: const [
    Chip(label: Text('One')),
    Chip(label: Text('Two')),
    Chip(label: Text('Three')),
    Chip(label: Text('Four')),
    Chip(label: Text('Five')),
    Chip(label: Text('Six')),
  ],
);

📌 B. Vertical Wrap

Wrap(
  direction: Axis.vertical,
  spacing: 8,
  runSpacing: 12,
  children: const [
    Chip(label: Text('One')),
    Chip(label: Text('Two')),
    Chip(label: Text('Three')),
    Chip(label: Text('Four')),
    Chip(label: Text('Five')),
    Chip(label: Text('Six')),
  ],
);

📌 C. Center each run

Wrap(
  alignment: WrapAlignment.center,
  spacing: 8,
  runSpacing: 8,
  children: const [
    Chip(label: Text('Flutter')),
    Chip(label: Text('Dart')),
    Chip(label: Text('Widgets')),
  ],
);

📌 D. Align runs in cross axis

SizedBox(
  height: 240,
  child: Wrap(
    runAlignment: WrapAlignment.spaceEvenly,
    spacing: 8,
    runSpacing: 8,
    children: const [
      Chip(label: Text('One')),
      Chip(label: Text('Two')),
      Chip(label: Text('Three')),
      Chip(label: Text('Four')),
    ],
  ),
);

📌 E. Scrollable Wrap

SingleChildScrollView(
  child: Wrap(
    spacing: 8,
    runSpacing: 8,
    children: List.generate(
      30,
      (index) => Chip(label: Text('Item $index')),
    ),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Wrap
- WrapAlignment
- WrapCrossAlignment
- Axis
- Row
- Column
- Flow
- FlowDelegate
- SingleChildScrollView
- Chip

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Wrap with chips that move to the next run.
2. Change spacing and runSpacing separately.
3. Use WrapAlignment.spaceEvenly.
4. Change direction to Axis.vertical.
5. Compare alignment and runAlignment.
6. Test all WrapCrossAlignment values.
7. Combine Wrap with Chip and Icon widgets.
8. Put a long Wrap inside SingleChildScrollView.
9. Compare Wrap with Row and Flow.

================================================================================
*/
