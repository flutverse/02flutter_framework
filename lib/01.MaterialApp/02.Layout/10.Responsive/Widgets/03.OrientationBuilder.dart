import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OrientationBuilderPracticeApp());

class OrientationBuilderPracticeApp extends StatelessWidget {
  const OrientationBuilderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('OrientationBuilder Practice')),
        body: OrientationBuilder(
          builder: (context, orientation) {
            final isPortrait = orientation == Orientation.portrait;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Flex(
                direction: isPortrait ? Axis.vertical : Axis.horizontal,
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.teal.shade100,
                      alignment: Alignment.center,
                      child: const Text('First panel'),
                    ),
                  ),
                  const SizedBox(width: 12, height: 12),
                  Expanded(
                    child: Container(
                      color: Colors.teal.shade100,
                      alignment: Alignment.center,
                      child: const Text('Second panel'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. OrientationBuilder parent constraints থেকে orientation নির্ধারণ করে।
2. Builder callback Orientation.portrait বা Orientation.landscape value পায়।
3. Portrait হলে Flex direction Axis.vertical হয়।
4. Landscape হলে Flex direction Axis.horizontal হয়।
5. Expanded দুটি panel-এর available space ভাগ করে।
6. Parent-এর width/height constraints বদলালে orientation অনুযায়ী layout rebuild হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ORIENTATIONBUILDER
================================================================================

📌 OrientationBuilder-এর কাজ:
   - Parent constraints অনুযায়ী child layout-এর orientation নির্বাচন করে।
   - Portrait ও landscape-like layout-এর মধ্যে responsive পরিবর্তন করতে সাহায্য করে।
   - Local component-এর available width/height অনুযায়ী Row/Column পরিবর্তন করা যায়।

📌 Widget type:
   - OrientationBuilder একটি builder widget।
   - এটি OrientationWidgetBuilder callback গ্রহণ করে।
   - Callback-এর দ্বিতীয় argument হলো Orientation enum।

📌 সবচেয়ে গুরুত্বপূর্ণ পার্থক্য:
   - OrientationBuilder parent-এর local BoxConstraints দেখে orientation নির্ধারণ করে।
   - এটি সরাসরি physical device rotation detect করে না।
   - MediaQuery.orientationOf(context) current Flutter view-এর orientation জানায়।
   - তাই একটি wide Card-এর ভিতরে OrientationBuilder landscape দিতে পারে, যদিও device
     portrait অবস্থায় আছে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. builder required।
   2. Parent constraints width ও height compare করে orientation নির্ধারণ করে।
   3. Parent constraints বদলালে builder আবার run হয়।
   4. Local component-এর responsive layout-এর জন্য উপযোগী।
   5. Screen orientation দরকার হলে MediaQuery.orientationOf(context) ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Orientation enum বোঝা।
   - Local layout orientation নির্ধারণ করা।
   - OrientationBuilder ও MediaQuery.orientationOf-এর পার্থক্য বোঝা।
   - Portrait/landscape অনুযায়ী Row/Column layout তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ORIENTATIONBUILDER
================================================================================

OrientationBuilder({
  Key? key,
  required OrientationWidgetBuilder builder,
})

📌 Constructor Parameters:

1. key → Key?
   - Default null।
   - Widget identity নির্ধারণ করে।

2. builder → OrientationWidgetBuilder
   - Required।
   - Parent constraints অনুযায়ী child widget তৈরি করে।

📌 OrientationWidgetBuilder typedef:

Widget Function(
  BuildContext context,
  Orientation orientation,
)

1. context
   - Current BuildContext।

2. orientation
   - Parent constraints অনুযায়ী নির্ধারিত Orientation value।

================================================================================
🇧🇩 4.1 ORIENTATION – ENUM VALUES
================================================================================

enum Orientation {
  portrait,
  landscape,
}

1. Orientation.portrait
   - Parent constraints-এ height width-এর চেয়ে বড় বা সমান হলে সাধারণত এই value।

2. Orientation.landscape
   - Parent constraints-এ width height-এর চেয়ে বড় হলে এই value।

📌 OrientationBuilder-এর orientation local constraints-ভিত্তিক; এটি device sensor
   orientation-এর সরাসরি report নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MediaQuery.orientationOf
   - Current Flutter view-এর orientation ফেরত দেয়।

2. MediaQuery.sizeOf
   - Current Flutter view-এর logical size ফেরত দেয়।

3. LayoutBuilder
   - Parent BoxConstraints সরাসরি সরবরাহ করে।

4. BoxConstraints
   - Parent-এর min/max width ও height constraints ধারণ করে।

5. Flex
   - Axis অনুযায়ী Row/Column layout তৈরি করে।

6. Row
   - Horizontal layout তৈরি করে।

7. Column
   - Vertical layout তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Portrait/landscape layout

OrientationBuilder(
  builder: (context, orientation) {
    return orientation == Orientation.portrait
        ? const Column(
            children: [
              Expanded(child: Placeholder()),
              Expanded(child: Placeholder()),
            ],
          )
        : const Row(
            children: [
              Expanded(child: Placeholder()),
              Expanded(child: Placeholder()),
            ],
          );
  },
);

📌 B. Compare with MediaQuery

Builder(
  builder: (context) {
    final deviceOrientation = MediaQuery.orientationOf(context);

    return OrientationBuilder(
      builder: (context, localOrientation) {
        return Text(
          'View: $deviceOrientation, Local: $localOrientation',
        );
      },
    );
  },
);

📌 C. Test local constraints

SizedBox(
  width: 500,
  height: 200,
  child: OrientationBuilder(
    builder: (context, orientation) {
      return Text('Local orientation: $orientation');
    },
  ),
);

📌 D. Use a responsive Flex

OrientationBuilder(
  builder: (context, orientation) {
    return Flex(
      direction: orientation == Orientation.portrait
          ? Axis.vertical
          : Axis.horizontal,
      children: const [
        Expanded(child: Placeholder()),
        Expanded(child: Placeholder()),
      ],
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- OrientationBuilder
- OrientationWidgetBuilder
- Orientation
- MediaQuery
- LayoutBuilder
- BoxConstraints
- Flex
- Row
- Column
- Expanded

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display the OrientationBuilder orientation value.
2. Build a Column in portrait and a Row in landscape.
3. Place OrientationBuilder inside a wide Card on a portrait screen.
4. Compare local orientation with MediaQuery.orientationOf(context).
5. Resize a desktop window and observe the layout change.
6. Use LayoutBuilder to build the same responsive behavior.
7. Create a responsive two-panel layout.
8. Create a responsive image-and-description layout.
9. Test inside a narrow and wide parent.
10. Decide whether a screen needs OrientationBuilder or MediaQuery.

================================================================================
*/
