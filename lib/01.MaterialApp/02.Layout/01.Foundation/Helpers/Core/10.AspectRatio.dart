import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AspectRatioPracticeApp());

class AspectRatioPracticeApp extends StatelessWidget {
  const AspectRatioPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('AspectRatio Practice')),
        body: Center(
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: ColoredBox(color: Colors.teal),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center AspectRatio-কে available body space-এর মধ্যে রাখে।
4. aspectRatio: 16 / 9 width-to-height ratio নির্ধারণ করে।
5. AspectRatio parent constraints-এর মধ্যে ratio বজায় রেখে উপযুক্ত size খুঁজে নেয়।
6. ColoredBox সেই calculated size-এ background color আঁকে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ASPECTRATIO
================================================================================

📌 AspectRatio-এর কাজ:
   - Child-এর layout area-তে নির্দিষ্ট width-to-height ratio বজায় রাখে।
   - Video, image preview, card এবং responsive media surface-এ ব্যবহার হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. AspectRatio একটি SingleChildRenderObjectWidget।
   2. aspectRatio ও child দুটিই required।
   3. aspectRatio হলো width / height।
   4. aspectRatio অবশ্যই positive এবং finite double হতে হবে।
   5. Parent constraints-এর মধ্যে ratio বজায় রাখার মতো size খোঁজে।
   6. Parent constraints ratio-এর সঙ্গে conflict করলে parent constraints অগ্রাধিকার
      পেতে পারে; সব পরিস্থিতিতে exact ratio পাওয়া নিশ্চিত নয়।
   7. AspectRatio নিজে child-কে crop বা scale করে না; এটি layout size নির্ধারণ করে।

📌 Ratio calculation:
   - Width = 320 এবং height = 180 হলে ratio = 320 / 180 = 16 / 9।
   - Ratio 1.0 হলে width ও height সমান।
   - Ratio 4 / 3 হলে width, height-এর তুলনায় 4:3 অনুপাতে হয়।

📌 শেখার লক্ষ্য:
   - Width-to-height ratio বোঝা।
   - AspectRatio দিয়ে responsive media surface তৈরি করা।
   - Parent constraints-এর প্রভাব বোঝা।
   - AspectRatio ও FittedBox-এর কাজ আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ASPECTRATIO
================================================================================

AspectRatio({
  Key? key,
  required double aspectRatio,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. aspectRatio
   - Type: double
   - Required: Yes
   - Width / height ratio নির্ধারণ করে।
   - Value positive এবং finite হতে হবে।

3. child
   - Type: Widget
   - Required: Yes
   - যে widget-কে নির্দিষ্ট aspect ratio-এর layout area দেওয়া হবে।

================================================================================
🇧🇩 4.1 COMMON ASPECT RATIOS
================================================================================

// Widescreen video
16 / 9

// Traditional video
4 / 3

// Square
1 / 1

// Portrait
3 / 4

// Landscape photo
3 / 2

// Ultrawide
21 / 9

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FittedBox
   - Child-কে available bounds-এর মধ্যে scale ও fit করে; AspectRatio-এর মতো
     শুধু layout ratio নির্ধারণ করে না।

2. SizedBox
   - নির্দিষ্ট width ও height constraints তৈরি করে।

3. FractionallySizedBox
   - Parent size-এর fraction অনুযায়ী child size নির্ধারণ করে।

4. LayoutBuilder
   - Parent constraints অনুযায়ী aspect ratio বা layout নির্বাচন করতে সাহায্য করে।

5. VideoPlayer
   - Video render করে; controller.value.aspectRatio ব্যবহার করে natural ratio
     বজায় রাখা যায়।

6. BoxConstraints
   - AspectRatio-এর size calculation-এর জন্য parent constraints সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. 16:9 video area

AspectRatio(
  aspectRatio: 16 / 9,
  child: const ColoredBox(color: Colors.black),
);

📌 B. Square box

AspectRatio(
  aspectRatio: 1,
  child: const ColoredBox(color: Colors.teal),
);

📌 C. 4:3 area

AspectRatio(
  aspectRatio: 4 / 3,
  child: const ColoredBox(color: Colors.teal),
);

📌 D. Use actual video ratio

AspectRatio(
  aspectRatio: controller.value.aspectRatio,
  child: VideoPlayer(controller),
);

📌 E. AspectRatio inside a fixed width

SizedBox(
  width: 320,
  child: AspectRatio(
    aspectRatio: 16 / 9,
    child: const ColoredBox(color: Colors.teal),
  ),
);

📌 F. AspectRatio inside a responsive width

LayoutBuilder(
  builder: (context, constraints) {
    return SizedBox(
      width: constraints.maxWidth,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: const ColoredBox(color: Colors.teal),
      ),
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AspectRatio
- BoxConstraints
- SizedBox
- FittedBox
- FractionallySizedBox
- LayoutBuilder
- VideoPlayer
- VideoPlayerController
- VideoPlayerValue
- ColoredBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a 16:9 AspectRatio area.
2. Create 4:3, 1:1 and 3:4 layouts.
3. Place AspectRatio inside a fixed-width SizedBox.
4. Use AspectRatio with VideoPlayerController.value.aspectRatio.
5. Compare AspectRatio with FittedBox.
6. Compare AspectRatio with FractionallySizedBox.
7. Test different parent constraints and observe the final dimensions.
8. Use LayoutBuilder to make an aspect-ratio layout responsive.

================================================================================
*/
