import 'package:material_ui/material_ui.dart';

void main() => runApp(const TabNavigatorLessonApp());

class TabNavigatorLessonApp extends StatelessWidget {
  const TabNavigatorLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const TabNavigatorShellPage(),
      );
}

class TabNavigatorShellPage extends StatelessWidget {
  const TabNavigatorShellPage({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Independent Tab Navigators'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home_outlined), text: 'Home'),
                Tab(icon: Icon(Icons.settings_outlined), text: 'Settings'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              KeepAliveTabNavigator(title: 'Home'),
              KeepAliveTabNavigator(title: 'Settings'),
            ],
          ),
        ),
      );
}

class KeepAliveTabNavigator extends StatefulWidget {
  const KeepAliveTabNavigator({super.key, required this.title});

  final String title;

  @override
  State<KeepAliveTabNavigator> createState() =>
      _KeepAliveTabNavigatorState();
}

class _KeepAliveTabNavigatorState extends State<KeepAliveTabNavigator>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  Route<void> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/details':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => TabDetailsPage(title: widget.title),
        );
      case '/':
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => TabHomePage(title: widget.title),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: _onGenerateRoute,
    );
  }
}

class TabHomePage extends StatelessWidget {
  const TabHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pushNamed('/details'),
            child: Text('Open $title details'),
          ),
        ),
      );
}

class TabDetailsPage extends StatelessWidget {
  const TabDetailsPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('$title details')),
        body: Center(
          child: FilledButton.tonal(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Pop this tab route'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
TabBarView-এর প্রতিটি tab-এর ভিতরে আলাদা Navigator আছে। Home tab-এ details push
করার পর Settings tab-এ গেলে এবং আবার Home-এ ফিরলে Home-এর nested route history
preserve থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. DefaultTabController দুইটি tab-এর selection state manage করে।
2. TabBar tab header দেখায়।
3. TabBarView selected tab-এর content দেখায়।
4. প্রতিটি KeepAliveTabNavigator নিজস্ব Navigator stack তৈরি করে।
5. AutomaticKeepAliveClientMixin tab switch-এর সময় nested Navigator State preserve করে।
6. Navigator.of(context) tab-এর nearest nested Navigator-এ push/pop করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – TAB NAVIGATION WITH NESTED NAVIGATORS
================================================================================
শুধু TabBar/TabBarView page বদলায়; এটি নিজে আলাদা navigation history দেয় না।
প্রতিটি tab-এর independent route stack দরকার হলে tab content-এর ভিতরে পৃথক
Navigator ব্যবহার করা যায়। Tab switch হলেও stack preserve করতে keep-alive বা
IndexedStack-এর মতো state-preserving strategy দরকার।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DefaultTabController({
  Key? key,
  required int length,
  int initialIndex = 0,
  Duration? animationDuration,
  required Widget child,
})

TabBar:
- tabs → List<Widget>: tab headers।
- controller → TabController?: selection controller; DefaultTabController থাকলে optional।
- onTap → ValueChanged<int>?: tab tap callback।

TabBarView:
- children → List<Widget>: tab content pages।
- controller → TabController?: page/tab sync controller।
- physics → ScrollPhysics?: swipe behavior।

AutomaticKeepAliveClientMixin:
- wantKeepAlive → bool: State keep alive থাকবে কি না।
- updateKeepAlive() → void: wantKeepAlive পরিবর্তিত হলে notify করে।

Navigator:
- initialRoute → String?: nested stack initial route।
- onGenerateRoute → RouteFactory?: route factory।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TabController: tab selection ও animation state।
- DefaultTabController: inherited TabController provider।
- TabBar: tab selector UI।
- TabBarView: swipeable tab content।
- Navigator: independent route stack।
- NavigatorState: nested stack operations।
- AutomaticKeepAliveClientMixin: tab State preserve।
- IndexedStack: সব child State mounted রেখে একটি visible করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- Home tab-এ একাধিক nested route push করো।
- Settings tab-এর নিজস্ব route history তৈরি করো।
- AutomaticKeepAliveClientMixin বাদ দিয়ে lifecycle compare করো।
- TabController দিয়ে programmatically tab change করো।
- BottomNavigationBar/NavigationBar-এর সঙ্গে একই nested Navigator pattern ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- DefaultTabController
- TabController
- TabBar
- Tab
- TabBarView
- Navigator
- NavigatorState
- AutomaticKeepAliveClientMixin
- IndexedStack

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Home tab-এ Profile route যোগ করো।
2. Settings tab-এ Preferences route যোগ করো।
3. দুই tab-এর history independent রাখো।
4. Tab switch-এর পর current nested route preserve হচ্ছে কি না পরীক্ষা করো।
================================================================================
*/
