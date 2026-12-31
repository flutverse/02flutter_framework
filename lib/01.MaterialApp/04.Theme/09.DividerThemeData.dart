import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DividerThemePracticeApp());

class DividerThemePracticeApp extends StatelessWidget {
  const DividerThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        dividerTheme: const DividerThemeData(
          color: Colors.teal,
          thickness: 2,
          space: 24,
          indent: 16,
          endIndent: 16,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('DividerThemeData Practice')),
        body: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('First section'),
              Divider(),
              Text('Second section'),
              Divider(),
              Text('Third section'),
              SizedBox(height: 24),
              SizedBox(
                height: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Left'),
                    VerticalDivider(),
                    Text('Right'),
                  ],
                ),
              ),
            ],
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

1. DividerThemeData হলো Divider/VerticalDivider-এর shared configuration।
2. ThemeData.dividerTheme-এ color, thickness, space, indent ও endIndent set করা হয়েছে।
3. Divider horizontal line paint করে।
4. VerticalDivider vertical line paint করে।
5. Divider.height property theme-এর space value ব্যবহার করে।
6. Divider/VerticalDivider-এর explicit properties inherited theme override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – DIVIDERTHEMEDATA
================================================================================

📌 DividerThemeData কী?
   - Divider ও VerticalDivider-এর common visual configuration object।
   - ThemeData.dividerTheme অথবা DividerTheme widget-এর মাধ্যমে provide হয়।
   - এটি Widget নয়; immutable configuration class।

📌 Important:
   1. color default null; theme/widget fallback color ব্যবহৃত হয়।
   2. thickness default null; framework default ব্যবহার হয়।
   3. space default null; Divider height/VerticalDivider width-এর fallback ব্যবহৃত হয়।
   4. indent/endIndent line-এর দুই প্রান্তে inset নির্ধারণ করে।
   5. DividerTheme.of(context) nearest DividerThemeData ফেরত দেয়।
   6. DividerThemeData.copyWith() selected properties override করে।
   7. Divider-এর height line thickness নয়; এটি মোট occupied vertical space।
   8. VerticalDivider-এর width হলো মোট occupied horizontal space।

📌 শেখার লক্ষ্য:
   - DividerThemeData ও DividerTheme-এর পার্থক্য বোঝা।
   - Horizontal ও vertical divider style configure করা।
   - Space ও thickness-এর পার্থক্য বোঝা।
   - ThemeData.dividerTheme ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DIVIDERTHEMEDATA
================================================================================

📌 Constructor:

const DividerThemeData({
  Color? color,
  double? thickness,
  double? space,
  double? indent,
  double? endIndent,
})

📌 সব parameters optional; default null।

1. color → Color?
   - Divider line color।

2. thickness → double?
   - Line thickness।

3. space → double?
   - Divider/VerticalDivider-এর total occupied space।

4. indent → double?
   - Line-এর leading side inset।

5. endIndent → double?
   - Line-এর trailing side inset।

================================================================================
🇧🇩 4.1 DIVIDERTHEMEDATA – METHODS
================================================================================

1. copyWith({
     Color? color,
     double? thickness,
     double? space,
     double? indent,
     double? endIndent,
   }) → DividerThemeData
   - Selected values override করে নতুন instance তৈরি করে।

2. DividerThemeData.lerp(
     DividerThemeData? a,
     DividerThemeData? b,
     double t,
   ) → DividerThemeData?
   - দুইটি divider theme-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.2 DIVIDERTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const DividerTheme({
  Key? key,
  required DividerThemeData data,
  required Widget child,
})

1. data → DividerThemeData
   - Required।
   - Descendant Divider/VerticalDivider-এর theme।

2. child → Widget
   - Required।
   - Theme inherit করা subtree।

📌 Static method:

DividerTheme.of(BuildContext context) → DividerThemeData
   - Nearest DividerTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.3 DIVIDER AND VERTICALDIVIDER – PARAMETERS
================================================================================

📌 Divider:

const Divider({
  Key? key,
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
  BorderRadiusGeometry? radius,
})

1. height → double?
   - Divider-এর total vertical space।

2. thickness → double?
   - Horizontal line thickness।

3. indent/endIndent → double?
   - Horizontal line-এর leading/trailing inset।

4. color → Color?
   - Line color।

5. radius → BorderRadiusGeometry?
   - Line-এর rounded ends/corners।

📌 VerticalDivider:

const VerticalDivider({
  Key? key,
  double? width,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
  BorderRadiusGeometry? radius,
})

   - width total horizontal space।
   - thickness vertical line width।
   - indent/endIndent vertical line-এর top/bottom inset।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Divider
   - Horizontal separator widget।

2. VerticalDivider
   - Vertical separator widget।

3. DividerTheme
   - DividerThemeData subtree-তে provide করে।

4. ThemeData
   - App-wide dividerTheme ধারণ করে।

5. ColorScheme
   - Outline/surface colors সরবরাহ করে।

6. ListView.separated
   - List item-এর মাঝে separator builder দেয়।

7. Row
   - VerticalDivider layout-এর common parent।

8. Column
   - Divider layout-এর common parent।

9. BorderRadiusGeometry
   - Divider radius configuration।

10. BuildContext
    - DividerTheme lookup করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Local DividerTheme

DividerTheme(
  data: const DividerThemeData(
    color: Colors.teal,
    thickness: 2,
    space: 20,
  ),
  child: const Column(
    children: [
      Text('One'),
      Divider(),
      Text('Two'),
    ],
  ),
);

📌 B. Custom horizontal divider

const Divider(
  height: 30,
  thickness: 2,
  indent: 20,
  endIndent: 20,
  color: Colors.teal,
);

📌 C. Custom vertical divider

const VerticalDivider(
  width: 24,
  thickness: 2,
  indent: 8,
  endIndent: 8,
);

📌 D. ListView.separated

ListView.separated(
  itemCount: 10,
  itemBuilder: (context, index) => ListTile(title: Text('Item $index')),
  separatorBuilder: (context, index) => const Divider(),
);

📌 E. Space vs thickness
   - height/width total occupied space।
   - thickness actual line thickness।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- DividerThemeData
- DividerTheme
- Divider
- VerticalDivider
- ThemeData
- ColorScheme
- ListView.separated
- Row
- Column
- BorderRadiusGeometry
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect horizontal/vertical dividers.
2. Change color and thickness.
3. Change space/height/width.
4. Change indent and endIndent.
5. Use rounded radius.
6. Create a local DividerTheme.
7. Use Divider inside ListView.separated.
8. Use VerticalDivider inside Row.
9. Compare height/width with thickness.
10. Build a settings list with consistent separators.

================================================================================
*/
