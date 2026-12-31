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
  bool isEnabled = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Switch.adaptive')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Switch.adaptive(
                value: isEnabled,
                onChanged: (value) {
                  setState(() {
                    isEnabled = value;
                  });
                },
                activeThumbColor: Colors.teal,
                activeTrackColor: Colors.teal.shade200,
                inactiveThumbColor: Colors.grey,
                inactiveTrackColor: Colors.grey.shade300,
                applyCupertinoTheme: true,
              ),
              Text(isEnabled ? 'Switch is ON' : 'Switch is OFF'),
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

এই উদাহরণে Switch.adaptive ব্যবহার করে একটি platform-adaptive Switch তৈরি
করা হয়েছে।

Switch পরিবর্তন করলে তার state এবং Text update হয়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Switch-এর state পরিবর্তনের জন্য StatefulWidget ব্যবহার করা হয়েছে।

2. _MyAppState

   - Switch-এর state সংরক্ষণ করে।

3. bool isEnabled = true;

   - Switch-এর বর্তমান value সংরক্ষণ করে।
   - true হলে ON।
   - false হলে OFF।

4. Switch.adaptive()

   - Platform অনুযায়ী adaptive Switch তৈরি করে।

5. value

   - Switch-এর বর্তমান state নির্ধারণ করে।
   - এখানে isEnabled ব্যবহার করা হয়েছে।

6. onChanged

   - Switch পরিবর্তন হলে callback চালু হয়।
   - নতুন Boolean value প্রদান করে।

7. setState()

   - State পরিবর্তনের পরে Widget rebuild করে।

8. activeColor

   - Active অবস্থায় Switch thumb-এর color নির্ধারণ করে।

9. activeTrackColor

   - Active অবস্থায় Switch track-এর color নির্ধারণ করে।

10. inactiveThumbColor

    - Inactive অবস্থায় Switch thumb-এর color নির্ধারণ করে।

11. inactiveTrackColor

    - Inactive অবস্থায় Switch track-এর color নির্ধারণ করে।

12. applyCupertinoTheme

    - Cupertino theme-এর Switch styling প্রয়োগ করা হবে কি না নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC – SWITCH.ADAPTIVE
================================================================================

Switch.adaptive হলো Flutter-এর adaptive Switch constructor।

এটি platform অনুযায়ী উপযুক্ত Switch appearance তৈরি করে।

সাধারণত:

  Android:
    - Material-style Switch।

  iOS:
    - Cupertino-style Switch।

Adaptive Widget-এর উদ্দেশ্য:

  - Platform অনুযায়ী পরিচিত UI behavior বজায় রাখা।
  - একই application-এ platform-appropriate appearance প্রদান করা।
  - আলাদা platform-specific Switch implementation লেখার প্রয়োজন কমানো।

Switch এবং Switch.adaptive:

Switch:
  - Material Switch Widget।
  - Material Design appearance ব্যবহার করে।

Switch.adaptive:
  - Platform-aware Switch তৈরি করে।
  - Platform অনুযায়ী Material অথবা Cupertino-style appearance ব্যবহার করে।

State Management:

Switch নিজে application-এর state সংরক্ষণ করে না।

এর state parent Widget দ্বারা নিয়ন্ত্রিত হয়।

দুটি গুরুত্বপূর্ণ property:

  value:
    - বর্তমান state নির্ধারণ করে।

  onChanged:
    - State পরিবর্তনের callback।

onChanged null হলে Switch disabled থাকে।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Switch.adaptive()

   Constructor:

     Switch.adaptive({
       Key? key,
       required bool value,
       required ValueChanged<bool>? onChanged,
       Color? activeColor,
       Color? activeTrackColor,
       Color? inactiveThumbColor,
       Color? inactiveTrackColor,
       bool applyCupertinoTheme = true,
       ...
     })

   Important Properties:

   value
     - Switch-এর বর্তমান Boolean state।

   onChanged
     - Value পরিবর্তনের callback।
     - নতুন Boolean value প্রদান করে।
     - null হলে Switch disabled।

   activeColor
     - Active thumb-এর color।

   activeTrackColor
     - Active track-এর color।

   inactiveThumbColor
     - Inactive thumb-এর color।

   inactiveTrackColor
     - Inactive track-এর color।

   applyCupertinoTheme
     - Cupertino theme-এর styling প্রয়োগ নিয়ন্ত্রণ করে।

2. Switch

   - Material Switch Widget।
   - Material Design appearance ব্যবহার করে।

3. ValueChanged<bool>

   - Boolean value গ্রহণকারী callback type।

   Example:

     onChanged: (value) {
       print(value);
     }

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Switch

   - Material Switch Widget।

2. Switch.adaptive

   - Platform-adaptive Switch constructor।

3. CupertinoSwitch

   - Cupertino-style Switch Widget।

4. ValueChanged<bool>

   - Boolean value পরিবর্তনের callback type।

5. setState()

   - StatefulWidget-এর State পরিবর্তনের পরে rebuild করে।

6. StatefulWidget

   - পরিবর্তনশীল state ধারণকারী Widget তৈরি করতে ব্যবহৃত হয়।

7. State<T>

   - StatefulWidget-এর mutable state সংরক্ষণ করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Switch

   Switch.adaptive(
     value: true,
     onChanged: (value) {
       print(value);
     },
   )

B. Disabled Switch

   Switch.adaptive(
     value: true,
     onChanged: null,
   )

C. Active Color

   Switch.adaptive(
     value: true,
     onChanged: (value) {},
     activeColor: Colors.teal,
   )

D. Platform-specific Appearance

   - Android-এ adaptive Switch-এর Material appearance পরীক্ষা করুন।
   - iOS-এ adaptive Switch-এর Cupertino appearance পরীক্ষা করুন।

E. Theme Configuration

   - applyCupertinoTheme true এবং false করে পরীক্ষা করুন।
   - Cupertino theme থাকলে Switch-এর appearance পর্যবেক্ষণ করুন।

F. Important Notes

   - Switch.adaptive একটি Widget constructor।
   - Switch-এর state Boolean।
   - value এবং onChanged একসঙ্গে কাজ করে।
   - onChanged null হলে Switch disabled হয়।
   - setState() দিয়ে state পরিবর্তন করলে UI rebuild হয়।
   - Adaptive appearance এবং Responsive layout আলাদা বিষয়।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Switch
   - Material Switch Widget।

2. CupertinoSwitch
   - Cupertino Switch Widget।

3. Switch.adaptive
   - Adaptive Switch constructor।

4. StatefulWidget
   - Stateful Widget-এর base class।

5. State<T>
   - Widget-এর mutable state ধারণ করে।

6. ValueChanged<bool>
   - Boolean callback type।

7. ThemeData
   - Material Theme configuration।

8. CupertinoThemeData
   - Cupertino Theme configuration।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Switch.adaptive ব্যবহার করে একটি ON/OFF Switch তৈরি করুন।
2. Switch পরিবর্তন হলে Text update করুন।
3. activeColor পরিবর্তন করুন।
4. activeTrackColor পরিবর্তন করুন।
5. inactiveThumbColor এবং inactiveTrackColor পরিবর্তন করুন।
6. onChanged null করে disabled Switch তৈরি করুন।
7. applyCupertinoTheme true এবং false করে পরীক্ষা করুন।
8. Android এবং iOS-এ Switch-এর appearance তুলনা করুন।
9. Switch এবং Switch.adaptive-এর পার্থক্য লিখুন।

================================================================================
*/
