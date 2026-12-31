import 'package:material_ui/material_ui.dart';

void main() => runApp(const RadioAdaptiveLessonApp());

class RadioAdaptiveLessonApp extends StatefulWidget {
  const RadioAdaptiveLessonApp({super.key});

  @override
  State<RadioAdaptiveLessonApp> createState() => _RadioAdaptiveLessonAppState();
}

class _RadioAdaptiveLessonAppState extends State<RadioAdaptiveLessonApp> {
  int _selectedValue = 1;

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: Scaffold(
          appBar: AppBar(title: const Text('Radio.adaptive')),
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioGroup<int>(
                  groupValue: _selectedValue,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedValue = value);
                    }
                  },
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<int>.adaptive(value: 1),
                          Text('Option 1'),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<int>.adaptive(value: 2),
                          Text('Option 2'),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<int>.adaptive(value: 3),
                          Text('Option 3'),
                        ],
                      ),
                    ],
                  ),
                ),
                Text('Selected Option: $_selectedValue'),
              ],
            ),
          ),
        ),
      );
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে RadioGroup<int> এর ভিতরে Radio<int>.adaptive ব্যবহার করে তিনটি option তৈরি করা হয়েছে।

একটি option নির্বাচন করলে অন্য option স্বয়ংক্রিয়ভাবে unselected হয়।

নির্বাচিত option-এর value নিচে Text-এর মাধ্যমে দেখানো হয়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Selected option-এর state পরিচালনা করে।

2. _MyAppState

   - Radio group-এর state সংরক্ষণ করে।

3. int selectedValue = 1;

   - বর্তমানে নির্বাচিত option-এর value সংরক্ষণ করে।
   - প্রাথমিকভাবে Option 1 নির্বাচিত থাকে।

4. Radio<int>.adaptive()

   - Platform অনুযায়ী Material/Cupertino radio appearance নির্বাচন করে।
   - RadioGroup ancestor selection state manage করে।

5. Row ও Text

   - Radio option-এর label দেখায়।

6. value

   - নির্দিষ্ট Radio option-এর নিজস্ব value।

7. RadioGroup.groupValue

   - Radio group-এর বর্তমানে নির্বাচিত value।

8. RadioGroup.onChanged

   - Radio option নির্বাচন করলে callback চালু হয়।
   - নতুন value প্রদান করে।

9. setState()

   - নির্বাচিত value পরিবর্তন করে UI rebuild করে।

10. activeColor

    - Selected Radio-এর active color নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC – RADIO.ADAPTIVE
================================================================================

Radio হলো Flutter-এর একটি selection input Widget।

এটি একাধিক option-এর মধ্যে সাধারণত একটি option নির্বাচন করতে ব্যবহৃত হয়।

উদাহরণ:

- Gender selection
- Payment method selection
- Delivery method selection
- Single-choice questions
- Language selection
- Account type selection

Radio Group:

একাধিক Radio একই RadioGroup ancestor-এর অন্তর্ভুক্ত হয়।

প্রতিটি Radio-এর value আলাদা হয়; RadioGroup groupValue ও onChanged manage করে।

উদাহরণ:

  Option 1:
    value: 1
    groupValue: selectedValue

  Option 2:
    value: 2
    groupValue: selectedValue

  Option 3:
    value: 3
    groupValue: selectedValue

যে Radio-এর value এবং groupValue সমান, সেটি selected দেখায়।

Adaptive Radio:

Radio.adaptive()

- Platform অনুযায়ী adaptive appearance নির্বাচন করে।
- এটি Material Radio-এর adaptive constructor।

Radio এবং Radio.adaptive:

Radio:
  - Material Design Radio Widget।

Radio.adaptive:
  - Platform-aware Radio Widget।

Radio এবং Checkbox-এর পার্থক্য:

Radio:
  - একটি group থেকে সাধারণত একটি option নির্বাচন করা হয়।

Checkbox:
  - একাধিক option স্বাধীনভাবে নির্বাচন করা যায়।

State Management:

Radio নিজে application-এর selected value সংরক্ষণ করে না।

এই lesson-এর modern example-এ RadioGroup<T> ancestor selected value ও callback manage করে। Radio/RadioListTile-এর নিজস্ব groupValue/onChanged parameters deprecated; legacy code-এ দেখা যেতে পারে।

  value:
    - প্রতিটি option-এর নিজস্ব value।

  groupValue:
    - বর্তমানে নির্বাচিত value।

  onChanged:
    - নতুন value পাওয়ার callback।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Radio<T>.adaptive()

   Constructor:

     Radio<T>.adaptive({
       Key? key,
       required T value,
       MouseCursor? mouseCursor,
       bool toggleable = false,
       Color? activeColor,
       WidgetStateProperty<Color?>? fillColor,
       WidgetStateProperty<Color?>? overlayColor,
       double? splashRadius,
       MaterialTapTargetSize? materialTapTargetSize,
       VisualDensity? visualDensity,
       FocusNode? focusNode,
       bool autofocus = false,
       ...
     })

   Important Properties:

   value
     - Radio option-এর নিজস্ব value।

   activeColor
     - Selected Radio-এর active color।

   fillColor
     - Radio-এর fill color নির্ধারণ করে।

   toggleable
     - Selected Radio পুনরায় click করে deselect করার সুযোগ দেয়।

   mouseCursor
     - Mouse pointer-এর cursor নির্ধারণ করে।

   splashRadius
     - Interaction splash-এর radius।

   focusNode
     - Keyboard focus পরিচালনা করে।

   autofocus
     - স্বয়ংক্রিয় focus-এর অনুরোধ করে।

2. RadioListTile<T>.adaptive()

   - Radio ও ListTile একসঙ্গে প্রদর্শন করে।
   - title, subtitle এবং secondary ব্যবহার করা যায়।
   - Radio option-এর পুরো tile selection-এর জন্য ব্যবহার করা যায়।

3. RadioGroup<T>

   - Radio group-এর selected value ও change callback manage করে।
   - RadioGroup-এর child Radio controls-এ groupValue/onChanged আলাদা করে দিতে হয় না।
   - RadioGroup.onChanged null হলে group-এর Radio controls disabled থাকে।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Radio<T>
   - Material Radio Widget।

2. Radio<T>.adaptive
   - Adaptive Radio constructor।

3. RadioListTile<T>
   - Radio ও ListTile একত্রে প্রদর্শন করে।

4. RadioGroup<T>
   - Radio group-এর selection পরিচালনা করে।

5. ValueChanged<T?>
   - Nullable value গ্রহণকারী callback type।

6. WidgetStateProperty<T>
   - Widget-এর state অনুযায়ী property নির্ধারণ করে।

7. MouseCursor
   - Mouse pointer-এর cursor নির্ধারণ করে।

8. FocusNode
   - Keyboard focus পরিচালনা করে।

9. StatefulWidget
   - Mutable state ধারণকারী Widget তৈরি করে।

10. State<T>
    - StatefulWidget-এর state সংরক্ষণ করে।

11. setState()
    - State পরিবর্তনের পরে Widget rebuild করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Radio

   RadioGroup<int>(
     groupValue: selectedValue,
     onChanged: (value) => setState(() => selectedValue = value ?? selectedValue),
     child: const Radio<int>.adaptive(value: 1),
   )

B. Custom Active Color

   RadioGroup<int>(
     groupValue: selectedValue,
     onChanged: (value) => setState(() => selectedValue = value ?? selectedValue),
     child: const Radio<int>.adaptive(
       value: 1,
       activeColor: Colors.teal,
     ),
   )

C. Disabled Radio

   RadioGroup<int>(
     groupValue: selectedValue,
     onChanged: null,
     child: const Radio<int>.adaptive(value: 1),
   )

D. Toggleable Radio

   RadioGroup<int>(
     groupValue: selectedValue,
     onChanged: (value) => setState(() => selectedValue = value ?? selectedValue),
     child: const Radio<int>.adaptive(value: 1, toggleable: true),
   )

E. RadioListTile

   RadioGroup<int>(
     groupValue: selectedValue,
     onChanged: (value) => setState(() => selectedValue = value ?? selectedValue),
     child: const RadioListTile<int>.adaptive(
       title: Text('Option 1'),
       value: 1,
     ),
   )

F. Important Notes

   - একই group-এর Radio-গুলোর groupValue একই হতে হবে।
   - প্রতিটি option-এর value আলাদা হওয়া উচিত।
   - value ও groupValue সমান হলে Radio selected হয়।
   - onChanged null হলে Radio disabled থাকে।
   - toggleable true হলে selected Radio পুনরায় click করে deselect করা যায়।
   - Radio.adaptive একটি একক Radio control।
   - RadioListTile.adaptive Radio-এর সঙ্গে title ও অন্যান্য tile content দেয়।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Radio<T>
2. Radio<T>.adaptive
3. RadioListTile<T>
4. RadioGroup<T>
5. Checkbox
6. CheckboxListTile
7. StatefulWidget
8. State<T>
9. ValueChanged<T?>
10. WidgetStateProperty<T>
11. MouseCursor
12. FocusNode

================================================================================
08. PRACTICE TASKS
================================================================================

1. Radio.adaptive ব্যবহার করে একটি Radio তৈরি করুন।
2. তিনটি Radio option তৈরি করুন।
3. value ও groupValue-এর পার্থক্য লিখুন।
4. setState() ব্যবহার করে selected option পরিবর্তন করুন।
5. Selected option Text-এ দেখান।
6. activeColor পরিবর্তন করুন।
7. onChanged null করে disabled Radio তৈরি করুন।
8. toggleable true করে deselection পরীক্ষা করুন।
9. RadioListTile.adaptive ব্যবহার করে একটি option group তৈরি করুন।
10. Radio ও Checkbox-এর পার্থক্য লিখুন।

================================================================================
*/
