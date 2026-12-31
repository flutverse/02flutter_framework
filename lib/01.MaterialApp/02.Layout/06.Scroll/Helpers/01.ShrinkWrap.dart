import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShrinkWrapPracticeApp());

class ShrinkWrapPracticeApp extends StatelessWidget {
  const ShrinkWrapPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('shrinkWrap Practice')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Header content',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              const Text(
                'The ListView below sizes itself to its content. '
                'The outer SingleChildScrollView handles page scrolling.',
              ),
              const SizedBox(height: 12),
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  ListTile(title: Text('Item 1')),
                  ListTile(title: Text('Item 2')),
                  ListTile(title: Text('Item 3')),
                  ListTile(title: Text('Item 4')),
                ],
              ),
              const Divider(),
              const Text('Footer content'),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. PROPERTY OVERVIEW – SHRINKWRAP
================================================================================

📌 shrinkWrap কী?
   - shrinkWrap হলো ScrollView-এর bool property।
   - এটি scrollable viewport main axis-এ নিজের size কীভাবে নির্ধারণ করবে তা নিয়ন্ত্রণ করে।
   - true হলে viewport তার scroll content-এর extent অনুযায়ী shrink-wrap হয়।
   - false হলে viewport parent-এর available main-axis space ব্যবহার করার চেষ্টা করে।

📌 যেসব widget-এ property আছে:
   - ListView
   - GridView
   - CustomScrollView

📌 যেটিতে property নেই:
   - SingleChildScrollView-এর shrinkWrap parameter নেই; এটি একটি single child
     scrollable করে এবং নিজের layout behavior আলাদাভাবে নির্ধারণ করে।

📌 Default:
   - shrinkWrap: false

================================================================================
🇧🇩 3. LAYOUT BEHAVIOR AND CONSTRAINTS
================================================================================

1. shrinkWrap: false
   - Default behavior।
   - Parent-এর finite main-axis constraints থাকলে viewport সেই available space নেয়।
   - Expanded-এর মধ্যে ListView/GridView ব্যবহার করার সাধারণ pattern।

2. shrinkWrap: true
   - Scrollable viewport-এর main-axis size content extent অনুযায়ী নির্ধারিত হয়।
   - Column বা অন্য unbounded main-axis context-এ ছোট scrollable content embed করতে
     কাজে লাগে।
   - Nested page scroll-এ inner scrollable-এর physics NeverScrollableScrollPhysics
     করা হলে outer scrollable পুরো content scroll করতে পারে।

📌 Important:
   - shrinkWrap: true মানেই সব item সবসময় eager build হবে—এমন সরল নিয়ম নয়।
   - তবে viewport-এর size content অনুযায়ী হিসাব করতে হয়; এতে layout work ও
     performance cost বাড়তে পারে, বিশেষ করে বড়/dynamic list-এ।
   - Large list-এর জন্য সাধারণত bounded viewport ও shrinkWrap: false ভালো।
   - Column-এর মধ্যে ListView রাখলে Expanded/Flexible দিয়ে finite height দিলে
     সাধারণত shrinkWrap: false-ই যথেষ্ট।
   - shrinkWrap unbounded constraint-এর সব layout problem সমাধান করে না; nested
     scroll behavior বুঝে physics ও parent constraints ঠিক করতে হয়।

📌 শেখার লক্ষ্য:
   - shrinkWrap true/false-এর পার্থক্য বোঝা।
   - Scrollable viewport-এর main-axis size বোঝা।
   - Column-এর মধ্যে ListView embed করার সঠিক pattern শেখা।
   - Performance trade-off বুঝে property নির্বাচন করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHRINKWRAP
================================================================================

📌 Property:

bool shrinkWrap = false

1. Type
   - bool

2. Default
   - false

3. true
   - Scrollable viewport content extent অনুযায়ী main-axis size নির্ধারণ করে।

4. false
   - Parent-এর available main-axis space ব্যবহার করে viewport size নির্ধারণ করে।

📌 এটি constructor parameter হিসেবে পাওয়া যায়:
   - ListView(...)
   - GridView(...)
   - CustomScrollView(...)

📌 Note:
   - SingleChildScrollView(...) constructor-এ shrinkWrap parameter নেই।

================================================================================
🇧🇩 4.1 SCROLLPHYSICS – RELATED CONFIGURATION
================================================================================

NeverScrollableScrollPhysics()

📌 কাজ:
   - Scrollable widget-এর user-driven scrolling বন্ধ করে।
   - Nested layout-এ inner ListView/GridView content-এর height অনুযায়ী বড় হবে,
     আর outer scrollable scroll করবে—এমন pattern-এ ব্যবহার করা যায়।

📌 এটি shrinkWrap-এর বিকল্প নয়:
   - shrinkWrap viewport-এর size নির্ধারণ করে।
   - ScrollPhysics user scroll behavior নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ScrollView
   - ListView, GridView ও CustomScrollView-এর common scroll view base class।

2. ListView
   - Linear scrollable list তৈরি করে।

3. GridView
   - Grid-based scrollable content তৈরি করে।

4. CustomScrollView
   - Sliver-based scrollable layout তৈরি করে।

5. SingleChildScrollView
   - একটি child subtree scroll করে; shrinkWrap parameter নেই।

6. Expanded / Flexible
   - Flex layout-এর মধ্যে scrollable-কে finite main-axis space দেয়।

7. ScrollPhysics
   - User scroll behavior ও scroll interaction নিয়ন্ত্রণ করে।

8. NestedScrollView
   - Coordinated nested scrolling layout তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. ListView inside Column – shrinkWrap true

Column(
  children: [
    const Text('Header'),
    ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        ListTile(title: Text('One')),
        ListTile(title: Text('Two')),
      ],
    ),
    const Text('Footer'),
  ],
);

📌 B. Regular scrolling ListView – shrinkWrap false

Column(
  children: [
    const Text('Header'),
    Expanded(
      child: ListView.builder(
        itemCount: 100,
        itemBuilder: (context, index) {
          return ListTile(title: Text('Item $index'));
        },
      ),
    ),
  ],
);

📌 C. GridView inside a scrollable page

SingleChildScrollView(
  child: Column(
    children: [
      const Text('Grid section'),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Card(child: Center(child: Text('Item $index')));
        },
      ),
    ],
  ),
);

📌 D. CustomScrollView shrinkWrap

CustomScrollView(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  slivers: [
    SliverList(
      delegate: SliverChildListDelegate(
        const [
          ListTile(title: Text('One')),
          ListTile(title: Text('Two')),
        ],
      ),
    ),
  ],
);

📌 E. Compare the two properties

// shrinkWrap controls viewport sizing.
shrinkWrap: true,

// physics controls scrolling interaction.
physics: const NeverScrollableScrollPhysics(),

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ScrollView
- ListView
- GridView
- CustomScrollView
- SingleChildScrollView
- ScrollPhysics
- NeverScrollableScrollPhysics
- Expanded
- Flexible
- NestedScrollView
- SliverList
- SliverGrid

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place a short ListView inside a Column using shrinkWrap: true.
2. Add NeverScrollableScrollPhysics and let the outer page scroll.
3. Remove shrinkWrap and observe the unbounded-height layout issue.
4. Give ListView finite height with Expanded and use shrinkWrap: false.
5. Compare shrinkWrap true and false with GridView.
6. Use shrinkWrap with CustomScrollView.
7. Compare shrinkWrap with NeverScrollableScrollPhysics; explain their different jobs.
8. Test a large list and observe layout performance.
9. Use NestedScrollView when coordinated nested scrolling is required.

================================================================================
*/
