import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  double sliderValue = 0.6;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Slider.adaptive')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Slider.adaptive(
                  value: sliderValue,
                  onChanged: (value) {
                    setState(() {
                      sliderValue = value;
                    });
                  },
                  min: 0,
                  max: 1,
                  divisions: 10,
                  activeColor: Colors.teal,
                  thumbColor: Colors.teal,
                ),
                Text('Value: ${sliderValue.toStringAsFixed(1)}'),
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
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে Slider.adaptive ব্যবহার করে একটি platform-adaptive Slider তৈরি
করা হয়েছে।

Slider সরালে তার value পরিবর্তিত হয় এবং Text-এ নতুন value দেখা যায়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Slider-এর পরিবর্তনশীল value সংরক্ষণ করে।

2. _MyAppState

   - Slider-এর state পরিচালনা করে।

3. double sliderValue = 0.6;

   - Slider-এর বর্তমান value সংরক্ষণ করে।
   - প্রাথমিক value 0.6।

4. Slider.adaptive()

   - Platform অনুযায়ী adaptive Slider তৈরি করে।

5. value

   - Slider-এর বর্তমান অবস্থান নির্ধারণ করে।

6. onChanged

   - Slider সরালে callback চালু হয়।
   - নতুন double value প্রদান করে।

7. setState()

   - State পরিবর্তন করে এবং Widget rebuild করে।

8. min

   - Slider-এর সর্বনিম্ন value নির্ধারণ করে।

9. max

   - Slider-এর সর্বোচ্চ value নির্ধারণ করে।

10. divisions

    - Slider-কে নির্দিষ্ট সংখ্যক discrete interval-এ ভাগ করে।

11. activeColor

    - Active অংশের color নির্ধারণ করে।

12. thumbColor

    - Slider thumb-এর color নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC – SLIDER.ADAPTIVE
================================================================================

Slider হলো Flutter-এর একটি input Widget।

এটি একটি নির্দিষ্ট range-এর মধ্যে numeric value নির্বাচন করতে ব্যবহৃত হয়।

Slider.adaptive হলো Slider-এর adaptive constructor।

এটি platform অনুযায়ী উপযুক্ত Slider appearance নির্বাচন করে।

Slider-এর ব্যবহার:

- Volume control
- Brightness control
- Audio playback position
- Percentage selection
- Numeric range selection

Slider-এর দুটি গুরুত্বপূর্ণ অংশ:

1. Track
   - Slider-এর horizontal line।
   - Active এবং inactive অংশ থাকে।

2. Thumb
   - Track-এর উপর থাকা draggable control।
   - Thumb সরিয়ে value পরিবর্তন করা হয়।

Continuous Slider:

  divisions: null

  - নির্দিষ্ট step ছাড়াই value পরিবর্তন করা যায়।

Discrete Slider:

  divisions: 10

  - Slider নির্দিষ্ট interval-এ value পরিবর্তন করে।
  - এখানে 10টি division তৈরি হয়।

Slider এবং Slider.adaptive:

Slider:
  - Material Slider Widget।
  - Material Design appearance ব্যবহার করে।

Slider.adaptive:
  - Platform-aware Slider তৈরি করে।
  - Platform অনুযায়ী adaptive appearance ব্যবহার করে।

State Management:

Slider নিজে application-এর value সংরক্ষণ করে না।

Parent Widget-এর মাধ্যমে value নিয়ন্ত্রণ করা হয়।

  value:
    - বর্তমান Slider value।

  onChanged:
    - নতুন value পাওয়ার callback।

  setState():
    - নতুন value অনুযায়ী UI rebuild করে।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Slider.adaptive()

   Constructor:

     Slider.adaptive({
       Key? key,
       required double value,
       required ValueChanged<double>? onChanged,
       double min = 0.0,
       double max = 1.0,
       int? divisions,
       Color? activeColor,
       Color? thumbColor,
       ...
     })

   Important Properties:

   value
     - বর্তমান Slider value।

   onChanged
     - Value পরিবর্তনের callback।
     - null হলে Slider disabled থাকে।

   min
     - সর্বনিম্ন value।

   max
     - সর্বোচ্চ value।

   divisions
     - Discrete interval-এর সংখ্যা।
     - null হলে continuous Slider।

   activeColor
     - Active track-এর color।

   thumbColor
     - Thumb-এর color।

2. Slider

   - Material Slider Widget।

3. ValueChanged<double>

   - Double value গ্রহণকারী callback type।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Slider
   - Material Slider Widget।

2. Slider.adaptive
   - Adaptive Slider constructor।

3. CupertinoSlider
   - Cupertino-style Slider Widget।

4. ValueChanged<double>
   - Double value পরিবর্তনের callback type।

5. StatefulWidget
   - Mutable state ধারণকারী Widget তৈরি করে।

6. State<T>
   - StatefulWidget-এর state সংরক্ষণ করে।

7. setState()
   - State পরিবর্তনের পরে Widget rebuild করে।

8. RangeSlider
   - একটি range-এর minimum ও maximum value নির্বাচন করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Slider

   Slider.adaptive(
     value: 0.5,
     onChanged: (value) {
       print(value);
     },
   )

B. Custom Range

   Slider.adaptive(
     value: 50,
     min: 0,
     max: 100,
     onChanged: (value) {},
   )

C. Discrete Slider

   Slider.adaptive(
     value: 5,
     min: 0,
     max: 10,
     divisions: 10,
     onChanged: (value) {},
   )

D. Continuous Slider

   Slider.adaptive(
     value: 0.5,
     min: 0,
     max: 1,
     divisions: null,
     onChanged: (value) {},
   )

E. Disabled Slider

   Slider.adaptive(
     value: 0.5,
     onChanged: null,
   )

F. Important Notes

   - Slider-এর value অবশ্যই min ও max-এর মধ্যে থাকতে হবে।
   - divisions null হলে continuous Slider তৈরি হয়।
   - divisions নির্ধারণ করলে discrete Slider তৈরি হয়।
   - divisions অবশ্যই positive integer হতে হবে।
   - onChanged null হলে Slider disabled হয়।
   - Slider-এর state parent Widget পরিচালনা করে।
   - Slider.adaptive এবং Responsive Slider এক বিষয় নয়।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Slider
   - Material Slider Widget।

2. Slider.adaptive
   - Adaptive Slider constructor।

3. CupertinoSlider
   - Cupertino Slider Widget।

4. RangeSlider
   - Numeric range নির্বাচন করার Widget।

5. StatefulWidget
   - Stateful Widget-এর base class।

6. State<T>
   - Mutable state ধারণ করে।

7. ValueChanged<double>
   - Double callback type।

8. ThemeData
   - Material Theme configuration।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Slider.adaptive ব্যবহার করে একটি Slider তৈরি করুন।
2. Slider সরালে Text-এর value পরিবর্তন করুন।
3. min 0 এবং max 100 নির্ধারণ করুন।
4. divisions ব্যবহার করে discrete Slider তৈরি করুন।
5. divisions null রেখে continuous Slider তৈরি করুন।
6. activeColor এবং thumbColor পরিবর্তন করুন।
7. onChanged null করে disabled Slider তৈরি করুন।
8. Slider এবং Slider.adaptive-এর পার্থক্য লিখুন।
9. Android এবং iOS-এ Slider-এর appearance পরীক্ষা করুন।

================================================================================
*/
