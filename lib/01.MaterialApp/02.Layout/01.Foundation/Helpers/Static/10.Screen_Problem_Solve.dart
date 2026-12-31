import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE – RESPONSIVE SCREEN PATTERN
================================================================================
*/

void main() => runApp(const ScreenProblemSolveApp());

class ScreenProblemSolveApp extends StatelessWidget {
  const ScreenProblemSolveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Screen Problem Solve')),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  constraints.maxWidth >= 600 ? 24.0 : 16.0;

              return SingleChildScrollView(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Padding(
                      padding: EdgeInsets.all(horizontalPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Responsive Screen',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'This page adapts to narrow and wide screens and '
                            'can scroll when its content is taller than the viewport.',
                          ),
                          const SizedBox(height: 20),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Screen layout checklist',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text('SafeArea protects content from system insets.'),
                                  const Text('LayoutBuilder reads available constraints.'),
                                  const Text('ConstrainedBox limits maximum content width.'),
                                  const Text('SingleChildScrollView handles vertical overflow.'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          for (var index = 1; index <= 12; index++)
                            Card(
                              child: ListTile(
                                leading: CircleAvatar(child: Text('$index')),
                                title: Text('Content item $index'),
                                subtitle: const Text('Scrollable responsive content'),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. PROBLEM BREAKDOWN
================================================================================

📌 এই screen pattern যে সমস্যাগুলো সমাধান করে:
   1. Notch ও system UI-এর নিচে content চলে যাওয়া।
   2. ছোট screen-এ content-এর height বেশি হলে overflow হওয়া।
   3. বড় screen-এ content অতিরিক্ত চওড়া হয়ে যাওয়া।
   4. Screen width অনুযায়ী padding সামঞ্জস্য করা।

📌 Widget hierarchy:
   MaterialApp
     → Scaffold
       → SafeArea
         → LayoutBuilder
           → SingleChildScrollView
             → Align
               → ConstrainedBox
                 → Padding
                   → Column

================================================================================
🇧🇩 3. LAYOUT STRATEGY
================================================================================

1. SafeArea
   - Device safe insets-এর ভেতরে content রাখে।

2. LayoutBuilder
   - Parent থেকে পাওয়া maxWidth পড়ে responsive decision নেয়।

3. SingleChildScrollView
   - Content viewport-এর height ছাড়ালে vertical scrolling দেয়।

4. Align
   - Wide screen-এ content area-কে top-center-এ রাখে।

5. ConstrainedBox
   - Content-এর maximum width 640 logical pixels-এ সীমাবদ্ধ করে।

6. Padding
   - Screen width অনুযায়ী inner spacing দেয়।

7. Column
   - Page content vertical sequence-এ সাজায়।

📌 Important:
   - SingleChildScrollView-এর vertical direction-এ child unbounded height পায়।
   - তাই Column-এর mainAxisSize.min ব্যবহার উপযোগী হতে পারে, বিশেষত content
     নিজের height অনুযায়ী রাখতে চাইলে।
   - এই example-এ Column-এর default mainAxisSize.max; unbounded main-axis-এ
     এটি max constraint না পেয়ে child content অনুযায়ী size নেয়।

================================================================================
🇧🇩 4. RESPONSIVE VALUE AND CONSTRAINT REFERENCE
================================================================================

1. LayoutBuilder
   - LayoutBuilder.builder callback-এর constraints parameter হলো BoxConstraints।

2. BoxConstraints.maxWidth
   - Parent-এর maximum available width।

3. ConstrainedBox.constraints
   - Content-এর maximum width সীমিত করে।

4. EdgeInsets.all(double value)
   - Responsive padding তৈরি করে।

5. SingleChildScrollView.scrollDirection
   - Default Axis.vertical।

6. Alignment.topCenter
   - Content-কে horizontal center এবং top edge-এ রাখে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SafeArea
   - System safe inset অনুযায়ী content padding দেয়।

2. LayoutBuilder
   - Parent constraints অনুযায়ী layout তৈরি করে।

3. MediaQuery
   - Screen size, padding, viewInsets এবং viewPadding সরবরাহ করে।

4. SingleChildScrollView
   - একটি child subtree-কে scrollable করে।

5. ConstrainedBox
   - Child-এর min/max constraints নির্ধারণ করে।

6. Align
   - Child-এর position নির্ধারণ করে।

7. Wrap
   - Available width অনুযায়ী children পরের line-এ wrap করে।

8. CustomScrollView
   - বড় বা complex scrolling layout-এর জন্য sliver-based alternative।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Responsive padding

LayoutBuilder(
  builder: (context, constraints) {
    final padding = constraints.maxWidth >= 600 ? 24.0 : 12.0;

    return Padding(
      padding: EdgeInsets.all(padding),
      child: const Text('Responsive padding'),
    );
  },
);

📌 B. Maximum content width

Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 640),
    child: const Text('Centered, width-limited content'),
  ),
);

📌 C. Scrollable content

SingleChildScrollView(
  child: Column(
    children: List.generate(
      20,
      (index) => ListTile(title: Text('Item $index')),
    ),
  ),
);

📌 D. Responsive wrapping

Wrap(
  spacing: 12,
  runSpacing: 12,
  children: const [
    Chip(label: Text('One')),
    Chip(label: Text('Two')),
    Chip(label: Text('Three')),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SafeArea
- LayoutBuilder
- BoxConstraints
- MediaQuery
- SingleChildScrollView
- ConstrainedBox
- Align
- Padding
- Column
- Wrap
- CustomScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a narrow screen and a wide screen.
2. Change the maximum content width from 640 to 480.
3. Change the responsive padding breakpoint.
4. Remove SafeArea and compare system inset behavior.
5. Remove SingleChildScrollView and observe vertical overflow.
6. Replace Column items with Wrap and compare responsive behavior.
7. Use MediaQuery.sizeOf(context) and compare it with LayoutBuilder constraints.
8. Create a responsive page with a header, content cards and a footer.

================================================================================
*/
