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
        appBar: AppBar(title: const Text('SwitchListTile.adaptive')),
        body: Center(
          child: SwitchListTile.adaptive(
            value: isEnabled,
            onChanged: (value) {
              setState(() {
                isEnabled = value;
              });
            },
            title: const Text('Adaptive Sync'),
            subtitle: const Text('Enable or disable synchronization'),
            secondary: const Icon(Icons.sync),
            activeThumbColor: Colors.teal,
            selected: isEnabled,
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

এই উদাহরণে SwitchListTile.adaptive ব্যবহার করে একটি adaptive setting তৈরি
করা হয়েছে।

Switch অথবা পুরো ListTile-এ tap করলে setting-এর state পরিবর্তিত হয়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Switch-এর পরিবর্তনশীল state পরিচালনা করে।

2. _MyAppState

   - isEnabled variable-এর মাধ্যমে state সংরক্ষণ করে।

3. bool isEnabled = true;

   - Switch-এর প্রাথমিক state true।
   - অর্থাৎ Switch ON অবস্থায় থাকে।

4. SwitchListTile.adaptive()

   - Switch এবং ListTile একসঙ্গে প্রদর্শন করে।
   - Platform অনুযায়ী adaptive Switch appearance ব্যবহার করে।

5. value

   - Switch-এর বর্তমান state নির্ধারণ করে।

6. onChanged

   - Switch পরিবর্তিত হলে callback চালু হয়।
   - নতুন Boolean value প্রদান করে।

7. setState()

   - State পরিবর্তন করে এবং UI rebuild করে।

8. title

   - ListTile-এর প্রধান Text প্রদর্শন করে।

9. subtitle

   - Title-এর নিচে অতিরিক্ত Text প্রদর্শন করে।

10. secondary

    - Tile-এর শুরুতে একটি Icon বা অন্য Widget প্রদর্শন করে।

11. activeColor

    - Active Switch-এর color নির্ধারণ করে।

12. selected

    - ListTile selected appearance নির্ধারণ করে।
    - এটি Switch-এর ON/OFF state পরিবর্তন করে না।

================================================================================
03. LEARNING TOPIC – SWITCHLISTTILE.ADAPTIVE
================================================================================

SwitchListTile হলো Flutter-এর একটি combined input Widget।

এটি Switch এবং ListTile একত্রে ব্যবহার করে।

সাধারণ ব্যবহার:

- Application settings
- Notification settings
- Auto synchronization
- Dark mode settings
- Privacy settings
- Location services
- Background data settings

Widget Structure:

  SwitchListTile
    ├── secondary
    ├── title
    ├── subtitle
    └── Switch

SwitchListTile.adaptive:

- Platform অনুযায়ী adaptive Switch appearance ব্যবহার করে।
- Title ও subtitle প্রদর্শন করতে পারে।
- Secondary Widget প্রদর্শন করতে পারে।
- পুরো tile tap করে Switch পরিবর্তন করা যায়।

SwitchListTile এবং Switch.adaptive:

Switch.adaptive:
  - শুধু Switch control তৈরি করে।

SwitchListTile.adaptive:
  - Switch-এর সঙ্গে title, subtitle ও secondary Widget যুক্ত করে।

Important Properties:

value:
  - Switch ON/OFF state।

onChanged:
  - State পরিবর্তনের callback।

selected:
  - ListTile-এর selected appearance নির্ধারণ করে।
  - Switch-এর value-এর সঙ্গে স্বয়ংক্রিয়ভাবে সংযুক্ত নয়।

controlAffinity:
  - Tile-এর মধ্যে Switch-এর অবস্থান নির্ধারণ করে।

Accessibility:

SwitchListTile পুরো tile-কে একটি interactive semantic entity হিসেবে
উপস্থাপন করে।

তাই title ও subtitle-এর মধ্যে আলাদা interactive control রাখলে
semantic ও interaction conflict হতে পারে।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. SwitchListTile.adaptive()

   Constructor:

     SwitchListTile.adaptive({
       Key? key,
       required bool value,
       required ValueChanged<bool>? onChanged,
       Color? activeColor,
       Color? activeTrackColor,
       Color? inactiveThumbColor,
       Color? inactiveTrackColor,
       Widget? title,
       Widget? subtitle,
       Widget? secondary,
       bool selected = false,
       ListTileControlAffinity controlAffinity =
           ListTileControlAffinity.platform,
       EdgeInsetsGeometry? contentPadding,
       bool isThreeLine = false,
       bool dense = false,
       bool? autofocus,
       bool? isSemanticButton,
       ...
     })

   Important Properties:

   value
     - Switch-এর বর্তমান Boolean state।

   onChanged
     - State পরিবর্তনের callback।
     - null হলে Switch disabled থাকে।

   title
     - Main title Widget।

   subtitle
     - Additional description Widget।

   secondary
     - Leading বা trailing secondary Widget।

   selected
     - ListTile-এর selected appearance নির্ধারণ করে।

   controlAffinity
     - Switch-এর অবস্থান নির্ধারণ করে।

   activeColor
     - Active Switch-এর thumb color নির্ধারণ করে।

   activeTrackColor
     - Active Switch-এর track color নির্ধারণ করে।

   inactiveThumbColor
     - Inactive Switch-এর thumb color নির্ধারণ করে।

   inactiveTrackColor
     - Inactive Switch-এর track color নির্ধারণ করে।

   contentPadding
     - Tile-এর content-এর চারপাশে padding নির্ধারণ করে।

   isThreeLine
     - Tile-এর তিন লাইনের layout configuration নির্ধারণ করে।

   dense
     - Compact ListTile layout নির্ধারণ করে।

   autofocus
     - Switch-এর জন্য autofocus configuration।

2. SwitchListTile

   - Material SwitchListTile Widget।

3. SwitchListTile.adaptive

   - Adaptive SwitchListTile constructor।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. SwitchListTile
   - Switch ও ListTile একত্রে প্রদর্শন করে।

2. SwitchListTile.adaptive
   - Adaptive SwitchListTile constructor।

3. Switch
   - Material Switch Widget।

4. Switch.adaptive
   - Adaptive Switch constructor।

5. ListTile
   - Standard ListTile Widget।

6. ListTileControlAffinity
   - ListTile-এর control position নির্ধারণ করে।

7. ValueChanged<bool>
   - Boolean value গ্রহণকারী callback type।

8. ListTileTheme
   - ListTile-এর theme configuration।

9. ListTileThemeData
   - ListTile-এর styling configuration।

10. StatefulWidget
    - Mutable state ধারণকারী Widget তৈরি করে।

11. State<T>
    - StatefulWidget-এর state সংরক্ষণ করে।

12. setState()
    - State পরিবর্তনের পরে Widget rebuild করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic SwitchListTile

   SwitchListTile.adaptive(
     value: true,
     onChanged: (value) {},
     title: const Text('Enable Setting'),
   )

B. Title and Subtitle

   SwitchListTile.adaptive(
     value: true,
     onChanged: (value) {},
     title: const Text('Notifications'),
     subtitle: const Text('Receive notifications'),
   )

C. Secondary Icon

   SwitchListTile.adaptive(
     value: true,
     onChanged: (value) {},
     title: const Text('Sync'),
     secondary: const Icon(Icons.sync),
   )

D. Disabled Switch

   SwitchListTile.adaptive(
     value: false,
     onChanged: null,
     title: const Text('Disabled Setting'),
   )

E. Custom Active Color

   SwitchListTile.adaptive(
     value: true,
     onChanged: (value) {},
     activeColor: Colors.teal,
     activeTrackColor: Colors.teal.shade200,
     title: const Text('Custom Switch'),
   )

F. Control Affinity

   SwitchListTile.adaptive(
     value: true,
     onChanged: (value) {},
     title: const Text('Settings'),
     controlAffinity: ListTileControlAffinity.leading,
   )

G. Important Notes

   - SwitchListTile একটি combined Widget।
   - value ও onChanged দিয়ে Switch control পরিচালিত হয়।
   - selected Switch-এর value পরিবর্তন করে না।
   - controlAffinity Switch-এর position নির্ধারণ করে।
   - secondary একটি Widget গ্রহণ করে।
   - onChanged null হলে Switch disabled থাকে।
   - Adaptive constructor platform অনুযায়ী appearance নির্বাচন করে।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. SwitchListTile
2. SwitchListTile.adaptive
3. Switch
4. Switch.adaptive
5. ListTile
6. ListTileControlAffinity
7. ListTileTheme
8. ListTileThemeData
9. ValueChanged<bool>
10. StatefulWidget
11. State<T>

================================================================================
08. PRACTICE TASKS
================================================================================

1. SwitchListTile.adaptive ব্যবহার করে একটি setting তৈরি করুন।
2. Switch ON/OFF করুন।
3. Title ও subtitle পরিবর্তন করুন।
4. Secondary Icon পরিবর্তন করুন।
5. activeColor পরিবর্তন করুন।
6. activeTrackColor পরিবর্তন করুন।
7. selected true ও false করে পরীক্ষা করুন।
8. controlAffinity পরিবর্তন করে Switch-এর position পরীক্ষা করুন।
9. onChanged null করে disabled Switch তৈরি করুন।
10. Switch.adaptive ও SwitchListTile.adaptive-এর পার্থক্য লিখুন।

================================================================================
*/
