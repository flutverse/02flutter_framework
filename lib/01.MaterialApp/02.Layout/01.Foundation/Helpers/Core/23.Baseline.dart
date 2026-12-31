import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BaselinePracticeApp());

class BaselinePracticeApp extends StatelessWidget {
  const BaselinePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Baseline Practice')),
        body: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Baseline(
                baseline: 56,
                baselineType: TextBaseline.alphabetic,
                child: Text(
                  'Small',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(width: 12),
              Baseline(
                baseline: 56,
                baselineType: TextBaseline.alphabetic,
                child: Text(
                  'Large',
                  style: TextStyle(fontSize: 40),
                ),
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
3. Row দুইটি Baseline widget-কে পাশাপাশি রাখে।
4. দুইটি Baseline widget-এ baseline: 56 দেওয়া হয়েছে।
5. baselineType: TextBaseline.alphabetic alphabetic baseline ব্যবহার করে।
6. দুই Text-এর font size আলাদা হলেও তাদের alphabetic baseline একই vertical
   coordinate-এ align হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BASELINE
================================================================================

📌 Baseline-এর কাজ:
   - Child-এর text baseline-কে নির্দিষ্ট vertical coordinate-এ position করে।
   - আলাদা font size-এর Text পাশাপাশি রাখলে baseline align করতে কাজে লাগে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Baseline একটি SingleChildRenderObjectWidget।
   2. baseline ও baselineType required।
   3. child optional।
   4. baseline হলো Baseline widget-এর top edge থেকে child-এর baseline পর্যন্ত
      logical pixel distance।
   5. baselineType নির্ধারণ করে alphabetic নাকি ideographic baseline ব্যবহার হবে।
   6. Child-এর RenderBox baseline information সরবরাহ করতে হবে; baseline না থাকলে
      layout exception হতে পারে।
   7. baseline value negative হতে পারে না।

📌 Baseline ও Row baseline alignment:
   - Baseline widget child-কে নির্দিষ্ট y-position-এ বসায়।
   - Row-এর CrossAxisAlignment.baseline একাধিক child-এর baseline align করে;
     এর জন্য Row-এর textBaseline property দিতে হয়।

📌 শেখার লক্ষ্য:
   - Alphabetic ও ideographic baseline বোঝা।
   - Different font sizes baseline-align করা।
   - Baseline widget ও Row baseline alignment-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BASELINE
================================================================================

Baseline({
  Key? key,
  required double baseline,
  required TextBaseline baselineType,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. baseline
   - Type: double
   - Required: Yes
   - Baseline widget-এর top edge থেকে child baseline পর্যন্ত distance।
   - Value non-negative হতে হবে।

3. baselineType
   - Type: TextBaseline
   - Required: Yes
   - কোন ধরনের baseline ব্যবহার হবে তা নির্ধারণ করে।

4. child
   - Type: Widget?
   - Default: null
   - যে widget-কে নির্দিষ্ট baseline-এ position করা হবে।

================================================================================
🇧🇩 4.1 TEXTBASELINE – ENUM VALUES
================================================================================

1. TextBaseline.alphabetic
   - Latin alphabet-এর glyph alignment-এর জন্য ব্যবহৃত baseline।

2. TextBaseline.ideographic
   - Ideographic text glyph alignment-এর জন্য ব্যবহৃত baseline।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Row
   - CrossAxisAlignment.baseline ব্যবহার করে children-এর baseline align করতে পারে।

2. CrossAxisAlignment.baseline
   - Flex-এর cross axis-এ child baseline alignment নির্ধারণ করে।

3. TextBaseline
   - Alphabetic ও ideographic baseline type নির্ধারণ করে।

4. TextStyle
   - Font size, font family ও text metrics নির্ধারণে প্রভাব ফেলে।

5. Text
   - Text rendering এবং baseline information সরবরাহ করে।

6. TextPainter
   - Text layout ও baseline metrics calculate করতে ব্যবহৃত হয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Align two different font sizes

Row(
  children: const [
    Baseline(
      baseline: 48,
      baselineType: TextBaseline.alphabetic,
      child: Text('Small', style: TextStyle(fontSize: 16)),
    ),
    Baseline(
      baseline: 48,
      baselineType: TextBaseline.alphabetic,
      child: Text('Large', style: TextStyle(fontSize: 36)),
    ),
  ],
);

📌 B. Use ideographic baseline

Baseline(
  baseline: 48,
  baselineType: TextBaseline.ideographic,
  child: const Text('Text'),
);

📌 C. Row baseline alignment

Row(
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: const [
    Text('Small', style: TextStyle(fontSize: 16)),
    Text('Large', style: TextStyle(fontSize: 36)),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Baseline
- TextBaseline
- RenderBaseline
- Row
- CrossAxisAlignment
- Text
- TextStyle
- TextPainter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Align two Text widgets with different font sizes using Baseline.
2. Change the baseline distance and observe vertical position.
3. Compare alphabetic and ideographic baselines.
4. Compare Baseline widgets with Row CrossAxisAlignment.baseline.
5. Add an Icon next to Text and inspect baseline behavior.
6. Try a child that does not provide baseline information.
7. Change font family and font size and observe the baseline.

================================================================================
*/
