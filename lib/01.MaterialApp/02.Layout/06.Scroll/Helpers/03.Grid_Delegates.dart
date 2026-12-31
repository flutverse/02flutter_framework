import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridDelegatesPracticeApp());

class GridDelegatesPracticeApp extends StatelessWidget {
  const GridDelegatesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Grid Delegates Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'FixedCrossAxisCount – 3 columns',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                children: List.generate(
                  9,
                  (index) => Container(
                    color: Colors.teal.shade100,
                    alignment: Alignment.center,
                    child: Text('Item $index'),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'MaxCrossAxisExtent – maximum 120 pixels',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 120,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                children: List.generate(
                  9,
                  (index) => Container(
                    color: Colors.teal.shade100,
                    alignment: Alignment.center,
                    child: Text('Item $index'),
                  ),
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
🇧🇩 2. CLASS OVERVIEW – SLIVERGRIDDELEGATE
================================================================================

📌 SliverGridDelegate কী?
   - SliverGridDelegate হলো GridView/SliverGrid-এর grid layout strategy নির্ধারণের
     abstract class।
   - এটি child-এর সংখ্যা বা content নির্ধারণ করে না; প্রতিটি grid child কোথায় এবং
     কত size-এ বসবে তা নির্ধারণ করে।

📌 প্রধান implementations:
   1. SliverGridDelegateWithFixedCrossAxisCount
      - Cross axis-এ fixed সংখ্যক column/row তৈরি করে।

   2. SliverGridDelegateWithMaxCrossAxisExtent
      - Cross axis-এ প্রতিটি tile-এর maximum extent নির্ধারণ করে; count available
        space অনুযায়ী হিসাব হয়।

📌 Axis অনুযায়ী:
   - Vertical grid: cross axis horizontal; crossAxisCount হলো column সংখ্যা।
   - Horizontal grid: cross axis vertical; crossAxisCount হলো row সংখ্যা।

================================================================================
🇧🇩 3. DELEGATE PROPERTIES AND LAYOUT CONCEPTS
================================================================================

1. crossAxisCount
   - Cross axis-এ কতটি tile থাকবে তা নির্ধারণ করে।
   - FixedCrossAxisCount delegate-এ required।

2. maxCrossAxisExtent
   - Cross axis-এ একটি tile-এর maximum extent নির্ধারণ করে।
   - MaxCrossAxisExtent delegate-এ required।

3. mainAxisSpacing
   - Main axis বরাবর adjacent tile-এর মাঝে gap।
   - Vertical grid-এ row gap; horizontal grid-এ column gap।

4. crossAxisSpacing
   - Cross axis বরাবর adjacent tile-এর মাঝে gap।
   - Vertical grid-এ column gap; horizontal grid-এ row gap।

5. childAspectRatio
   - Child-এর cross-axis extent / main-axis extent ratio।
   - Vertical grid-এ সাধারণত width / height।
   - Horizontal grid-এ height / width।

6. mainAxisExtent
   - Non-null হলে child-এর main-axis extent নির্দিষ্ট করে।
   - Vertical grid-এ fixed item height; horizontal grid-এ fixed item width।
   - এটি childAspectRatio থেকে নির্ধারিত main-axis extent override করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRID DELEGATES
================================================================================

📌 A. SliverGridDelegateWithFixedCrossAxisCount

SliverGridDelegateWithFixedCrossAxisCount({
  required int crossAxisCount,
  double mainAxisSpacing = 0.0,
  double crossAxisSpacing = 0.0,
  double childAspectRatio = 1.0,
  double? mainAxisExtent,
})

1. crossAxisCount
   - Type: int
   - Required: Yes
   - Cross axis-এ tile সংখ্যা।
   - Positive integer হতে হবে।

2. mainAxisSpacing
   - Type: double
   - Default: 0.0
   - Main axis-এ tile gap।

3. crossAxisSpacing
   - Type: double
   - Default: 0.0
   - Cross axis-এ tile gap।

4. childAspectRatio
   - Type: double
   - Default: 1.0
   - Cross-axis extent / main-axis extent ratio।

5. mainAxisExtent
   - Type: double?
   - Default: null
   - Non-null হলে child-এর main-axis extent fixed করে।

📌 B. SliverGridDelegateWithMaxCrossAxisExtent

SliverGridDelegateWithMaxCrossAxisExtent({
  required double maxCrossAxisExtent,
  double mainAxisSpacing = 0.0,
  double crossAxisSpacing = 0.0,
  double childAspectRatio = 1.0,
  double? mainAxisExtent,
})

1. maxCrossAxisExtent
   - Type: double
   - Required: Yes
   - Cross axis-এ একটি tile-এর maximum extent।
   - Positive value হতে হবে।

2. mainAxisSpacing
   - Type: double
   - Default: 0.0
   - Main axis-এ tile gap।

3. crossAxisSpacing
   - Type: double
   - Default: 0.0
   - Cross axis-এ tile gap।

4. childAspectRatio
   - Type: double
   - Default: 1.0
   - Cross-axis extent / main-axis extent ratio।

5. mainAxisExtent
   - Type: double?
   - Default: null
   - Non-null হলে child-এর main-axis extent fixed করে।

================================================================================
🇧🇩 4.1 SLIVERGRIDDELEGATE – ABSTRACT API
================================================================================

SliverGridDelegate-এর relevant method:

1. getLayout(SliverConstraints constraints) → SliverGridLayout
   - Sliver constraints অনুযায়ী grid-এর layout strategy তৈরি করে।

2. shouldRelayout(covariant SliverGridDelegate oldDelegate) → bool
   - নতুন delegate layout বদলাবে কি না নির্ধারণ করে।

📌 Custom grid layout তৈরি করতে SliverGridDelegate subclass করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. GridView
   - Scrollable grid widget; gridDelegate দিয়ে layout strategy নেয়।

2. SliverGrid
   - CustomScrollView-এর মধ্যে grid sliver তৈরি করে।

3. SliverGridLayout
   - Grid child-এর geometry ও scroll offset calculation নির্ধারণ করে।

4. SliverGridGeometry
   - Grid child-এর main/cross axis offset ও extent ধারণ করে।

5. SliverConstraints
   - Sliver-এর layout constraints সরবরাহ করে।

6. SliverChildBuilderDelegate
   - Builder-based sliver child creation পরিচালনা করে।

7. CustomScrollView
   - SliverGrid-সহ একাধিক sliver এক scrollable viewport-এ সাজায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed number of columns

GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  itemCount: 30,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Item $index')));
  },
);

📌 B. Responsive maximum tile width

GridView.builder(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 180,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  itemCount: 30,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Item $index')));
  },
);

📌 C. Fixed item height in vertical grid

GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: 140,
  ),
  itemCount: 20,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Item $index')));
  },
);

📌 D. Horizontal grid

SizedBox(
  height: 300,
  child: GridView.builder(
    scrollDirection: Axis.horizontal,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
    ),
    itemCount: 20,
    itemBuilder: (context, index) {
      return Card(child: Center(child: Text('Item $index')));
    },
  ),
);

📌 E. CustomScrollView with SliverGrid

CustomScrollView(
  slivers: [
    SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('$index'))),
        childCount: 20,
      ),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverGridDelegate
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGridDelegateWithMaxCrossAxisExtent
- SliverGridLayout
- SliverGridGeometry
- SliverConstraints
- GridView
- SliverGrid
- SliverChildBuilderDelegate
- CustomScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a fixed 3-column GridView.
2. Change crossAxisCount to 2 and 4.
3. Create a responsive grid with maxCrossAxisExtent.
4. Compare mainAxisSpacing and crossAxisSpacing.
5. Change childAspectRatio and observe tile dimensions.
6. Set mainAxisExtent and compare it with childAspectRatio.
7. Create a horizontal GridView and interpret crossAxisCount.
8. Use GridView.builder for a large list.
9. Place SliverGrid inside CustomScrollView.
10. Create a custom SliverGridDelegate and implement shouldRelayout().

================================================================================
*/
