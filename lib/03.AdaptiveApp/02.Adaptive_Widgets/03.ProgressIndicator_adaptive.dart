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
  double progressValue = 0.7;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('ProgressIndicator.adaptive')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator.adaptive(
                  value: progressValue,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal),
                ),
                const SizedBox(height: 20),
                Text('Progress: ${(progressValue * 100).toInt()}%'),
                Slider.adaptive(
                  value: progressValue,
                  onChanged: (value) {
                    setState(() {
                      progressValue = value;
                    });
                  },
                ),
              ],
            ),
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

এই উদাহরণে CircularProgressIndicator.adaptive ব্যবহার করে progress
দেখানো হয়েছে।

Slider সরালে progress value পরিবর্তিত হয়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MyApp

   - StatefulWidget থেকে তৈরি।
   - Progress-এর পরিবর্তনশীল value পরিচালনা করে।

2. _MyAppState

   - progressValue সংরক্ষণ করে।
   - UI rebuild পরিচালনা করে।

3. double progressValue = 0.7;

   - প্রাথমিক progress value 0.7।
   - অর্থাৎ 70% progress।

4. CircularProgressIndicator.adaptive

   - Platform অনুযায়ী adaptive circular progress indicator তৈরি করে।

5. value

   - Progress-এর বর্তমান অবস্থান নির্ধারণ করে।
   - 0.0 থেকে 1.0 পর্যন্ত value ব্যবহার করা হয়।

6. backgroundColor

   - Progress indicator-এর background track-এর color।

7. valueColor

   - Progress অংশের color নির্ধারণ করে।
   - এখানে AlwaysStoppedAnimation ব্যবহার করা হয়েছে।

8. Slider.adaptive

   - Progress value পরিবর্তন করার জন্য ব্যবহৃত হয়েছে।

9. setState()

   - নতুন progress value অনুযায়ী UI rebuild করে।

================================================================================
03. LEARNING TOPIC – PROGRESS INDICATOR ADAPTIVE
================================================================================

Progress Indicator হলো Flutter-এর একটি feedback Widget।

কোনো কাজ চলমান আছে অথবা কতটুকু সম্পন্ন হয়েছে তা ব্যবহারকারীকে
জানাতে এটি ব্যবহার করা হয়।

উদাহরণ:

- File download
- File upload
- Data loading
- Form submission
- Network request
- Background processing

Progress Indicator-এর দুটি প্রধান ধরন:

1. CircularProgressIndicator
   - Circular বা বৃত্তাকার progress দেখায়।

2. LinearProgressIndicator
   - Horizontal বা সরলরৈখিক progress দেখায়।

Adaptive Constructor:

CircularProgressIndicator.adaptive()

- Platform অনুযায়ী adaptive appearance নির্বাচন করে।
- Material ও Cupertino platform-এর উপযোগী presentation দেয়।

LinearProgressIndicator

- Material Design-এর linear progress indicator।
- এর adaptive constructor নেই।

Determinate Progress:

  value: 0.7

- Progress-এর পরিমাণ নির্দিষ্ট থাকে।
- এখানে 70% progress দেখানো হয়।
- value অবশ্যই 0.0 থেকে 1.0-এর মধ্যে হতে হবে।

Indeterminate Progress:

  value: null

- Progress-এর নির্দিষ্ট পরিমাণ জানা নেই।
- Indicator চলমান animation দেখায়।
- সাধারণত loading operation-এর সময় ব্যবহার করা হয়।

State Management:

- Progress Indicator নিজে application-এর progress state সংরক্ষণ করে না।
- Parent Widget value নিয়ন্ত্রণ করে।
- setState() দিয়ে value পরিবর্তন করলে UI rebuild হয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. CircularProgressIndicator.adaptive()

   Constructor:

     CircularProgressIndicator.adaptive({
       Key? key,
       double? value,
       Color? backgroundColor,
       Color? color,
       Animation<Color?>? valueColor,
       double? strokeWidth,
       ...
     })

   Important Properties:

   value
     - Progress-এর বর্তমান পরিমাণ।
     - null হলে indeterminate progress।

   backgroundColor
     - Background track-এর color।

   valueColor
     - Progress অংশের animated color।

   color
     - Progress indicator-এর color নির্ধারণ করে।

   strokeWidth
     - Circular indicator-এর রেখার পুরুত্ব।

2. LinearProgressIndicator

   - Horizontal progress indicator।
   - Material Design-এর Widget।

   Important Properties:

   value
     - Progress-এর পরিমাণ।

   backgroundColor
     - Background track-এর color।

   valueColor
     - Progress অংশের color animation।

   minHeight
     - Indicator-এর minimum height।

3. AlwaysStoppedAnimation<Color>

   - নির্দিষ্ট color প্রদানকারী Animation।
   - Color পরিবর্তন না হলেও Animation interface ব্যবহার করে।

================================================================================
05. RELATED API REFERENCE
================================================================================

1. CircularProgressIndicator
   - Material circular progress indicator।

2. CircularProgressIndicator.adaptive
   - Adaptive circular progress indicator constructor।

3. LinearProgressIndicator
   - Horizontal progress indicator।

4. AlwaysStoppedAnimation<T>
   - স্থির value প্রদানকারী Animation।

5. Animation<T>
   - Animated value-এর interface।

6. StatefulWidget
   - Mutable state ধারণকারী Widget তৈরি করে।

7. State<T>
   - StatefulWidget-এর state সংরক্ষণ করে।

8. setState()
   - State পরিবর্তনের পরে Widget rebuild করে।

9. Slider
   - Numeric value নির্বাচন করার Widget।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Circular Progress

   CircularProgressIndicator.adaptive()

B. Determinate Progress

   CircularProgressIndicator.adaptive(
     value: 0.7,
   )

C. Indeterminate Progress

   CircularProgressIndicator.adaptive(
     value: null,
   )

D. Custom Background

   CircularProgressIndicator.adaptive(
     value: 0.5,
     backgroundColor: Colors.grey,
   )

E. Custom Progress Color

   CircularProgressIndicator.adaptive(
     value: 0.5,
     valueColor: const AlwaysStoppedAnimation<Color>(
       Colors.teal,
     ),
   )

F. Linear Progress

   LinearProgressIndicator(
     value: 0.7,
   )

G. Important Notes

   - value null হলে indeterminate progress দেখায়।
   - নির্দিষ্ট value দিলে determinate progress দেখায়।
   - Determinate value 0.0 থেকে 1.0-এর মধ্যে হতে হবে।
   - valueColor একটি Animation<Color?> গ্রহণ করে।
   - AlwaysStoppedAnimation নির্দিষ্ট color স্থিরভাবে প্রদান করে।
   - CircularProgressIndicator.adaptive adaptive presentation দেয়।
   - LinearProgressIndicator Material Widget।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. CircularProgressIndicator
2. CircularProgressIndicator.adaptive
3. LinearProgressIndicator
4. AlwaysStoppedAnimation
5. Animation
6. StatefulWidget
7. State<T>
8. Slider
9. ValueChanged

================================================================================
08. PRACTICE TASKS
================================================================================

1. CircularProgressIndicator.adaptive তৈরি করুন।
2. value: 0.5 দিয়ে 50% progress দেখান।
3. value: null দিয়ে indeterminate progress দেখান।
4. backgroundColor পরিবর্তন করুন।
5. valueColor ব্যবহার করে progress color পরিবর্তন করুন।
6. strokeWidth পরিবর্তন করে পরীক্ষা করুন।
7. LinearProgressIndicator তৈরি করুন।
8. Slider ব্যবহার করে progress পরিবর্তন করুন।
9. Circular ও Linear progress indicator-এর পার্থক্য লিখুন।
10. Android এবং iOS-এ adaptive indicator পরীক্ষা করুন।

================================================================================
*/
