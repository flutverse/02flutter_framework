import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    State এবং StatefulWidget

*/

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
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Counter: $counter'),
          GestureDetector(
            onTap: () {
              setState(() {
                counter++;
              });
            },
            child: const Text('Tap to add'),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

📌 A. main() Function

void main() {
  runApp(const MyApp());
}

    - main() হলো Dart application-এর entry point।
    - runApp() Flutter Widget Tree চালু করে।
    - MyApp হলো Root Widget।

📌 B. StatefulWidget Class

class MyApp extends StatefulWidget {
  const MyApp({super.key});

    - MyApp একটি StatefulWidget।
    - এটি Widget-এর immutable configuration ধারণ করে।
    - StatefulWidget নিজে mutable State সংরক্ষণ করে না।

📌 C. createState() Method

@override
State<MyApp> createState() {
  return _MyAppState();
}

    - createState() একটি State object তৈরি করে।
    - এটি MyApp-এর সঙ্গে সম্পর্কিত _MyAppState return করে।

📌 D. State Class

class _MyAppState extends State<MyApp> {

    - _MyAppState হলো MyApp-এর State class।
    - এখানে পরিবর্তনশীল data রাখা হয়।
    - State পরিবর্তন হলে UI rebuild করা যায়।

📌 E. State Variable

int counter = 0;

    - counter একটি integer variable।
    - এর প্রাথমিক মান 0।
    - এটি State class-এর মধ্যে রাখা হয়েছে।

📌 F. build() Method

Widget build(BuildContext context) {

    - build() Widget Tree তৈরি করে।
    - State অনুযায়ী UI return করে।
    - State পরিবর্তনের পর প্রয়োজন হলে আবার call হয়।

📌 G. setState()

setState(() {
  counter++;
});

    - setState() State পরিবর্তনের জন্য ব্যবহৃত হয়।
    - callback-এর মধ্যে counter-এর মান বাড়ানো হয়েছে।
    - Flutter-কে UI rebuild করার জন্য জানানো হয়।

📌 H. GestureDetector

GestureDetector(
  onTap: () {
    setState(() {
      counter++;
    });
  },
  child: const Text('Tap to add'),
);

    - GestureDetector user gesture শনাক্ত করে।
    - onTap() tap event গ্রহণ করে।
    - Tap করলে setState() call হয়।

📌 I. Widget Hierarchy

    runApp()
       |
       └── MyApp
             |
             └── _MyAppState
                   |
                   └── Directionality
                         |
                         └── Column
                               |
                               ├── Text
                               |
                               └── GestureDetector
                                     |
                                     └── Text

================================================================================
🇧🇩 03. LEARNING TOPIC: STATE & STATEFULWIDGET
================================================================================

📌 A. State কী?

    - State হলো Widget-এর পরিবর্তনশীল অবস্থা বা data।
    - State পরিবর্তিত হলে UI-তে সেই পরিবর্তন দেখানো যায়।
    - StatefulWidget-এর State class-এ mutable data রাখা হয়।

উদাহরণ:

int counter = 0;

📌 B. StatefulWidget কী?

    - StatefulWidget হলো Flutter-এর একটি abstract class।
    - পরিবর্তনশীল State প্রয়োজন এমন Widget তৈরি করতে ব্যবহৃত হয়।
    - এটি নিজে State সংরক্ষণ করে না।
    - State সংরক্ষণ ও পরিচালনার জন্য আলাদা State class থাকে।

📌 C. StatefulWidget-এর দুইটি Class

    1. StatefulWidget
       - Widget configuration ধারণ করে।
       - createState() method দিয়ে State তৈরি করে।

    2. State<T>
       - Mutable data সংরক্ষণ করে।
       - build() method দিয়ে UI তৈরি করে।
       - setState() দিয়ে UI rebuild করার অনুরোধ করে।

📌 D. StatefulWidget-এর Structure

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() {
    return _MyWidgetState();
  }
}

class _MyWidgetState extends State<MyWidget> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Text('$counter');
  }
}

📌 E. State Lifecycle

    createState()
        |
        v
    State Object Created
        |
        v
    initState()
        |
        v
    didChangeDependencies()
        |
        v
    build()
        |
        v
    State Update / Rebuild
        |
        v
    deactivate()
        |
        v
    dispose()

    Note:
        - এটি একটি simplified lifecycle।
        - deactivate() হওয়ার পর Widget আবার tree-তে যুক্ত হতে পারে।
        - dispose() হলে State permanently remove হয়।

📌 F. setState() কী?

    - setState() State পরিবর্তনের পর Flutter-কে rebuild করার জন্য জানায়।
    - এটি callback গ্রহণ করে।
    - callback-এর মধ্যে State পরিবর্তন করতে হয়।
    - callback synchronous হতে হয়।

উদাহরণ:

setState(() {
  counter++;
});

📌 G. StatefulWidget-এর বৈশিষ্ট্য

    1. Mutable State:
       - State class-এ পরিবর্তনশীল data রাখা যায়।

    2. Separate State Class:
       - StatefulWidget এবং State আলাদা class।

    3. createState():
       - State object তৈরি করে।

    4. setState():
       - State পরিবর্তনের পর rebuild schedule করে।

    5. Lifecycle:
       - initState(), build(), dispose() সহ বিভিন্ন lifecycle method রয়েছে।

    6. Rebuild:
       - State পরিবর্তন হলে প্রয়োজন অনুযায়ী UI rebuild হয়।

📌 H. StatefulWidget কখন ব্যবহার করবেন?

    - Counter তৈরি করতে।
    - Button click-এর পর UI পরিবর্তন করতে।
    - Toggle বা Switch পরিচালনা করতে।
    - Form input-এর State পরিচালনা করতে।
    - User interaction অনুযায়ী UI পরিবর্তন করতে।
    - Loading বা selection State পরিচালনা করতে।

📌 I. StatelessWidget বনাম StatefulWidget

    StatelessWidget:
        - নিজস্ব mutable State নেই।
        - Configuration-এর ভিত্তিতে UI তৈরি করে।
        - নিজস্ব State পরিবর্তনের setState() নেই।

    StatefulWidget:
        - আলাদা State class থাকে।
        - Mutable data State class-এ রাখা হয়।
        - setState() দিয়ে UI rebuild করা যায়।

📌 J. গুরুত্বপূর্ণ বিষয়

    - StatefulWidget নিজে mutable নয়।
    - State<T> mutable data সংরক্ষণ করে।
    - createState() State object তৈরি করে।
    - setState() ছাড়া সাধারণ variable পরিবর্তন করলে UI নিজে থেকে rebuild হয় না।
    - setState() callback-এর মধ্যে asynchronous কাজ করা উচিত নয়।
    - dispose() method-এ প্রয়োজনীয় resource cleanup করতে হয়।

📌 K. Learning Objectives

    - StatefulWidget-এর structure বোঝা।
    - State class-এর কাজ শেখা।
    - createState() ব্যবহার শেখা।
    - setState() ব্যবহার শেখা।
    - State lifecycle সম্পর্কে ধারণা পাওয়া।
    - StatelessWidget ও StatefulWidget-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. StatefulWidget

Class:
    abstract class StatefulWidget extends Widget

Constructor:

const StatefulWidget({
  Key? key,
});

Parameters:

1. key
   Type: Key?
   Default: null
   কাজ:
       Widget-এর identity নির্ধারণে সাহায্য করে।

Important Methods:

1. createState()
   Return: State<StatefulWidget>
   কাজ:
       সংশ্লিষ্ট State object তৈরি করে।

2. createElement()
   Return: StatefulElement
   কাজ:
       StatefulWidget-এর Element তৈরি করে।

📌 B. State<T>

Class:
    abstract class State<T extends StatefulWidget>

কাজ:
    - StatefulWidget-এর mutable State সংরক্ষণ করে।
    - Widget-এর lifecycle পরিচালনায় অংশ নেয়।
    - build() method দিয়ে UI তৈরি করে।

Important Properties:

1. widget
   Type: T
   কাজ:
       এই State-এর সঙ্গে যুক্ত StatefulWidget instance পাওয়া যায়।

2. context
   Type: BuildContext
   কাজ:
       State-এর বর্তমান BuildContext পাওয়া যায়।

3. mounted
   Type: bool
   কাজ:
       State বর্তমানে Widget Tree-তে যুক্ত আছে কি না জানা যায়।

Important Methods:

1. initState()
   কাজ:
       State-এর initial setup করে।

2. build(BuildContext context)
   Return: Widget
   কাজ:
       UI তৈরি করে।

3. setState(VoidCallback fn)
   Return: void
   কাজ:
       State পরিবর্তনের পর rebuild schedule করে।

4. didUpdateWidget(covariant T oldWidget)
   কাজ:
       একই State-এর সঙ্গে নতুন Widget configuration যুক্ত হলে call হয়।

5. didChangeDependencies()
   কাজ:
       InheritedWidget dependency পরিবর্তিত হলে call হয়।

6. deactivate()
   কাজ:
       State Widget Tree থেকে সাময়িকভাবে সরানো হলে call হয়।

7. dispose()
   কাজ:
       State permanently remove হওয়ার আগে resource cleanup করে।

8. reassemble()
   কাজ:
       Development-এর সময় Hot Reload হলে call হয়।

📌 C. setState()

Syntax:

setState(() {
  // Change State
});

Parameter:

fn
   Type: VoidCallback
   কাজ:
       State পরিবর্তনের synchronous callback।

Return:
   void

গুরুত্বপূর্ণ:
    - setState() callback-এর মধ্যে State পরিবর্তন করুন।
    - callback async করবেন না।
    - অপ্রয়োজনে setState() call করবেন না।

================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. StatefulElement

Class:
    class StatefulElement extends ComponentElement

কাজ:
    - StatefulWidget-এর Element হিসেবে কাজ করে।
    - Widget এবং State-এর মধ্যে framework connection তৈরি করে।
    - State lifecycle পরিচালনায় অংশ নেয়।

📌 B. State Lifecycle Methods

1. initState()
   কাজ:
       Initial setup করার জন্য ব্যবহৃত হয়।
   Note:
       প্রথমে super.initState() call করতে হয়।

2. didChangeDependencies()
   কাজ:
       InheritedWidget dependency পরিবর্তিত হলে call হয়।

3. didUpdateWidget()
   কাজ:
       একই State-এর সঙ্গে নতুন Widget configuration যুক্ত হলে call হয়।

4. build()
   কাজ:
       Widget Tree তৈরি করে।

5. deactivate()
   কাজ:
       Widget Tree থেকে সাময়িকভাবে সরানো হলে call হয়।

6. dispose()
   কাজ:
       Controller, listener এবং অন্যান্য resource release করে।
   Note:
       শেষে super.dispose() call করতে হয়।

📌 C. VoidCallback

Type:
    typedef VoidCallback = void Function();

কাজ:
    - কোনো parameter গ্রহণ করে না।
    - কোনো value return করে না।
    - setState() callback হিসেবে ব্যবহৃত হয়।

📌 D. BuildContext

Class:
    abstract class BuildContext

কাজ:
    - Widget Tree-তে বর্তমান Widget-এর অবস্থান-সম্পর্কিত তথ্য দেয়।
    - Ancestor Widget ও InheritedWidget access করতে সাহায্য করে।

Common API:

1. mounted
   Type: bool
   কাজ:
       Context এখনও mounted কি না জানা যায়।

2. findAncestorWidgetOfExactType<T>()
   কাজ:
       Ancestor Widget খুঁজে পাওয়া।

3. dependOnInheritedWidgetOfExactType<T>()
   কাজ:
       InheritedWidget-এর উপর dependency তৈরি করা।

📌 E. Widget

Class:
    abstract class Widget

কাজ:
    - Flutter UI-এর মূল building block।
    - StatelessWidget ও StatefulWidget উভয়ই Widget-এর subclass।

📌 F. Key

Class:
    abstract class Key

Common Types:

1. ValueKey
2. ObjectKey
3. UniqueKey
4. GlobalKey

কাজ:
    Widget Tree-তে Widget identity নির্ধারণে সাহায্য করে।

================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Simple Counter

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() {
    return _CounterState();
  }
}

class _CounterState extends State<Counter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Text('$counter');
  }
}

📌 B. Increment Counter

setState(() {
  counter++;
});

📌 C. Decrement Counter

setState(() {
  counter--;
});

📌 D. Reset Counter

setState(() {
  counter = 0;
});

📌 E. Toggle Boolean State

bool isOn = false;

setState(() {
  isOn = !isOn;
});

📌 F. StatefulWidget with Switch

class MySwitch extends StatefulWidget {
  const MySwitch({super.key});

  @override
  State<MySwitch> createState() {
    return _MySwitchState();
  }
}

class _MySwitchState extends State<MySwitch> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isOn,
      onChanged: (value) {
        setState(() {
          isOn = value;
        });
      },
    );
  }
}

📌 G. initState()

@override
void initState() {
  super.initState();

  // Initial setup
}

    - State প্রথমবার তৈরি হলে call হয়।
    - Controller বা listener setup করার জন্য ব্যবহার করা যায়।

📌 H. dispose()

@override
void dispose() {
  // Resource cleanup

  super.dispose();
}

    - State permanently remove হওয়ার আগে call হয়।
    - Controller এবং listener cleanup করার জন্য ব্যবহার করা হয়।

📌 I. didUpdateWidget()

@override
void didUpdateWidget(covariant MyWidget oldWidget) {
  super.didUpdateWidget(oldWidget);

  // Widget configuration update handling
}

    - Parent থেকে নতুন Widget configuration এলে call হয়।
    - পুরোনো ও নতুন configuration তুলনা করা যায়।

================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Widget
   - Flutter UI-এর মূল building block।

2. StatelessWidget
   - Immutable configuration-ভিত্তিক Widget তৈরি করে।

3. StatefulWidget
   - Mutable State প্রয়োজন এমন Widget তৈরি করে।

4. State<T>
   - StatefulWidget-এর mutable State সংরক্ষণ করে।

5. StatefulElement
   - StatefulWidget-এর Element পরিচালনা করে।

6. StatelessElement
   - StatelessWidget-এর Element পরিচালনা করে।

7. BuildContext
   - Widget Tree-এর অবস্থান-সম্পর্কিত তথ্য দেয়।

8. BuildOwner
   - Widget build process পরিচালনায় অংশ নেয়।

9. VoidCallback
   - Parameter ছাড়া void callback type।

10. Key
    - Widget identity নির্ধারণে সাহায্য করে।

11. GestureDetector
    - User gesture শনাক্ত করে।

12. InkWell
    - Material touch interaction প্রদান করে।

13. Switch
    - Boolean State পরিবর্তনের UI প্রদান করে।

14. TextEditingController
    - TextField-এর text পরিচালনা করে।

15. AnimationController
    - Animation পরিচালনা করে।

================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

📌 Basic Practice

1. MyApp নামে একটি StatefulWidget তৈরি করুন।

2. createState() ব্যবহার করে State class তৈরি করুন।

3. State class-এ একটি int variable রাখুন।

4. build() method থেকে counter value দেখান।

5. setState() দিয়ে counter increment করুন।

📌 Intermediate Practice

6. Increment এবং Decrement button তৈরি করুন।

7. Reset button তৈরি করুন।

8. Boolean variable ব্যবহার করে Text পরিবর্তন করুন।

9. Switch ব্যবহার করে Boolean State পরিবর্তন করুন।

10. GestureDetector ব্যবহার করে tap interaction তৈরি করুন।

📌 Advanced Practice

11. initState() ব্যবহার করে initial setup করুন।

12. dispose() ব্যবহার করে Controller cleanup করুন।

13. didUpdateWidget() ব্যবহার করে Widget configuration update পরিচালনা করুন।

14. TextEditingController ব্যবহার করে Text input পরিচালনা করুন।

15. StatefulWidget দিয়ে একটি Simple Form তৈরি করুন।

📌 Understanding Practice

16. StatefulWidget এবং State-এর পার্থক্য ব্যাখ্যা করুন।

17. createState() কেন প্রয়োজন ব্যাখ্যা করুন।

18. setState() কীভাবে UI update করে ব্যাখ্যা করুন।

19. initState() এবং dispose()-এর কাজ লিখুন।

20. StatelessWidget এবং StatefulWidget-এর পার্থক্য লিখুন।

================================================================================
*/
