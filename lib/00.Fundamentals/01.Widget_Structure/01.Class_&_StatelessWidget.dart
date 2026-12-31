import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    Class এবং StatelessWidget

*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('My first named widget');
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
    - const MyApp() Root Widget তৈরি করে।

📌 B. Class Declaration

class MyApp extends StatelessWidget {

    - class হলো Dart-এ নিজের Widget তৈরি করার blueprint।
    - MyApp হলো আমাদের তৈরি করা Widget-এর নাম।
    - extends ব্যবহার করে StatelessWidget থেকে inheritance করা হয়েছে।

📌 C. Constructor

const MyApp({super.key});

    - MyApp-এর const constructor।
    - super.key parent Widget-এর constructor-এ Key পাঠায়।
    - const constructor compile-time constant Widget তৈরি করতে সাহায্য করে।

📌 D. @override

@override

    - Parent class-এর method override করা হয়েছে তা নির্দেশ করে।
    - এখানে StatelessWidget-এর build() method override করা হয়েছে।

📌 E. build() Method

Widget build(BuildContext context) {

    - build() Widget তৈরি করে return করে।
    - BuildContext বর্তমান Widget-এর অবস্থান-সম্পর্কিত তথ্য দেয়।
    - build() method-এর return type হলো Widget।

📌 F. Return Widget

return Text('My first named widget');

    - Text একটি Flutter Widget।
    - এটি screen-এ লেখা প্রদর্শনের জন্য ব্যবহৃত হয়।
    - MyApp-এর build() method Text Widget return করে।

📌 Widget Hierarchy:

    runApp()
       |
       └── MyApp
             |
             └── Text

================================================================================
🇧🇩 03. LEARNING TOPIC: CLASS & STATELESSWIDGET
================================================================================

📌 A. Class কী?

    - Class হলো Object তৈরি করার blueprint।
    - Class-এর মধ্যে properties, constructors এবং methods থাকতে পারে।
    - Flutter-এ নিজের Widget তৈরি করতে class ব্যবহার করা হয়।

উদাহরণ:

class MyWidget {
  final String name;

  MyWidget(this.name);
}

📌 B. Widget কী?

    - Widget হলো Flutter UI-এর building block।
    - Flutter application বিভিন্ন Widget দিয়ে তৈরি হয়।
    - Widget-এর configuration immutable।

📌 C. StatelessWidget কী?

    - StatelessWidget হলো Flutter-এর একটি abstract class।
    - এটি এমন Widget তৈরি করতে ব্যবহৃত হয় যার নিজস্ব mutable State নেই।
    - StatelessWidget-এর subclass তৈরি করতে build() method override করতে হয়।
    - build() method একটি Widget return করে।

📌 D. StatelessWidget-এর বৈশিষ্ট্য

    1. Immutable:
       - Widget-এর configuration পরিবর্তন করা যায় না।
       - সাধারণত constructor-এর মাধ্যমে data গ্রহণ করে final field-এ রাখা হয়।

    2. No Mutable State:
       - StatelessWidget নিজস্ব mutable State সংরক্ষণ করে না।

    3. build() Method:
       - build() method অবশ্যই implement করতে হয়।

    4. Const Constructor:
       - const constructor ব্যবহার করা যায়।
       - একই configuration-এর constant Widget reuse হতে পারে।

    5. Rebuild:
       - Parent Widget rebuild হলে StatelessWidget-ও rebuild হতে পারে।
       - InheritedWidget-এর dependency পরিবর্তন হলেও rebuild হতে পারে।

📌 E. StatelessWidget-এর Structure

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Hello');
  }
}

📌 F. Class এবং Widget-এর সম্পর্ক

    Class
      |
      └── MyWidget
            |
            └── extends StatelessWidget
                  |
                  └── build()
                        |
                        └── Widget

📌 G. StatelessWidget কখন ব্যবহার করবেন?

    - Static information দেখানোর জন্য।
    - Text এবং Icon প্রদর্শনের জন্য।
    - Reusable UI component তৈরি করার জন্য।
    - Parent থেকে পাওয়া data প্রদর্শনের জন্য।
    - নিজস্ব mutable State প্রয়োজন নেই এমন UI তৈরি করার জন্য।

📌 H. StatelessWidget কখন ব্যবহার করবেন না?

    - নিজস্ব পরিবর্তনশীল State প্রয়োজন হলে।
    - Button click-এর পর নিজস্ব UI State পরিবর্তন করতে হলে।
    - Counter-এর value নিজে সংরক্ষণ ও পরিবর্তন করতে হলে।

    এসব ক্ষেত্রে StatefulWidget বা উপযুক্ত State management ব্যবহার করুন।

📌 I. Learning Objectives

    - Dart Class বুঝতে পারা।
    - extends এবং inheritance বুঝতে পারা।
    - StatelessWidget-এর structure শেখা।
    - const constructor ও super.key বোঝা।
    - build() method-এর কাজ শেখা।
    - BuildContext-এর প্রাথমিক ধারণা পাওয়া।

================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. StatelessWidget

Class:
    abstract class StatelessWidget extends Widget

Constructor:

const StatelessWidget({
  Key? key,
});

Parameters:

1. key
   Type: Key?
   Default: null
   কাজ:
       Widget-এর identity নির্ধারণে সাহায্য করে।
       Widget Tree reconciliation-এর সময় framework এটি ব্যবহার করে।

Important Method:

1. createElement()
   Return: StatelessElement
   কাজ:
       StatelessWidget-এর Element তৈরি করে।

2. build(BuildContext context)
   Return: Widget
   কাজ:
       Widget Tree-এর একটি অংশ তৈরি করে।
   Note:
       StatelessWidget-এর subclass-এ এই method override করতে হয়।

📌 B. Widget

Class:
    abstract class Widget

Constructor:

const Widget({
  Key? key,
});

Important Members:

1. key
   Type: Key?
   কাজ:
       Widget-এর identity নির্ধারণ করে।

2. createElement()
   Return: Element
   কাজ:
       Widget-এর Element তৈরি করে।

📌 C. Key

Class:
    abstract class Key

কাজ:
    Widget Tree-তে Widget-এর identity নির্ধারণে সাহায্য করে।

Common Key Types:

1. ValueKey<T>
   - Value-এর ভিত্তিতে Widget identity নির্ধারণ করে।

2. ObjectKey
   - Object-এর identity ব্যবহার করে।

3. UniqueKey
   - প্রতিবার নতুন unique Key তৈরি করে।

4. GlobalKey<T extends State<StatefulWidget>>
   - Widget Tree-এর বিভিন্ন স্থানে Widget বা State access করতে সাহায্য করে।

================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. BuildContext

Class:
    abstract class BuildContext

কাজ:
    - Widget Tree-তে বর্তমান Widget-এর অবস্থান-সম্পর্কিত তথ্য প্রদান করে।
    - Ancestor Widget এবং InheritedWidget access করতে সাহায্য করে।
    - build() method-এর parameter হিসেবে Flutter framework এটি সরবরাহ করে।

Common Properties:

1. widget
   Type: Widget
   কাজ:
       এই context-এর সঙ্গে যুক্ত Widget পাওয়া যায়।

2. mounted
   Type: bool
   কাজ:
       Context এখনও Widget Tree-এর সঙ্গে যুক্ত কি না জানা যায়।

3. owner
   Type: BuildOwner?
   কাজ:
       এই Element-এর BuildOwner পাওয়া যায়।

Common Methods:

1. findRenderObject()
   Return: RenderObject?
   কাজ:
       এই context-এর সঙ্গে যুক্ত RenderObject খুঁজে পাওয়া।

2. dependOnInheritedWidgetOfExactType<T>()
   Return: T?
   কাজ:
       Ancestor InheritedWidget-এর উপর dependency তৈরি করে।

3. getElementForInheritedWidgetOfExactType<T>()
   Return: InheritedElement?
   কাজ:
       Ancestor InheritedWidget-এর Element খুঁজে পাওয়া।

4. findAncestorWidgetOfExactType<T>()
   Return: T?
   কাজ:
       Ancestor Widget খুঁজে পাওয়া।

5. findAncestorStateOfType<T>()
   Return: T?
   কাজ:
       Ancestor State খুঁজে পাওয়া।

6. findRootAncestorStateOfType<T>()
   Return: T?
   কাজ:
       Root-এর কাছাকাছি matching Ancestor State খুঁজে পাওয়া।

7. visitAncestorElements()
   কাজ:
       Ancestor Element-গুলো visit করা।

📌 B. StatelessElement

Class:
    class StatelessElement extends ComponentElement

কাজ:
    - StatelessWidget-এর Element হিসেবে কাজ করে।
    - Widget-এর build process পরিচালনায় অংশ নেয়।
    - Widget Tree-এর Element Tree-এর সঙ্গে সম্পর্ক তৈরি করে।

Important Method:

1. build()
   Return: Widget
   কাজ:
       সংশ্লিষ্ট StatelessWidget-এর build() method call করে।

📌 C. BuildOwner

Class:
    class BuildOwner

কাজ:
    - Widget Tree-এর build process পরিচালনায় সাহায্য করে।
    - Dirty Element এবং build-related কাজ পরিচালনা করে।

Note:
    BuildOwner Flutter framework-এর internal lifecycle-এর অংশ।
    সাধারণ application code-এ সরাসরি ব্যবহার করার প্রয়োজন হয় না।

================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. StatelessWidget with const Constructor

class Greeting extends StatelessWidget {
  const Greeting({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Hello Flutter');
  }
}

📌 B. StatelessWidget Receiving Data

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Text('Hello, $name');
  }
}

ব্যবহার:

const Greeting(name: 'Flutter');

📌 C. StatelessWidget with Multiple Properties

class UserInfo extends StatelessWidget {
  final String name;
  final int age;

  const UserInfo({
    super.key,
    required this.name,
    required this.age,
  });

  @override
  Widget build(BuildContext context) {
    return Text('$name is $age years old');
  }
}

ব্যবহার:

const UserInfo(
  name: 'Rahim',
  age: 25,
);

📌 D. StatelessWidget Returning Column

class MyWidgets extends StatelessWidget {
  const MyWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text('First Widget'),
        Text('Second Widget'),
        Text('Third Widget'),
      ],
    );
  }
}

📌 E. StatelessWidget Inside MaterialApp

MaterialApp(
  home: Scaffold(
    body: MyApp(),
  ),
);

    - StatelessWidget অন্য Widget-এর child হিসেবেও ব্যবহার করা যায়।
    - MaterialApp application-এর Material configuration প্রদান করে।
    - Scaffold একটি page structure তৈরি করে।

📌 F. StatelessWidget with Conditional UI

class StatusWidget extends StatelessWidget {
  final bool isActive;

  const StatusWidget({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      isActive ? 'Active' : 'Inactive',
    );
  }
}

================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Object
   - Dart-এর সব class-এর মূল base class।

2. Widget
   - Flutter UI-এর মূল building block।

3. StatelessWidget
   - Immutable configuration-ভিত্তিক Widget তৈরি করে।

4. StatefulWidget
   - Mutable State প্রয়োজন এমন Widget তৈরি করে।

5. State
   - StatefulWidget-এর mutable State সংরক্ষণ করে।

6. BuildContext
   - Widget Tree-এর অবস্থান-সম্পর্কিত তথ্য দেয়।

7. StatelessElement
   - StatelessWidget-এর Element তৈরি ও পরিচালনা করে।

8. Element
   - Widget Tree এবং Render Tree-এর মধ্যবর্তী framework structure।

9. BuildOwner
   - Widget build process পরিচালনায় অংশ নেয়।

10. Key
    - Widget identity নির্ধারণে সাহায্য করে।

11. ValueKey
    - Value-এর ভিত্তিতে identity নির্ধারণ করে।

12. ObjectKey
    - Object identity ব্যবহার করে।

13. UniqueKey
    - Unique identity তৈরি করে।

14. GlobalKey
    - Widget বা State access করতে সাহায্য করে।

15. MaterialApp
    - Material Design application configuration প্রদান করে।

16. Scaffold
    - Material Design page structure তৈরি করে।

================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

📌 Basic Practice

1. MyWidget নামে একটি StatelessWidget তৈরি করুন।

2. build() method থেকে একটি Text Widget return করুন।

3. Constructor-এ const ব্যবহার করুন।

4. super.key ব্যবহার করুন।

5. Widget-এর নাম পরিবর্তন করে Greeting রাখুন।

📌 Intermediate Practice

6. Constructor দিয়ে একটি String গ্রহণ করুন।

7. String ব্যবহার করে Text Widget-এ নাম দেখান।

8. Constructor দিয়ে একাধিক property গ্রহণ করুন।

9. একটি StatelessWidget থেকে Column return করুন।

10. একটি StatelessWidget-এর মধ্যে অন্য StatelessWidget ব্যবহার করুন।

📌 Advanced Practice

11. একটি UserInfo Widget তৈরি করুন, যেখানে name ও age থাকবে।

12. একটি StatusWidget তৈরি করুন, যেখানে bool value অনুযায়ী Text পরিবর্তন হবে।

13. একটি reusable Profile Widget তৈরি করুন।

14. একটি StatelessWidget MaterialApp-এর home হিসেবে ব্যবহার করুন।

15. একই StatelessWidget একাধিক জায়গায় ব্যবহার করুন।

📌 Understanding Practice

16. Class এবং Widget-এর পার্থক্য ব্যাখ্যা করুন।

17. StatelessWidget এবং StatefulWidget-এর পার্থক্য লিখুন।

18. build() method কেন override করতে হয় ব্যাখ্যা করুন।

19. const constructor-এর কাজ ব্যাখ্যা করুন।

20. BuildContext কী এবং কেন প্রয়োজন তা ব্যাখ্যা করুন।

================================================================================
*/
