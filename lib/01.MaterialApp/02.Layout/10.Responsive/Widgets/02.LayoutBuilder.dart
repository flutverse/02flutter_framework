import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LayoutBuilderPracticeApp());

class LayoutBuilderPracticeApp extends StatelessWidget {
  const LayoutBuilderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('LayoutBuilder Practice')),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900
                ? 4
                : constraints.maxWidth >= 600
                    ? 3
                    : 2;

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: 30,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.teal.shade100,
                  child: Center(
                    child: Text('Item $index'),
                  ),
                );
              },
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

1. LayoutBuilder parent থেকে BoxConstraints গ্রহণ করে।
2. constraints.maxWidth দিয়ে available local width পাওয়া যায়।
3. Width 900 বা বেশি হলে চারটি column, 600 বা বেশি হলে তিনটি, অন্যথায় দুইটি column।
4. GridView.builder selected column count ব্যবহার করে grid তৈরি করে।
5. Parent constraints বদলালে LayoutBuilder আবার builder callback চালায়।
6. এখানে MediaQuery screen width নয়, LayoutBuilder-এর local width ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LAYOUTBUILDER
================================================================================

📌 LayoutBuilder-এর কাজ:
   - Parent widget থেকে পাওয়া BoxConstraints অনুযায়ী child widget build করে।
   - Local available width/height-এর ভিত্তিতে responsive layout তৈরি করতে সাহায্য করে।
   - একই widget different parent sizes-এ ভিন্ন layout দিতে পারে।

📌 Widget type:
   - LayoutBuilder একটি layout-aware builder widget।
   - এটি LayoutWidgetBuilder callback গ্রহণ করে।
   - Callback-এর দ্বিতীয় argument হলো BoxConstraints।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. builder required।
   2. constraints parent-এর দেওয়া; screen-এর full size নয়।
   3. maxWidth/maxHeight unbounded হলে double.infinity হতে পারে।
   4. Parent constraints পরিবর্তিত হলে builder আবার run হয়।
   5. একই constraints থাকলে প্রতিটি frame-এ builder run হবে—এমন নয়।
   6. MediaQuery.sizeOf(context) view size দেয়; LayoutBuilder local constraints দেয়।
   7. Local width অনুযায়ী responsive grid/row/column নির্বাচন করতে উপযোগী।
   8. Unbounded constraints handle করতে হবে।

📌 LayoutBuilder বনাম MediaQuery:
   - MediaQuery: Flutter view/window-এর size ও system metrics।
   - LayoutBuilder: বর্তমান parent যে space দিতে পারে সেই constraints।
   - Reusable component-এর local responsive behavior-এর জন্য LayoutBuilder বেশি উপযোগী।

📌 শেখার লক্ষ্য:
   - BoxConstraints বুঝতে পারা।
   - Local width অনুযায়ী layout পরিবর্তন করা।
   - Bounded/unbounded constraints handle করা।
   - MediaQuery ও LayoutBuilder-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LAYOUTBUILDER
================================================================================

LayoutBuilder({
  Key? key,
  required LayoutWidgetBuilder builder,
})

📌 Constructor Parameters:

1. key → Key?
   - Default null।
   - Widget identity নির্ধারণ করে।

2. builder → LayoutWidgetBuilder
   - Required।
   - Parent constraints অনুযায়ী child Widget তৈরি করে।

📌 LayoutWidgetBuilder typedef:

Widget Function(
  BuildContext context,
  BoxConstraints constraints,
)

1. context
   - Current BuildContext।

2. constraints
   - Parent-এর দেওয়া BoxConstraints।
   - minWidth, maxWidth, minHeight ও maxHeight সরবরাহ করে।

================================================================================
🇧🇩 4.1 BOXCONSTRAINTS – CONSTRUCTOR
================================================================================

const BoxConstraints({
  double minWidth = 0.0,
  double maxWidth = double.infinity,
  double minHeight = 0.0,
  double maxHeight = double.infinity,
})

📌 Constructor Parameters:

1. minWidth → double
   - Default 0.0।
   - Minimum permitted width।

2. maxWidth → double
   - Default double.infinity।
   - Maximum permitted width।

3. minHeight → double
   - Default 0.0।
   - Minimum permitted height।

4. maxHeight → double
   - Default double.infinity।
   - Maximum permitted height।

================================================================================
🇧🇩 4.2 BOXCONSTRAINTS – IMPORTANT PROPERTIES
================================================================================

1. minWidth → double
   - Minimum width।

2. maxWidth → double
   - Maximum width।

3. minHeight → double
   - Minimum height।

4. maxHeight → double
   - Maximum height।

5. biggest → Size
   - Maximum permitted size।

6. smallest → Size
   - Minimum permitted size।

7. hasBoundedWidth → bool
   - maxWidth finite কি না।

8. hasBoundedHeight → bool
   - maxHeight finite কি না।

9. hasInfiniteWidth → bool
   - minWidth double.infinity কি না; অর্থাৎ width axis-এ minimum constraint infinite।

10. hasInfiniteHeight → bool
    - minHeight double.infinity কি না; অর্থাৎ height axis-এ minimum constraint infinite।

11. hasTightWidth → bool
    - minWidth == maxWidth কি না।

12. hasTightHeight → bool
    - minHeight == maxHeight কি না।

13. isTight → bool
    - Width ও height—দুটিই tight কি না।

14. isNormalized → bool
    - min values max values-এর চেয়ে বড় নয় কি না।

15. flipped → BoxConstraints
    - Width ও height constraints swap করে।

================================================================================
🇧🇩 4.3 BOXCONSTRAINTS – IMPORTANT METHODS AND FACTORY CONSTRUCTORS
================================================================================

📌 Methods:

1. constrain(Size size) → Size
   - Size-কে constraints-এর মধ্যে clamp করে।

2. constrainWidth([double width = double.infinity]) → double
   - Width constrain করে।

3. constrainHeight([double height = double.infinity]) → double
   - Height constrain করে।

4. constrainDimensions(double width, double height) → Size
   - Width ও height constrain করে।

5. loosen() → BoxConstraints
   - Minimum width/height zero করে।

6. tighten({double? width, double? height}) → BoxConstraints
   - নির্দিষ্ট dimension tight করে।

7. deflate(EdgeInsetsGeometry edges) → BoxConstraints
   - Padding/edge amount বাদ দিয়ে constraints কমায়।

8. enforce(BoxConstraints constraints) → BoxConstraints
   - অন্য constraints-এর মধ্যে current constraints enforce করে।

9. copyWith({double? minWidth, double? maxWidth, double? minHeight, double? maxHeight})
   - Selected constraints পরিবর্তন করে copy তৈরি করে।

10. normalize() → BoxConstraints
    - Invalid min/max relationship normalize করে।

11. widthConstraints() → BoxConstraints
    - Same width constraints রেখে height unbounded করে।

12. heightConstraints() → BoxConstraints
    - Same height constraints রেখে width unbounded করে।

📌 Factory constructors:

1. BoxConstraints.tight(Size size)
   - Exact width ও height নির্ধারণ করে।

2. BoxConstraints.tightFor({double? width, double? height})
   - নির্দিষ্ট dimensions tight করে; অন্য dimension unconstrained থাকে।

3. BoxConstraints.tightForFinite({double width = double.infinity, double height = double.infinity})
   - Finite dimension থাকলে tight করে।

4. BoxConstraints.loose(Size size)
   - Zero minimum এবং নির্দিষ্ট maximum size দেয়।

5. BoxConstraints.expand({double? width, double? height})
   - Available space expand করার constraints তৈরি করে।

6. BoxConstraints()
   - Default unbounded maximum constraints তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MediaQuery
   - View/window size ও system metrics দেয়।

2. BoxConstraints
   - Parent-child layout constraints represent করে।

3. ConstrainedBox
   - Child-এর constraints limit করে।

4. SizedBox
   - Fixed width/height constraints দেয়।

5. FractionallySizedBox
   - Parent constraints-এর fraction অনুযায়ী size নেয়।

6. LayoutBuilder
   - Parent constraints অনুযায়ী responsive child build করে।

7. SliverLayoutBuilder
   - Sliver constraints অনুযায়ী sliver child build করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Three responsive breakpoints

LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= 1000) {
      return const DesktopLayout();
    } else if (constraints.maxWidth >= 600) {
      return const TabletLayout();
    } else {
      return const MobileLayout();
    }
  },
);

📌 B. Check bounded width

LayoutBuilder(
  builder: (context, constraints) {
    if (!constraints.hasBoundedWidth) {
      return const Text('Width is unbounded');
    }

    return Text('Available width: ${constraints.maxWidth}');
  },
);

📌 C. Use constraints.biggest

LayoutBuilder(
  builder: (context, constraints) {
    final availableSize = constraints.biggest;
    return SizedBox(
      width: availableSize.width,
      height: availableSize.height,
      child: const ColoredBox(color: Colors.teal),
    );
  },
);

📌 D. Compare with MediaQuery
   - একই widget Scaffold body ও narrow Card-এর মধ্যে রাখো।
   - MediaQuery.sizeOf(context) এবং constraints.maxWidth compare করো।
   - Local parent constraints যে screen width থেকে আলাদা হতে পারে তা observe করো।

📌 E. Responsive row/column

LayoutBuilder(
  builder: (context, constraints) {
    final isWide = constraints.maxWidth >= 700;

    return Flex(
      direction: isWide ? Axis.horizontal : Axis.vertical,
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

- LayoutBuilder
- LayoutWidgetBuilder
- BoxConstraints
- MediaQuery
- ConstrainedBox
- SizedBox
- FractionallySizedBox
- Flex
- Expanded
- SliverLayoutBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Print constraints.maxWidth and maxHeight.
2. Create mobile, tablet and desktop breakpoints.
3. Change the parent width and observe the builder output.
4. Compare MediaQuery.sizeOf(context) with constraints.maxWidth.
5. Handle maxWidth == double.infinity.
6. Use constraints.biggest to size a child.
7. Create a responsive GridView with 2, 3 and 4 columns.
8. Create a responsive Row/Column layout.
9. Test LayoutBuilder inside a Card and inside Scaffold body.
10. Compare LayoutBuilder with SliverLayoutBuilder.

================================================================================
*/
