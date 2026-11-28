import 'package:flutter/material.dart';

void main() {
  runApp(const IconPracticeApp());
}

/* SECTION 1: COMPLETE RUNNABLE EXAMPLE */

class IconPracticeApp extends StatelessWidget {
  const IconPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Icon Widget Practice',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const IconHomePage(),
    );
  }
}

class IconHomePage extends StatelessWidget {
  const IconHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Icon Widget Practice')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite, size: 80, color: Colors.red),
            const SizedBox(height: 20),
            const Icon(Icons.home, size: 50, color: Colors.blue),
            const SizedBox(height: 20),
            const Icon(Icons.settings, size: 40, color: Colors.grey),
            const SizedBox(height: 20),
            Icon(
              Icons.notifications,
              size: 45,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 30),
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Icon button pressed!')),
                );
              },
              icon: const Icon(Icons.touch_app),
              iconSize: 35,
              color: Colors.green,
              tooltip: 'Press this icon',
            ),
          ],
        ),
      ),
    );
  }
}

/* SECTION 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Icon) */

/*
1. Icon কী?
   Icon হলো Flutter-এর একটি visual widget, যা কোনো symbol বা
   graphical representation প্রদর্শন করে।

2. Icon কোথা থেকে আসে?
   Flutter-এর Material Icons collection থেকে সাধারণত Icon ব্যবহার করা হয়।

   Example:
   Icon(Icons.home)
   Icon(Icons.favorite)
   Icon(Icons.settings)
   Icon(Icons.person)

3. Icon-এর গুরুত্বপূর্ণ বিষয়:
   - Icon নিজে কোনো click action পরিচালনা করে না।
   - IconButton ব্যবহার করলে Icon-এ click interaction যোগ করা যায়।
   - Icon-এর size দিয়ে আইকনের আকার নির্ধারণ করা হয়।
   - color দিয়ে আইকনের রং নির্ধারণ করা হয়।
   - semanticLabel দিয়ে screen reader-এর জন্য বর্ণনা দেওয়া যায়।

4. Icon Widget Structure:

   Icon
    └── Leaf Widget

   Icon-এর child parameter নেই। এটি নিজেই একটি leaf widget।

5. Icon বনাম IconButton:

   Icon:
   শুধু আইকন প্রদর্শন করে।

   IconButton:
   আইকন প্রদর্শনের পাশাপাশি user interaction গ্রহণ করে।

6. Icon এবং Image-এর পার্থক্য:

   Icon:
   সাধারণত predefined vector-style symbol প্রদর্শন করে।

   Image:
   ছবি বা raster/vector image asset প্রদর্শন করে।

7. Icon ব্যবহারের ক্ষেত্র:
   - Navigation
   - AppBar actions
   - Buttons
   - Status indicators
   - Settings
   - Notifications
   - User interface decoration
*/

/* SECTION 3: ICON – PROPERTIES WITH DEFAULT VALUES */

/*
Constructor:

const Icon(
  IconData? icon, {
  Key? key,
  double? size,
  double? fill,
  double? weight,
  double? grade,
  double? opticalSize,
  Color? color,
  List<Shadow>? shadows,
  String? semanticLabel,
  TextDirection? textDirection,
  bool? applyTextScaling,
  BlendMode? blendMode,
})

Properties and default values:

1. icon
   Type: IconData?
   Default: null
   Description: যে icon প্রদর্শন করতে হবে।

   Example:
   Icon(Icons.home)

2. size
   Type: double?
   Default: null
   Effective default: IconTheme-এর size; সাধারণত 24.0
   Description: Icon-এর আকার নির্ধারণ করে।

   Example:
   Icon(Icons.home, size: 40)

3. fill
   Type: double?
   Default: null
   Description: Variable icon-এর fill level নির্ধারণ করে।
   Supported range: 0.0 to 1.0

   Example:
   Icon(Icons.favorite, fill: 1.0)

4. weight
   Type: double?
   Default: null
   Description: Variable icon-এর stroke weight নিয়ন্ত্রণ করে।

5. grade
   Type: double?
   Default: null
   Description: Variable icon-এর grade নিয়ন্ত্রণ করে।

6. opticalSize
   Type: double?
   Default: null
   Description: Variable icon-এর optical size নিয়ন্ত্রণ করে।

7. color
   Type: Color?
   Default: null
   Effective default: IconTheme-এর color
   Description: Icon-এর রং নির্ধারণ করে।

   Example:
   Icon(Icons.home, color: Colors.blue)

8. shadows
   Type: List<Shadow>?
   Default: null
   Description: Icon-এর shadow নির্ধারণ করে।

   Example:
   Icon(
     Icons.star,
     shadows: [
       Shadow(
         color: Colors.black45,
         blurRadius: 5,
         offset: Offset(2, 2),
       ),
     ],
   )

9. semanticLabel
   Type: String?
   Default: null
   Description: Screen reader-এর জন্য icon-এর অর্থ বর্ণনা করে।

   Example:
   Icon(
     Icons.favorite,
     semanticLabel: 'Favorite',
   )

10. textDirection
    Type: TextDirection?
    Default: null
    Description: Icon-এর text direction নির্ধারণ করে।

    Values:
    TextDirection.ltr
    TextDirection.rtl

11. applyTextScaling
    Type: bool?
    Default: null
    Description: Icon-এর size text scaling-এর সঙ্গে পরিবর্তিত হবে কি না,
    তা নিয়ন্ত্রণ করে।

12. blendMode
    Type: BlendMode?
    Default: null
    Description: Icon এবং তার পেছনের background-এর মধ্যে
    color blending কীভাবে হবে তা নির্ধারণ করে।

    Common values:
    BlendMode.srcOver
    BlendMode.multiply
    BlendMode.screen
    BlendMode.overlay
    BlendMode.darken
    BlendMode.lighten
    BlendMode.difference
    BlendMode.dstOver

Note:
Nullable property-এর Default null হলেও IconTheme থেকে
কিছু effective value পাওয়া যেতে পারে।
*/

/* SECTION 4: ICON DATA AND AVAILABLE ICON COLLECTIONS */

/*
1. Material Icons

   Common examples:

   Icons.home
   Icons.person
   Icons.settings
   Icons.search
   Icons.menu
   Icons.close
   Icons.add
   Icons.remove
   Icons.delete
   Icons.edit
   Icons.save
   Icons.share
   Icons.favorite
   Icons.star
   Icons.shopping_cart
   Icons.notifications
   Icons.phone
   Icons.email
   Icons.camera_alt
   Icons.location_on

2. Filled Icons

   Icons.home
   Icons.favorite
   Icons.star

3. Outlined Icons

   Icons.home_outlined
   Icons.favorite_border
   Icons.star_outline

4. Rounded Icons

   Icons.home_rounded
   Icons.favorite_rounded
   Icons.settings_rounded

5. Sharp Icons

   Icons.home_sharp
   Icons.favorite_sharp
   Icons.settings_sharp

6. IconData

   IconData হলো icon-এর graphical information ধারণকারী data type।

   Example:

   const IconData customIcon = IconData(
     0xe3af,
     fontFamily: 'MaterialIcons',
   );

   Icon(customIcon)

7. Custom Icons

   Custom icon font ব্যবহার করতে pubspec.yaml-এ font declare করতে হয়।

   fonts:
     - family: CustomIcons
       fonts:
         - asset: assets/fonts/custom_icons.ttf

   এরপর:

   const Icon(
     IconData(
       0xe900,
       fontFamily: 'CustomIcons',
     ),
   )

Note:
উপরের custom code কেবল উদাহরণ। Font-এর ভিতরে থাকা
প্রকৃত code point অনুযায়ী IconData ব্যবহার করতে হবে।
*/

/* SECTION 5: EXTRA LEARNING – ADDITIONAL PRACTICE */

/*
1. IconTheme

   IconTheme(
     data: const IconThemeData(
       size: 40,
       color: Colors.blue,
     ),
     child: const Icon(Icons.home),
   )

   Explanation:
   IconTheme-এর child-এর মধ্যে থাকা Icon সাধারণত এই theme-এর
   size এবং color ব্যবহার করবে।

2. IconThemeData

   const IconThemeData(
     size: 30,
     color: Colors.green,
     opacity: 0.8,
     shadows: [
       Shadow(
         color: Colors.black26,
         blurRadius: 4,
       ),
     ],
   )

3. IconButton

   IconButton(
     onPressed: () {},
     icon: const Icon(Icons.favorite),
     iconSize: 30,
     color: Colors.red,
     tooltip: 'Favorite',
   )

   Explanation:
   IconButton হলো interactive icon control।

4. ImageIcon

   ImageIcon(
     AssetImage('assets/icons/home.png'),
     size: 40,
     color: Colors.blue,
   )

   Explanation:
   ImageIcon image asset-কে icon-এর মতো প্রদর্শন করে।

5. AnimatedIcon

   AnimatedIcon(
     icon: AnimatedIcons.menu_close,
     progress: animationController,
   )

   Explanation:
   AnimatedIcon animation controller-এর progress অনুযায়ী
   icon-এর visual state পরিবর্তন করে।

6. IconData বনাম IconThemeData

   IconData:
   কোন graphical icon দেখানো হবে তা নির্ধারণ করে।

   IconThemeData:
   Icon-এর size, color, opacity, shadows ইত্যাদির theme নির্ধারণ করে।

7. Icon-এর গুরুত্বপূর্ণ related widgets:

   Icon
   IconButton
   IconTheme
   ImageIcon
   AnimatedIcon
*/

/* SECTION 6: PRACTICE TASKS */

/*
TASK 01:
একটি Home icon প্রদর্শন করুন।
Size: 50
Color: Blue

TASK 02:
একটি Favorite icon প্রদর্শন করুন।
Size: 70
Color: Red

TASK 03:
একটি Settings icon প্রদর্শন করুন।
Size: 40
Color: Grey

TASK 04:
একটি IconButton তৈরি করুন।
Icon: Notifications
Color: Orange
onPressed: একটি SnackBar দেখাবে।

TASK 05:
IconTheme ব্যবহার করে একটি Column-এর সব Icon-এর
default size 40 এবং color Green নির্ধারণ করুন।

TASK 06:
একই icon-এর Filled, Outlined, Rounded এবং Sharp variation
একসঙ্গে প্রদর্শন করুন।

TASK 07:
একটি Icon-এর semanticLabel যোগ করুন।

TASK 08:
একটি Icon-এর shadows property ব্যবহার করুন।

TASK 09:
ImageIcon ব্যবহার করে একটি image asset-কে icon হিসেবে প্রদর্শন করুন।

TASK 10:
AnimatedIcon ব্যবহার করে menu থেকে close icon-এ animation তৈরি করুন।
*/
