import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TabPracticeApp());

class TabPracticeApp extends StatelessWidget {
  const TabPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Tab Widget Practice'),
            bottom: const TabBar(
              tabs: [
                Tab(
                  text: 'Home',
                  icon: Icon(Icons.home),
                  iconMargin: EdgeInsets.only(bottom: 8),
                  height: 64,
                ),
                Tab(
                  text: 'Profile',
                  icon: Icon(Icons.person),
                ),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              Center(child: Text('Home Tab')),
              Center(child: Text('Profile Tab')),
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

1. DefaultTabController length: 2 দুটি tab-এর controller সরবরাহ করে।
2. Scaffold-এর AppBar.bottom-এ TabBar রাখা হয়েছে।
3. TabBar.tabs list-এ দুটি Tab widget রয়েছে।
4. প্রথম Tab-এ text, icon, iconMargin ও height দেওয়া হয়েছে।
5. দ্বিতীয় Tab-এ text ও icon দেওয়া হয়েছে।
6. TabBarView-এর children list-এ একই সংখ্যক page রয়েছে।
7. Tab নিজে selected state পরিচালনা করে না; TabController/DefaultTabController
   selection ও animation পরিচালনা করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TAB
================================================================================

📌 Tab-এর কাজ:
   - TabBar-এর একটি tab item-এর label ও icon content নির্ধারণ করে।
   - Tab সাধারণত text, icon অথবা custom child দেখায়।
   - Tab নিজে navigation বা selected state পরিচালনা করে না।

📌 Widget type:
   - Tab একটি StatelessWidget।
   - এটি TabBar.tabs list-এর মধ্যে ব্যবহার হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. text optional।
   2. icon optional।
   3. child optional; custom content দিতে ব্যবহার হয়।
   4. child দেওয়া হলে text ও icon-এর বদলে child render হয়।
   5. iconMargin default EdgeInsets.only(bottom: 8.0)।
   6. height default null; TabBar/theme-এর layout constraints default height নির্ধারণ করে।
   7. TabBar.tabs ও TabBarView.children-এর সংখ্যা TabController.length-এর সঙ্গে
      match করতে হবে।

📌 শেখার লক্ষ্য:
   - Tab-এর text ও icon configuration বোঝা।
   - Custom tab child তৈরি করা।
   - Tab এবং TabBar-এর দায়িত্ব আলাদা করা।
   - TabController-এর সঙ্গে Tab-এর সম্পর্ক বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TAB
================================================================================

const Tab({
  Key? key,
  String? text,
  Widget? icon,
  EdgeInsetsGeometry iconMargin = const EdgeInsets.only(bottom: 8.0),
  double? height,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. text
   - Type: String?
   - Default: null
   - Tab-এর label text।

3. icon
   - Type: Widget?
   - Default: null
   - Tab-এর icon widget।

4. iconMargin
   - Type: EdgeInsetsGeometry
   - Default: EdgeInsets.only(bottom: 8.0)
   - Icon ও text-এর মাঝখানের margin।

5. height
   - Type: double?
   - Default: null
   - Tab-এর height override করে।
   - null হলে TabBar-এর layout/theme constraints অনুযায়ী height নির্ধারিত হয়।

6. child
   - Type: Widget?
   - Default: null
   - text ও icon-এর পরিবর্তে custom tab content।

================================================================================
🇧🇩 4.1 TAB CONTENT CONFIGURATION
================================================================================

1. Text-only Tab

const Tab(text: 'Home')

2. Icon-only Tab

const Tab(icon: Icon(Icons.home))

3. Icon + Text Tab

const Tab(
  icon: Icon(Icons.home),
  text: 'Home',
)

4. Custom child Tab

const Tab(
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.home),
      SizedBox(width: 8),
      Text('Home'),
    ],
  ),
)

📌 child ব্যবহার করলে text/icon-এর পরিবর্তে custom widget render হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TabBar
   - Tab widgets-কে horizontal বা scrollable tab strip-এ সাজায়।

2. TabBarView
   - Selected tab অনুযায়ী page content দেখায়।

3. TabController
   - Selected tab index ও animation state পরিচালনা করে।

4. DefaultTabController
   - Descendant TabBar ও TabBarView-কে inherited controller দেয়।

5. TabBarTheme
   - TabBar-এর common visual style নির্ধারণ করে।

6. TabBarThemeData
   - TabBar theme configuration ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Text-only tab

const Tab(text: 'Study')

📌 B. Icon-only tab

const Tab(icon: Icon(Icons.school))

📌 C. Icon and text

const Tab(
  icon: Icon(Icons.science),
  text: 'Diagnosis',
)

📌 D. Custom tab content

const Tab(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.person),
      Text('Profile'),
    ],
  ),
)

📌 E. Custom icon margin

const Tab(
  icon: Icon(Icons.home),
  text: 'Home',
  iconMargin: EdgeInsets.only(bottom: 12),
)

📌 F. Custom height

const Tab(
  text: 'Custom height',
  height: 64,
)

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Tab
- TabBar
- TabBarView
- TabController
- DefaultTabController
- TabBarTheme
- TabBarThemeData
- Icon
- Text

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a text-only Tab.
2. Create an icon-only Tab.
3. Combine icon and text.
4. Change iconMargin and observe the layout.
5. Set a custom height.
6. Replace text/icon with a custom child.
7. Create three tabs inside TabBar.
8. Match TabBar.tabs and TabBarView.children counts.
9. Compare Tab content with TabBar styling properties.

================================================================================
*/
