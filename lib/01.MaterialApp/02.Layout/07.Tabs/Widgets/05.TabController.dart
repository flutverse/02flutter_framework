import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TabControllerIntegrationApp());

class TabControllerIntegrationApp extends StatelessWidget {
  const TabControllerIntegrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TabControllerIntegrationPage(),
    );
  }
}

class TabControllerIntegrationPage extends StatefulWidget {
  const TabControllerIntegrationPage({super.key});

  @override
  State<TabControllerIntegrationPage> createState() =>
      _TabControllerIntegrationPageState();
}

class _TabControllerIntegrationPageState
    extends State<TabControllerIntegrationPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      initialIndex: 0,
      animationDuration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TabController Integration'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'One'),
            Tab(text: 'Two'),
            Tab(text: 'Three'),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                Center(child: Text('First page')),
                Center(child: Text('Second page')),
                Center(child: Text('Third page')),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _tabController,
            builder: (context, child) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text('Current tab: ${_tabController.index + 1}'),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () => _tabController.animateTo(0),
                          child: const Text('Tab 1'),
                        ),
                        ElevatedButton(
                          onPressed: () => _tabController.animateTo(1),
                          child: const Text('Tab 2'),
                        ),
                        ElevatedButton(
                          onPressed: () => _tabController.animateTo(2),
                          child: const Text('Tab 3'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. StatefulWidget-এর State class-এ SingleTickerProviderStateMixin যুক্ত করা হয়েছে।
2. initState() method-এ TabController তৈরি করা হয়েছে।
3. TabController length: 3 হওয়ায় TabBar ও TabBarView-তে তিনটি child রাখা হয়েছে।
4. TabBar.controller ও TabBarView.controller-তে একই controller দেওয়া হয়েছে।
5. AnimatedBuilder controller-এর notification শুনে current tab index update করে।
6. Button-এর animateTo(index) method programmatically tab change করে।
7. dispose() method-এ controller dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – EXPLICIT TABCONTROLLER INTEGRATION
================================================================================

📌 এই integration-এর কাজ:
   - DefaultTabController ব্যবহার না করে নিজে TabController তৈরি ও manage করা।
   - TabBar এবং TabBarView-কে একই controller-এর সঙ্গে connect করা।
   - Button বা অন্য event থেকে selected tab programmatically change করা।

📌 Widget relationship:
   StatefulWidget
     ├── TabBar(controller: _tabController)
     └── TabBarView(controller: _tabController)

📌 গুরুত্বপূর্ণ নিয়ম:
   1. TabController.length, TabBar.tabs ও TabBarView.children count match করতে হবে।
   2. TabController তৈরির জন্য TickerProvider প্রয়োজন।
   3. SingleTickerProviderStateMixin একটি ticker-এর জন্য উপযোগী।
   4. Controller State-এর initState() ও dispose() lifecycle-এ manage করতে হবে।
   5. একই controller TabBar ও TabBarView-তে দিতে হবে।
   6. AnimatedBuilder দিয়ে controller change শুনে UI update করা যায়।

📌 শেখার লক্ষ্য:
   - Explicit controller integration তৈরি করা।
   - Controller lifecycle সঠিকভাবে পরিচালনা করা।
   - Programmatic tab navigation করা।
   - Controller notification অনুযায়ী UI update করা।

================================================================================
🇧🇩 4. INTEGRATION CONFIGURATION
================================================================================

📌 TabController constructor-এ ব্যবহৃত values:

1. length: 3
   - মোট tab/page সংখ্যা।

2. initialIndex: 0
   - প্রথম selected tab।

3. animationDuration: Duration(milliseconds: 300)
   - Tab transition duration।

4. vsync: this
   - State class-এর TickerProvider।

📌 TabBar configuration:

1. controller
   - Explicit TabController instance।

2. tabs
   - Tab widgets-এর list।

📌 TabBarView configuration:

1. controller
   - TabBar-এর একই TabController।

2. children
   - প্রতিটি tab-এর matching page widget।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TabController
   - Tab selection ও animation state পরিচালনা করে।
   - বিস্তারিত constructor/properties/methods: Helpers/01.TabController.dart।

2. TabBar
   - Tab navigation controls দেখায়।

3. TabBarView
   - Selected tab-এর page content দেখায়।

4. DefaultTabController
   - Explicit controller না লিখে inherited controller সরবরাহ করে।

5. SingleTickerProviderStateMixin
   - State class-কে ticker provider করে।

6. TickerProviderStateMixin
   - একাধিক ticker প্রয়োজন হলে ব্যবহার করা যায়।

7. AnimatedBuilder
   - Listenable/controller notification অনুযায়ী subtree rebuild করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Move to a specific tab

_tabController.animateTo(
  2,
  duration: const Duration(milliseconds: 400),
  curve: Curves.easeInOut,
);

📌 B. Read current index

final currentIndex = _tabController.index;

📌 C. Read previous index

final previousIndex = _tabController.previousIndex;

📌 D. Detect tab transition

final isChanging = _tabController.indexIsChanging;

📌 E. Use a custom TabBarView physics

TabBarView(
  controller: _tabController,
  physics: const NeverScrollableScrollPhysics(),
  children: const [
    PageOne(),
    PageTwo(),
    PageThree(),
  ],
);

📌 F. Use DefaultTabController instead
   - Small/simple tab layout-এ DefaultTabController ব্যবহার করা যায়।
   - Explicit controller দরকার হলে এই file-এর main example অনুসরণ করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TabController
- TabBar
- TabBarView
- DefaultTabController
- SingleTickerProviderStateMixin
- TickerProviderStateMixin
- AnimatedBuilder
- Animation
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create three tabs using an explicit TabController.
2. Change initialIndex to 1.
3. Add Previous and Next buttons.
4. Display current index using AnimatedBuilder.
5. Display previousIndex.
6. Change animationDuration.
7. Disable swipe using NeverScrollableScrollPhysics.
8. Compare explicit TabController with DefaultTabController.
9. Dispose the controller and verify lifecycle behavior.
10. Build a tabbed settings screen with programmatic navigation.

================================================================================
*/
