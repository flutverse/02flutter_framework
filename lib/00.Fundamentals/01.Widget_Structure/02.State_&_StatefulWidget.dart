import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const StatefulWidgetPracticeApp());
}

class StatefulWidgetPracticeApp extends StatelessWidget {
  const StatefulWidgetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('State & StatefulWidget')),
        body: const Center(
          child: Counter(),
        ),
      ),
    );
  }
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$counter',
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: () => setState(() => counter++),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Tap to add',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: StatefulWidget & State)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 StatefulWidget (Counter) ] ➔ _CounterState ➔ Column

📌 StatefulWidget & State-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - পরিবর্তনশীল (mutable) ডেটা বা স্টেটকে রানটাইমে পরিচালনা করা।
   - ইউজার ইন্টার্যাকশন অনুযায়ী UI আপডেট করা।
   - ক্লিক, গেস্টর, সোয়াইপ প্রভৃতি ইভেন্টে প্রতিবর্তন দেয়া।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - createState(): State<T> তৈরি করে যার data mutable।
   - setState(VoidCallback fn): Mutable ডেটা পরিবর্তনের পর ফ্রেমওয়ার্ককে রি-বিল্ডের সংকেত।
   - build(BuildContext): নতুন UI রিটার্ন করে যখন স্টেট dirty হয়।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - দুই-کلাস প্যাটার্ন: StatefulWidget (immutable) + State<T> (mutable)।
   - createState() নতুন State object তৈরি করে।
   - Widget tree-তে সংশ্লিষ্ট StatefulElement যতক্ষণ mounted থাকে,
     framework সেই State object ব্যবহার করে; unmount হলে dispose() হয়।
   - setState() callback চলাকালীন counter ++ হয় এবং build() আবার কল হয়।

4. Child Relationship:
   - StatefulWidget একটি সিঙ্গেল হোল্ডার নয়; এর State যে build() রিটার্ন করে তাUI হিসেবে কাজ করে।
   - অন্য যেকোনো উইজেটের child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - State<T> নিজে স্টেট রক্ষণাবেক্ষণ করে।
   - প্রাথমিক সেটআপের জন্য initState() কল হয়।
   - dispose() দিয়ে রিসোর্স রিলিজ করতে হয়।
   - setState() কল করা না হলে ভ্যারিয়েবল পরিবর্তন হলেও স্ক্রিন আপডেট হবে না।

6. গুরুত্বপূর্ণ বিষয়:
   - Counter extends StatefulWidget: এটি immutable উইজেট।
   - _CounterState extends State<Counter>: এটি mutable, counter মান এখানে থাকে।
   - createState() State object তৈরি করে। একই mounted State lifecycle চলাকালে
     framework সেটি ধরে রাখে; Widget সরিয়ে ফেলা হলে dispose() call হয়।
   - setState() callback synchronous হতে হবে। callback-এর ভেতরে state পরিবর্তন
     করলে framework সংশ্লিষ্ট State-কে rebuild-এর জন্য চিহ্নিত করে।
   - setState() ছাড়া field পরিবর্তন করলে তা নিজে থেকে UI rebuild করায় না।

📌 শেখার লক্ষ্য (Learning Objectives):
   - StatefulWidget-এর 2-ক্লাস প্যাটার্ন বুঝতে পারা।
   - createState() ও setState()-এর ভূমিকা শিখা।
   - State<T> এর লাইফসাইকেল মেথডগুলির সাথে পরিচিত হওয়া।
   - GestureDetector + setState() গঠন তৈরি করা হয় কাউন্টার আপডেটের জন্য।

================================================================================
🇧🇩 3. STATEFULWIDGET – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

StatefulWidget(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any valid Key (ValueKey, ObjectKey, UniqueKey, etc.)
  key: null,
);


================================================================================
🇧🇩 4. STATE <T> – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

State<T>(
  // 1. mounted
  // Type: bool
  // Default: false (true after initState completes)
  // Values: true, false
  mounted: false,

  // 2. context
  // Type: BuildContext
  // Default: The BuildContext of this State object
  // Values: BuildContext of the widget tree position
  context: null,

  // 3. widget
  // Type: T (the StatefulWidget type)
  // Default: The StatefulWidget instance associated with this State
  // Values: Instance of the StatefulWidget
  widget: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Counter with setState

class Counter extends StatefulWidget {
  const Counter({super.key});
  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Text('$counter');
  }
}

📌 B. Counter with ElevatedButton and onTap Increment

ElevatedButton(
  onPressed: () => setState(() => counter++),
  child: const Text('Tap to add'),
);

📌 C. Toggle Boolean State

class _ToggleState extends State<Toggle> {
  bool isOn = false;
  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isOn,
      onChanged: (v) => setState(() => isOn = v),
    );
  }
}

📌 D. Reset Counter with initState

@override
void initState() {
  super.initState();
  counter = 0;
}

📌 G. Important Related Widgets:
   - StatefulWidget
   - State<T>
   - StatelessWidget
   - setState
   - GestureDetector
   - initState
   - dispose

📌 H. Practice Tasks:
   1. Create a Counter that increments on button tap.
   2. Add a decrement button and a reset button.
   3. Use setState to toggle a bool and change a color.
   4. Initialize a counter value in initState().
   5. Use GestureDetector onTap to update state.
   6. Dispose a TextEditingController in dispose().
   7. Compare StatelessWidget vs StatefulWidget rebuilding behavior.

================================================================================
*/