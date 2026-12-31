import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const CircleAvatarPracticeApp());
}

class CircleAvatarPracticeApp extends StatelessWidget {
  const CircleAvatarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CircleAvatar Practice')),
        body: const Center(
          child: CircleAvatar(
            radius: 56,
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            child: Text(
              'F',
              style: TextStyle(fontSize: 36),
            ),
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

1. MaterialApp অ্যাপের root widget হিসেবে কাজ করছে।
2. Scaffold একটি Material page structure তৈরি করছে।
3. Center CircleAvatar-কে page-এর কেন্দ্রে রাখছে।
4. radius: 56 avatar-এর radius নির্ধারণ করে; diameter হবে 112 logical pixels।
5. backgroundColor avatar-এর বৃত্তাকার background নির্ধারণ করে।
6. foregroundColor child-এর text/icon-এর default foreground color নির্ধারণ করে।
7. child-এর Text widget avatar-এর মাঝখানে initial 'F' প্রদর্শন করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ CircleAvatar ➔ Text

📌 CircleAvatar-এর উদ্দেশ্য:
   - User বা entity-এর circular avatar দেখানো।
   - Profile image না থাকলে initials বা icon দেখানো।
   - Background image, foreground image এবং fallback color সমর্থন করা।

📌 প্রধান বৈশিষ্ট্য:
   1. CircleAvatar একটি StatelessWidget।
   2. এটি একটি optional child গ্রহণ করে।
   3. child সাধারণত Text বা Icon; child circle-এর কেন্দ্রে রাখা হয়।
   4. backgroundImage circle-এর background image হিসেবে ব্যবহৃত হয়।
   5. foregroundImage background-এর উপর আঁকা হয়।
   6. foregroundImage load ব্যর্থ হলে backgroundImage fallback হিসেবে ব্যবহৃত হয়।
   7. backgroundImage-ও ব্যর্থ হলে backgroundColor দেখা যায়।
   8. radius, minRadius এবং maxRadius দিয়ে avatar-এর size নিয়ন্ত্রণ করা হয়।
   9. CircleAvatar-এর size বা color পরিবর্তনে internal AnimatedContainer-এর
      মাধ্যমে transition দেখা যায়।

📌 Radius-এর নিয়ম:
   - radius নির্দিষ্ট করলে minRadius এবং maxRadius একসঙ্গে দেওয়া যাবে না।
   - minRadius ও maxRadius দিয়ে size range নির্ধারণ করা যায়।
   - radius, minRadius ও maxRadius null হলে default radius 20 logical pixels।

📌 Accessibility:
   - Profile image-এর অর্থপূর্ণ label প্রয়োজন হলে child-এর উপযুক্ত Semantics
     ব্যবহার করো।
   - Initials প্রদর্শনের ক্ষেত্রে screen reader-এ নাম বা পরিচয় বোধগম্য রাখো।

📌 শেখার লক্ষ্য:
   - Initial-based avatar তৈরি করা।
   - Asset বা network profile image দেখানো।
   - Image fallback এবং error callback ব্যবহার করা।
   - Radius ও min/max radius-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CIRCLEAVATAR
================================================================================

CircleAvatar({
  Key? key,
  Widget? child,
  Color? backgroundColor,
  ImageProvider<Object>? backgroundImage,
  ImageProvider<Object>? foregroundImage,
  ImageErrorListener? onBackgroundImageError,
  ImageErrorListener? onForegroundImageError,
  Color? foregroundColor,
  double? radius,
  double? minRadius,
  double? maxRadius,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. child
   - Type: Widget?
   - Default: null
   - Avatar-এর কেন্দ্রস্থলে content দেখায়; সাধারণত Text বা Icon।

3. backgroundColor
   - Type: Color?
   - Default: null; effective color ThemeData এবং Material version থেকে আসে।
   - Avatar-এর circular background fill color।

4. backgroundImage
   - Type: ImageProvider<Object>?
   - Default: null
   - Avatar-এর background image; foregroundImage না থাকলে এটি দৃশ্যমান হয়।

5. foregroundImage
   - Type: ImageProvider<Object>?
   - Default: null
   - Background-এর উপরে আঁকা image; এটি load না হলে backgroundImage fallback হয়।

6. onBackgroundImageError
   - Type: ImageErrorListener?
   - Default: null
   - backgroundImage load করতে error হলে callback চালায়।
   - backgroundImage null হলে এই callback-ও null হতে হবে।

7. onForegroundImageError
   - Type: ImageErrorListener?
   - Default: null
   - foregroundImage load করতে error হলে callback চালায়।
   - foregroundImage null হলে এই callback-ও null হতে হবে।

8. foregroundColor
   - Type: Color?
   - Default: null; effective color ThemeData থেকে আসে।
   - child-এর DefaultTextStyle এবং IconTheme-এর foreground color নির্ধারণে
     ব্যবহৃত হয়।

9. radius
   - Type: double?
   - Default: null; effective default radius 20 logical pixels।
   - Avatar-এর radius নির্ধারণ করে।
   - radius ব্যবহার করলে minRadius ও maxRadius দেওয়া যাবে না।

10. minRadius
    - Type: double?
    - Default: null; effective minimum diameter 0।
    - Avatar-এর minimum radius নির্ধারণ করে।
    - radius-এর সঙ্গে একত্রে ব্যবহার করা যাবে না।

11. maxRadius
    - Type: double?
    - Default: null; effective maximum radius 20 logical pixels।
    - Avatar-এর maximum radius নির্ধারণ করে।
    - radius-এর সঙ্গে একত্রে ব্যবহার করা যাবে না।

================================================================================
🇧🇩 4.1 IMAGEPROVIDER – RELEVANT TYPES
================================================================================

// Asset profile image
const AssetImage('assets/images/profile.png');

// Network profile image
const NetworkImage('https://example.com/profile.png');

// Memory profile image
MemoryImage(imageBytes); // imageBytes হলো Uint8List

📌 ImageProvider হলো image source-এর abstraction।
   CircleAvatar-এর backgroundImage ও foregroundImage-এ ImageProvider দিতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Text
   - Initials বা user name avatar-এর child হিসেবে দেখাতে ব্যবহৃত হয়।

2. Icon
   - Profile image না থাকলে fallback symbol হিসেবে child-এ ব্যবহার করা যায়।

3. ImageProvider
   - backgroundImage এবং foregroundImage-এর source type।

4. DecorationImage
   - BoxDecoration-এর মাধ্যমে circular বা অন্য shape-এর image সাজাতে ব্যবহৃত হয়।
   - CircleAvatar-এর image handling-এর বিকল্প হিসেবে custom decoration-এ কাজে লাগে।

5. ClipOval
   - Arbitrary child বা image-কে oval/circular shape-এ clip করতে পারে।

6. ListTile
   - User row বা list item-এর leading avatar হিসেবে CircleAvatar ব্যবহার করা যায়।

7. Chip
   - Chip-এর avatar slot-এ CircleAvatar ব্যবহার করা যায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Avatar with initials

const CircleAvatar(
  backgroundColor: Colors.teal,
  child: Text('AR'),
);

📌 B. Avatar with a network image

const CircleAvatar(
  radius: 32,
  backgroundImage: NetworkImage('https://example.com/profile.png'),
);

📌 C. Background and foreground image fallback

CircleAvatar(
  backgroundImage: const AssetImage('assets/images/fallback.png'),
  foregroundImage: const NetworkImage('https://example.com/profile.png'),
);

📌 D. Avatar with an icon

const CircleAvatar(
  child: Icon(Icons.person),
);

📌 E. Minimum and maximum radius

const CircleAvatar(
  minRadius: 24,
  maxRadius: 40,
  child: Text('A'),
);

📌 F. Handle image loading errors

CircleAvatar(
  backgroundImage: const NetworkImage('https://example.com/profile.png'),
  onBackgroundImageError: (exception, stackTrace) {
    debugPrint('Avatar image failed: $exception');
  },
);

📌 G. Custom circular image using ClipOval

ClipOval(
  child: Image.network(
    'https://example.com/profile.png',
    width: 80,
    height: 80,
    fit: BoxFit.cover,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CircleAvatar
- ImageProvider
- AssetImage
- NetworkImage
- MemoryImage
- Text
- Icon
- IconTheme
- DefaultTextStyle
- ClipOval
- DecorationImage
- ListTile
- Chip

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a CircleAvatar with one initial and a custom background color.
2. Display two or three initials and adjust the font size.
3. Use an Icon as the avatar child.
4. Display a profile image using NetworkImage.
5. Provide backgroundImage as a fallback for foregroundImage.
6. Test onBackgroundImageError and onForegroundImageError.
7. Compare radius with minRadius and maxRadius.
8. Place CircleAvatar inside a ListTile.
9. Create a circular image using ClipOval and compare it with CircleAvatar.

================================================================================
*/
