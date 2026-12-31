// File: main.dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const RootApp());
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Text Widget Practice")),
        body: Center(
          child: Text(
            // 🏷️ data (Positional Parameter)
            'হ্যালো Flutter! এটি একটি সম্পূর্ণ Text Widget প্রপার্টির বাস্তব উদাহরণ যা প্রতিটি প্যারামিটার প্রদর্শন করে।',

            // 🏷️ style: টেক্সটের মূল ভিজ্যুয়াল ডেকোরেশন
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
              backgroundColor: Color(0x3333B5A4),
              letterSpacing: 1.2,
              wordSpacing: 2.0,
            ),

            // 🏷️ strutStyle: লাইনের সর্বনিম্ন উল্লম্ব উচ্চতা নিশ্চিত করে
            strutStyle: const StrutStyle(
              fontSize: 20,
              height: 1.5,
              leading: 0.5,
              forceStrutHeight: true,
            ),

            // 🏷️ textAlign: অনুভূমিক টেক্সট সারিবদ্ধকরণ
            textAlign: TextAlign.center,

            // 🏷️ textDirection: লেখার প্রবাহের দিক
            textDirection: TextDirection.ltr,

            // 🏷️ locale: রিজিওনাল ফন্ট গ্লিফ সেটিং
            locale: const Locale('bn', 'BD'),

            // 🏷️ softWrap: লাইনের শেষে ভেঙে নিচে নামবে কি না
            softWrap: true,

            // 🏷️ overflow: সীমানা ছাড়ালে কীভাবে হ্যান্ডেল হবে
            overflow: TextOverflow.ellipsis,

            // 🏷️ textScaler: এক্সেসিবিলিটি ফন্ট স্কেলিং
            textScaler: const TextScaler.linear(1.1),

            // 🏷️ maxLines: সর্বোচ্চ প্রদর্শিত লাইনের সীমা
            maxLines: 2,

            // 🏷️ semanticsLabel: স্ক্রিন রিডারের জন্য অডিও বিকল্প
            semanticsLabel: 'হ্যালো ফ্লাটার সম্পূর্ণ ডেমো টেক্সট',

            // 🏷️ textWidthBasis: মোট প্রস্থ হিসাবের ভিত্তি
            textWidthBasis: TextWidthBasis.parent,

            // 🏷️ selectionColor: টেক্সট সিলেক্ট করা হলে তার পেছনের ব্যাকগ্রাউন্ড কালার
            selectionColor: Colors.teal.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
