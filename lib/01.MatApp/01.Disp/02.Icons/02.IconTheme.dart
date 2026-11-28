import 'package:flutter/material.dart';

void main() {
  runApp(const IconThemePracticeApp());
}

/* SECTION 1: COMPLETE RUNNABLE EXAMPLE */

class IconThemePracticeApp extends StatelessWidget {
  const IconThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IconTheme Widget Practice',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const IconThemeHomePage(),
    );
  }
}

class IconThemeHomePage extends StatelessWidget {
  const IconThemeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IconTheme Practice')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Default IconTheme', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            const IconTheme(
              data: IconThemeData(size: 40, color: Colors.blue),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home),
                  Icon(Icons.favorite),
                  Icon(Icons.settings),
                ],
              ),
            ),

            const Divider(height: 35),

            const Text('Different IconTheme', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            const IconTheme(
              data: IconThemeData(size: 55, color: Colors.green),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.person),
                  Icon(Icons.shopping_cart),
                  Icon(Icons.notifications),
                ],
              ),
            ),

            const Divider(height: 35),

            const Text('Nested IconTheme', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            const IconTheme(
              data: IconThemeData(size: 45, color: Colors.purple),
              child: Column(
                children: [
                  Icon(Icons.folder),
                  IconTheme(
                    data: IconThemeData(size: 65, color: Colors.orange),
                    child: Icon(Icons.folder_open),
                  ),
                  Icon(Icons.insert_drive_file),
                ],
              ),
            ),

            const Divider(height: 35),

            const Text('IconTheme.of(context)', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            const IconTheme(
              data: IconThemeData(size: 50, color: Colors.red),
              child: IconThemeInfo(),
            ),
          ],
        ),
      ),
    );
  }
}

class IconThemeInfo extends StatelessWidget {
  const IconThemeInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final IconThemeData currentTheme = IconTheme.of(context);

    return Column(
      children: [
        const Icon(Icons.info),
        Text('Size: ${currentTheme.size}'),
        Text('Color: ${currentTheme.color}'),
      ],
    );
  }
}

/* SECTION 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IconTheme) */

/*
1. IconTheme কী?

   IconTheme হলো Flutter-এর একটি inherited theme widget,
   যা তার descendant Icon widgets-এর জন্য common icon styling
   সরবরাহ করে।

2. IconTheme-এর কাজ:

   - একসঙ্গে একাধিক Icon-এর size নির্ধারণ করা।
   - একসঙ্গে একাধিক Icon-এর color নির্ধারণ করা।
   - Icon-এর opacity নির্ধারণ করা।
   - Icon-এর shadows নির্ধারণ করা।
   - Descendant Icon widgets-এর জন্য shared styling প্রদান করা।

3. IconTheme কীভাবে কাজ করে?

   IconTheme
      |
      |-- Icon
      |-- Icon
      |-- Icon
      |-- Column
            |
            |-- Icon
            |-- Icon

   IconTheme-এর data তার descendant widgets-এর কাছে পাওয়া যায়।

4. IconTheme হলো:

   - InheritedWidget-based theme system
   - Parent-to-descendant styling mechanism
   - Non-visual widget
   - Child-containing widget
   - Not a leaf widget

5. IconTheme এবং Icon-এর পার্থক্য:

   Icon:
   একটি নির্দিষ্ট icon প্রদর্শন করে।

   IconTheme:
   একাধিক descendant Icon-এর জন্য default styling নির্ধারণ করে।

6. IconTheme এবং IconThemeData-এর পার্থক্য:

   IconTheme:
   একটি Widget।

   IconThemeData:
   IconTheme-এর styling configuration object।

7. IconTheme.of(context):

   বর্তমান BuildContext-এর জন্য কার্যকর IconThemeData পাওয়া যায়।

   Example:

   final theme = IconTheme.of(context);

   print(theme.size);
   print(theme.color);

8. Nested IconTheme:

   একটি IconTheme-এর ভিতরে অন্য IconTheme ব্যবহার করা যায়।

   Inner IconTheme-এর data তার নিজস্ব descendants-এর
   জন্য প্রযোজ্য হয়।

9. Important:

   Icon widget-এর নিজস্ব size বা color দেওয়া থাকলে
   সেটি সাধারণত IconTheme-এর corresponding value-কে override করে।

   Example:

   IconTheme(
     data: IconThemeData(
       size: 40,
       color: Colors.blue,
     ),
     child: Icon(
       Icons.home,
       size: 60,
       color: Colors.red,
     ),
   )

   এখানে Icon-এর size হবে 60 এবং color হবে Red।
*/

/* SECTION 3: ICONT​HEME – PROPERTIES WITH DEFAULT VALUES */

/*
Constructor:

const IconTheme({
  Key? key,
  required IconThemeData data,
  bool? applyTextScaling,
  required Widget child,
})

Properties:

1. data
   Type: IconThemeData
   Default: Required
   Description:
   Descendant Icon widgets-এর default styling নির্ধারণ করে।

   Example:

   IconTheme(
     data: IconThemeData(
       size: 40,
       color: Colors.blue,
     ),
     child: Icon(Icons.home),
   )

2. applyTextScaling
   Type: bool?
   Default: null
   Description:
   Icon-এর size text scaling-এর সঙ্গে পরিবর্তিত হবে কি না,
   তা নিয়ন্ত্রণ করে।

   Example:

   IconTheme(
     data: IconThemeData(size: 30),
     applyTextScaling: true,
     child: Icon(Icons.home),
   )

3. child
   Type: Widget
   Default: Required
   Description:
   যে widget subtree-এর মধ্যে IconTheme কার্যকর হবে।

   Example:

   child: Column(
     children: [
       Icon(Icons.home),
       Icon(Icons.settings),
     ],
   )

Important:
IconTheme-এর styling মূলত IconThemeData-এর মাধ্যমে
নির্ধারিত হয়। নিচের Section-এ IconThemeData-এর properties দেওয়া হলো।
*/

/* SECTION 4: ICONT​HEMEDATA – ALL MAIN PROPERTIES */

/*
Constructor:

const IconThemeData({
  double? size,
  double? fill,
  double? weight,
  double? grade,
  double? opticalSize,
  Color? color,
  double? opacity,
  List<Shadow>? shadows,
})

Properties:

1. size
   Type: double?
   Default: null
   Effective default: সাধারণত 24.0

   Description:
   Descendant Icon-এর default size নির্ধারণ করে।

   Example:
   IconThemeData(size: 40)

2. fill
   Type: double?
   Default: null

   Description:
   Variable icon-এর fill level নির্ধারণ করে।

   Range:
   0.0 to 1.0

   Example:
   IconThemeData(fill: 1.0)

3. weight
   Type: double?
   Default: null

   Description:
   Variable icon-এর stroke weight নির্ধারণ করে।

   Example:
   IconThemeData(weight: 500)

4. grade
   Type: double?
   Default: null

   Description:
   Variable icon-এর grade নির্ধারণ করে।

   Example:
   IconThemeData(grade: 200)

5. opticalSize
   Type: double?
   Default: null

   Description:
   Variable icon-এর optical size নির্ধারণ করে।

   Example:
   IconThemeData(opticalSize: 48)

6. color
   Type: Color?
   Default: null

   Description:
   Descendant Icon-এর default color নির্ধারণ করে।

   Example:
   IconThemeData(color: Colors.blue)

7. opacity
   Type: double?
   Default: null

   Description:
   Icon-এর default opacity নির্ধারণ করে।

   Range:
   0.0 to 1.0

   Example:
   IconThemeData(opacity: 0.5)

8. shadows
   Type: List<Shadow>?
   Default: null

   Description:
   Descendant Icon-এর default shadows নির্ধারণ করে।

   Example:

   IconThemeData(
     shadows: [
       Shadow(
         color: Colors.black45,
         blurRadius: 5,
         offset: Offset(2, 2),
       ),
     ],
   )

Important:
IconThemeData-এর nullable property-গুলোর default null।
এগুলো কার্যকরভাবে কীভাবে resolve হবে, তা IconTheme এবং
Icon widget-এর নিজস্ব configuration-এর ওপর নির্ভর করে।
*/

/* SECTION 5: EXTRA LEARNING – ADDITIONAL PRACTICE */

/*
1. IconTheme.merge()

   IconTheme.merge(
     data: const IconThemeData(
       color: Colors.red,
       size: 40,
     ),
     child: const Icon(Icons.favorite),
   )

   Explanation:
   বর্তমান IconTheme-এর সঙ্গে নতুন IconThemeData merge করে
   child-এর জন্য কার্যকর theme তৈরি করে।

2. IconTheme.of(context)

   final IconThemeData theme = IconTheme.of(context);

   double? iconSize = theme.size;
   Color? iconColor = theme.color;
   double? iconOpacity = theme.opacity;

   Explanation:
   বর্তমান context থেকে কার্যকর IconThemeData পাওয়া যায়।

3. IconTheme.fallback()

   IconTheme.fallback(
     child: const Icon(Icons.home),
   )

   Explanation:
   Default fallback IconTheme ব্যবহার করে।

4. Nested IconTheme

   IconTheme(
     data: const IconThemeData(
       size: 40,
       color: Colors.blue,
     ),
     child: Column(
       children: [
         const Icon(Icons.home),

         IconTheme(
           data: const IconThemeData(
             size: 60,
             color: Colors.red,
           ),
           child: const Icon(Icons.favorite),
         ),

         const Icon(Icons.settings),
       ],
     ),
   )

   Explanation:
   প্রথম এবং তৃতীয় Icon outer theme ব্যবহার করবে।
   মাঝের Icon inner theme ব্যবহার করবে।

5. IconTheme with MaterialApp ThemeData

   MaterialApp(
     theme: ThemeData(
       iconTheme: const IconThemeData(
         size: 30,
         color: Colors.blue,
       ),
     ),
     home: const Scaffold(
       body: Icon(Icons.home),
     ),
   )

   Explanation:
   ThemeData-এর iconTheme application-level default icon
   styling নির্ধারণ করতে পারে।

6. IconThemeData.copyWith()

   const IconThemeData(
     size: 30,
     color: Colors.blue,
   ).copyWith(
     size: 50,
     color: Colors.red,
   )

   Explanation:
   Existing IconThemeData-এর কিছু property পরিবর্তন করে
   নতুন IconThemeData তৈরি করে।

7. IconThemeData equality

   const firstTheme = IconThemeData(
     size: 30,
     color: Colors.blue,
   );

   const secondTheme = IconThemeData(
     size: 30,
     color: Colors.blue,
   );

   print(firstTheme == secondTheme);

   Explanation:
   IconThemeData value-based equality support করে।

8. Important Related Classes:

   IconTheme
   IconThemeData
   Icon
   IconButton
   ThemeData
*/

/* SECTION 6: PRACTICE TASKS */

/*
TASK 01:
একটি IconTheme তৈরি করুন।
Size: 40
Color: Blue

তার ভিতরে তিনটি Icon প্রদর্শন করুন।

TASK 02:
একটি IconTheme-এর ভিতরে Column ব্যবহার করুন।
সব Icon-এর size 50 নির্ধারণ করুন।

TASK 03:
Nested IconTheme তৈরি করুন।

Outer:
Size: 40
Color: Green

Inner:
Size: 60
Color: Red

TASK 04:
IconTheme.of(context) ব্যবহার করে
বর্তমান icon size এবং color বের করুন।

TASK 05:
IconTheme.merge() ব্যবহার করে একটি Icon-এর theme পরিবর্তন করুন।

TASK 06:
IconThemeData-এর opacity property ব্যবহার করুন।

TASK 07:
IconThemeData-এর shadows property ব্যবহার করুন।

TASK 08:
MaterialApp-এর ThemeData-এর iconTheme ব্যবহার করুন।

TASK 09:
IconTheme-এর child হিসেবে Row এবং Column ব্যবহার করুন।

TASK 10:
একটি IconTheme তৈরি করুন যেখানে সব Icon একই size,
color এবং opacity ব্যবহার করবে। তবে একটি নির্দিষ্ট Icon-এর
নিজস্ব size ও color দিয়ে সেটিকে override করুন।
*/
