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
  bool isChecked = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Checkbox.adaptive')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox.adaptive(
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value ?? false;
                  });
                },
                activeColor: Colors.teal,
                checkColor: Colors.white,
                tristate: false,
              ),
              Text(isChecked ? 'Checked' : 'Unchecked'),
            ],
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

এই উদাহরণে Checkbox.adaptive ব্যবহার করে একটি adaptive Checkbox তৈরি করা হয়েছে।

Checkbox-এ click করলে তার checked ও unchecked state পরিবর্তিত হয়।
Text-এর মাধ্যমে বর্তমান state দেখা যায়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Checkbox-এর পরিবর্তনশীল state পরিচালনা করে।

2. _MyAppState

   - Checkbox-এর state সংরক্ষণ করে।

3. bool isChecked = true;

   - Checkbox-এর প্রাথমিক state true।
   - true হলে checked।
   - false হলে unchecked।

4. Checkbox.adaptive()

   - Platform অনুযায়ী adaptive Checkbox তৈরি করে।

5. value

   - Checkbox-এর বর্তমান selection state নির্ধারণ করে।

6. onChanged

   - Checkbox পরিবর্তিত হলে callback চালু হয়।
   - নতুন Boolean? value প্রদান করে।

7. setState()

   - State পরিবর্তন করে এবং UI rebuild করে।

8. value ?? false

   - value null হলে false ব্যবহার করে।
   - এখানে tristate false হওয়ায় সাধারণত callback-এ null আসবে না।

9. activeColor

   - Selected Checkbox-এর active color নির্ধারণ করে।

10. checkColor

    - Checkbox-এর check mark-এর color নির্ধারণ করে।

11. tristate

    - Checkbox-এ তিনটি state অনুমোদন করবে কি না নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC – CHECKBOX.ADAPTIVE
================================================================================

Checkbox হলো Flutter-এর একটি selection input Widget।

এটি ব্যবহারকারীকে কোনো option select বা deselect করতে দেয়।

সাধারণ ব্যবহার:

- Terms and Conditions গ্রহণ
- Multiple option selection
- Settings enable/disable
- Task completion
- Form selection
- Preference selection

Checkbox-এর State:

1. Checked
   - value: true
   - Checkbox selected থাকে।

2. Unchecked
   - value: false
   - Checkbox selected থাকে না।

3. Indeterminate
   - value: null
   - Checkbox-এর mixed state বোঝায়।

Tristate:

  tristate: false

  - Checkbox-এর দুটি state থাকে।
  - true এবং false।

  tristate: true

  - Checkbox-এর তিনটি state থাকে।
  - true, false এবং null।

Adaptive Checkbox:

Checkbox.adaptive()

- Platform অনুযায়ী adaptive appearance ব্যবহার করে।
- Android ও অন্যান্য platform-এ উপযুক্ত presentation নির্বাচন করে।
- এটি responsive layout তৈরি করার Widget নয়।

Checkbox এবং Checkbox.adaptive:

Checkbox:
  - Material Design Checkbox।
  - Material appearance ব্যবহার করে।

Checkbox.adaptive:
  - Platform-aware Checkbox।
  - Platform অনুযায়ী adaptive appearance ব্যবহার করে।

State Management:

Checkbox নিজে application-এর state সংরক্ষণ করে না।

Parent Widget-এর মাধ্যমে value নিয়ন্ত্রণ করতে হয়।

  value:
    - বর্তমান selection state।

  onChanged:
    - নতুন selection state পাওয়ার callback।

  setState():
    - State পরিবর্তনের পরে UI rebuild করে।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Checkbox.adaptive()

   Constructor:

     Checkbox.adaptive({
       Key? key,
       required bool? value,
       required ValueChanged<bool?>? onChanged,
       Color? activeColor,
       Color? checkColor,
       Color? focusColor,
       Color? hoverColor,
       MaterialStateProperty<Color?>? fillColor,
       MaterialStateProperty<Color?>? overlayColor,
       double? splashRadius,
       MaterialStateProperty<BorderSide?>? side,
       bool tristate = false,
       OutlinedBorder? shape,
       MaterialTapTargetSize? materialTapTargetSize,
       VisualDensity? visualDensity,
       FocusNode? focusNode,
       bool autofocus = false,
       ...
     })

   Important Properties:

   value
     - Checkbox-এর বর্তমান state।
     - true, false অথবা null হতে পারে।

   onChanged
     - State পরিবর্তনের callback।
     - null হলে Checkbox disabled থাকে।

   activeColor
     - Selected Checkbox-এর active color।

   checkColor
     - Check mark-এর color।

   tristate
     - Three-state Checkbox enable করে।

   fillColor
     - Checkbox-এর fill color নির্ধারণ করে।
     - MaterialStateProperty ব্যবহার করে।

   side
     - Checkbox-এর border style নির্ধারণ করে।

   shape
     - Checkbox-এর shape নির্ধারণ করে।

   splashRadius
     - Interaction splash-এর radius নির্ধারণ করে।

   focusNode
     - Keyboard focus পরিচালনা করে।

   autofocus
     - Widget-কে স্বয়ংক্রিয়ভাবে focus দেওয়ার অনুরোধ করে।

   materialTapTargetSize
     - Interaction-এর tap target size নির্ধারণ করে।

   visualDensity
     - Widget-এর visual density নির্ধারণ করে।

2. Checkbox

   - Material Design Checkbox Widget।

3. ValueChanged<bool?>

   - Nullable Boolean গ্রহণকারী callback type।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Checkbox
   - Material Checkbox Widget।

2. Checkbox.adaptive
   - Adaptive Checkbox constructor।

3. CheckboxListTile
   - Checkbox ও ListTile একসঙ্গে ব্যবহার করে।

4. ValueChanged<bool?>
   - Nullable Boolean callback type।

5. MaterialStateProperty
   - Material Widget-এর state অনুযায়ী property নির্ধারণ করে।

6. BorderSide
   - Border-এর color, width ও style নির্ধারণ করে।

7. OutlinedBorder
   - Outline shape নির্ধারণ করে।

8. MaterialTapTargetSize
   - Material interaction target size নির্ধারণ করে।

9. VisualDensity
   - Widget-এর visual density নির্ধারণ করে।

10. StatefulWidget
    - Mutable state ধারণকারী Widget তৈরি করে।

11. State<T>
    - StatefulWidget-এর state সংরক্ষণ করে।

12. setState()
    - State পরিবর্তনের পরে Widget rebuild করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Checkbox

   Checkbox.adaptive(
     value: true,
     onChanged: (value) {},
   )

B. Unchecked Checkbox

   Checkbox.adaptive(
     value: false,
     onChanged: (value) {},
   )

C. Disabled Checkbox

   Checkbox.adaptive(
     value: true,
     onChanged: null,
   )

D. Custom Colors

   Checkbox.adaptive(
     value: true,
     onChanged: (value) {},
     activeColor: Colors.teal,
     checkColor: Colors.white,
   )

E. Tristate Checkbox

   Checkbox.adaptive(
     value: null,
     tristate: true,
     onChanged: (value) {},
   )

F. Custom Shape

   Checkbox.adaptive(
     value: true,
     onChanged: (value) {},
     shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(5),
     ),
   )

G. Important Notes

   - Checkbox-এর value bool? type।
   - tristate false হলে value true বা false হতে পারে।
   - tristate true হলে value null-ও হতে পারে।
   - onChanged null হলে Checkbox disabled থাকে।
   - Checkbox-এর state parent Widget পরিচালনা করে।
   - Checkbox.adaptive platform-aware appearance প্রদান করে।
   - Checkbox.adaptive responsive layout-এর বিকল্প নয়।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Checkbox
2. Checkbox.adaptive
3. CheckboxListTile
4. StatefulWidget
5. State<T>
6. ValueChanged<bool?>
7. MaterialStateProperty
8. BorderSide
9. OutlinedBorder
10. MaterialTapTargetSize
11. VisualDensity

================================================================================
08. PRACTICE TASKS
================================================================================

1. Checkbox.adaptive ব্যবহার করে একটি Checkbox তৈরি করুন।
2. Checked ও unchecked state পরিবর্তন করুন।
3. Text ব্যবহার করে বর্তমান state দেখান।
4. activeColor পরিবর্তন করুন।
5. checkColor পরিবর্তন করুন।
6. onChanged null করে disabled Checkbox তৈরি করুন।
7. tristate true করে indeterminate state পরীক্ষা করুন।
8. Checkbox-এর shape পরিবর্তন করুন।
9. CheckboxListTile ব্যবহার করে একটি selection option তৈরি করুন।
10. Checkbox এবং Checkbox.adaptive-এর পার্থক্য লিখুন।

================================================================================
*/
