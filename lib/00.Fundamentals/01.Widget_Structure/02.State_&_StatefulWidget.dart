// Step 1: Import Flutter's UI toolkit
import 'package:flutter/widgets.dart';

// Step 2: The starting gate of Dart
void main() {
  // Step 3: Tell Flutter to start drawing the app on the screen
  runApp(
    //Step 4: Custom named Class is used as the root widget of the application.
    const Counter(),
  );
}

// Step 5: Create a custom named class that extends StatefulWidget to define the structure and behavior of the widget.
class Counter extends StatefulWidget {
  // Step 6: Define a constructor for the Counter class that takes an optional key parameter and passes it to the superclass constructor.
  const Counter({super.key});
  // Step 7: Override the createState method to create an instance of the _CounterState class, which holds the mutable state for the Counter widget.

  @override
  // Step 8: The createState method returns an instance of the _CounterState class, which is responsible for managing the state of the Counter widget.
  State<Counter> createState() => _CounterState();
}

// Step 9: Create a private class _CounterState that extends State<Counter> to define the mutable state for the Counter widget.
class _CounterState extends State<Counter> {
  // Step 10: Define a counter variable to hold the current count value, initialized to 0.
  int counter = 0;
  // Step 11: Override the build method to define the visual layout of the widget.

  @override
  // Step 12: The build method takes a BuildContext parameter and returns a Widget that represents the visual structure of the widget.
  Widget build(BuildContext context) {
    // Step 13: Return a Column widget that arranges its children vertically.
    return Column(
      // Step 14: The children property is a list of widgets that will be displayed in the Column.
      children: [
        // Step 15: Display the current counter value using a Text widget.
        Text('$counter'),
        // Step 16: Use a GestureDetector widget to detect tap gestures and update the counter value when tapped.
        GestureDetector(
          // Step 17: The onTap callback is triggered when the GestureDetector is tapped, calling setState to update the counter value.
          onTap: () => setState(() => counter++),
          // Step 18: Display a Text widget that prompts the user to tap to add to the counter.
          child: const Text('Tap to add'),
        ),
      ],
    );
  }
}

/*
================================================================================
📱 কোডের লাইফসাইকেল ও এক্সিকিউশন ফ্লো ডায়াগ্রাম
code
Text
【 ১ম পর্যায়: প্রাথমিক বুট (Initial Render) 】
void main() ➔ runApp(const Counter())
      │
      ▼
Counter (StatefulWidget তৈরি হলো)
      │
      ▼
createState() ➔ _CounterState অবজেক্ট মেমোরিতে তৈরি হলো
      │
      ▼
int counter = 0 ইনিশিয়ালাইজ হলো
      │
      ▼
build() মেথড চলল ➔ স্ক্রিনে Text('0') ও GestureDetector রেন্ডার হলো


【 ২য় পর্যায়: ইউজার ইন্টারঅ্যাকশন লুপ (On Tap Loop) 】
ইউজার 'Tap to add' এ ক্লিক করল
      │
      ▼
GestureDetector এর onTap ইভেন্ট ফায়ার হলো
      │
      ▼
setState(() => counter++)
  1. counter এর মান ০ থেকে ১ হলো
  2. ফ্লাটার ইঞ্জিনকে সংকেত পাঠাল: "এই উইজেটটি এখন ডার্টি (Dirty), নতুন ফ্রেম আঁকো!"
      │
      ▼
ফ্রেমওয়ার্ক পুনরায় build() মেথডকে রান করল
      │
      ▼
নতুন টেক্সট Text('1') স্ক্রিনে প্রদর্শিত হলো!
🔍 স্টেপ ১ থেকে ১৮: ব্যাকগ্রাউন্ডে কী ঘটছে?
১. কেন দুটি ক্লাস? (Step 5 & Step 9)
ফ্লাটার স্টেটফুল উইজেটকে দুটি আলাদা ক্লাসে ভাগ করে:
Counter extends StatefulWidget (Step 5): এটি একটি অপরিবর্তনশীল (Immutable) উইজেট। এটি শুধু ফ্রেমওয়ার্কের সাথে উইজেটের সংযোগ ঘটায়।
_CounterState extends State<Counter> (Step 9): এটি একটি পরিবর্তনযোগ্য (Mutable) অবজেক্ট। উইজেটটি হাজারবার রি-বিল্ড হলেও মেমোরিতে এই স্টেট অবজেক্টটি অক্ষত থাকে, ফলে counter-এর মান কখনোই হারিয়ে যায় না।
২. createState() কী করে? (Step 7 & 8)
যখন ফ্লাটার উইজেট ট্রিতে Counter-কে যুক্ত করে, তখন সে উইজেটকে বলে: "তোমার ডেটা ম্যানেজ করার জন্য স্টেট দাও।"
তখন createState() মেথড কল হয়ে _CounterState-এর একটি ইনস্ট্যান্স তৈরি করে মেমোরিতে জমা রাখে।
৩. int counter = 0; (Step 10)
এটি আমাদের অ্যাপ্লিকেশনের স্টেট বা ডেটা। অ্যাপ চালু হলে এর মান শূন্য (0) থাকে।
৪. GestureDetector এবং setState() (Step 16 & 17)
এখানেই মূল ম্যাজিক ঘটে:
GestureDetector: টাচস্ক্রিনে আঙুলের ছোঁয়া শনাক্ত করার সেন্সর হিসেবে কাজ করে।
counter++: ভ্যারিয়েবলের মান এক বাড়ায় (
0
→
1
0→1
)।
setState(): ডার্টে আপনি যদি শুধু counter++ লেখেন, ভ্যারিয়েবলের মান পরিবর্তন হবে কিন্তু স্ক্রিনের টেক্সট পরিবর্তন হবে না! setState() ফ্লাটার ইঞ্জিনকে বলে: "স্ক্রিনে দেখানো ডেটা বদলে গেছে, দ্রুত build() ফাংশনটি আবার চালিয়ে নতুন মান দিয়ে স্ক্রিন আপডেট করো!"
৫. আবার build() চলা (Step 11 & 12)
setState() কল হওয়ার পর ফ্রেমওয়ার্ক সেকেন্ডের ৬০ বা ১২০ ভাগের এক ভাগের (60Hz/120Hz VSYNC) মধ্যে build() মেথডটি আবার চালায়।
এবার Text('$counter') রান হয়ে স্ক্রিনে '1' দেখায়।
*/
