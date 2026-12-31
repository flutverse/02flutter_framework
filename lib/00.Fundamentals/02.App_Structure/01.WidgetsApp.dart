import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    WidgetsApp

উদ্দেশ্য:
    Flutter-এর একটি সাধারণ WidgetsApp তৈরি করা।
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: Colors.teal,
      builder: (context, child) {
        return  Center(child: Text('My first WidgetsApp'));
        
      },
    );
  }
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

1. import 'package:material_ui/material_ui.dart';

   - Flutter-এর Material library import করা হয়েছে।
   - WidgetsApp, StatelessWidget, Widget, BuildContext এবং অন্যান্য API
     ব্যবহার করার জন্য এটি প্রয়োজন।

2. void main()

   - Dart program-এর entry point।
   - Flutter application এখান থেকে শুরু হয়।

3. runApp(const MyApp());

   - MyApp widget-কে Flutter-এর root widget হিসেবে চালু করে।

4. class MyApp extends StatelessWidget

   - MyApp একটি StatelessWidget।
   - এটি নিজে কোনো পরিবর্তনশীল UI state পরিচালনা করে না।

5. Widget build(BuildContext context)

   - MyApp-এর UI তৈরি করে।
   - build() একটি Widget return করে।

6. WidgetsApp(...)

   - Flutter application-এর low-level root widget।
   - Navigation, localization এবং অন্যান্য মৌলিক application সুবিধা
     configure করতে ব্যবহার করা হয়।

7. color: Colors.teal

   - অ্যাপের primary color নির্ধারণ করে।
   - এটি screen background color নয়।

8. builder: (context, child)

   - application-এর Navigator child-কে গ্রহণ করে।
   - এখানে child ব্যবহার না করে সরাসরি নিজের UI return করা হয়েছে।

9. Directionality(...)

   - Text-এর reading direction নির্ধারণ করে।
   - এখানে TextDirection.ltr ব্যবহার করা হয়েছে।

10. Center(...)

    - child widget-কে নিজের available জায়গার মাঝখানে রাখে।

11. Text(...)

    - স্ক্রিনে একটি Text widget প্রদর্শন করে।


================================================================================
🇧🇩 03. LEARNING TOPIC: WIDGETSAPP
================================================================================

📌 WidgetsApp কী?

   - WidgetsApp হলো Flutter-এর একটি low-level application root widget।
   - এটি Material Design বা Cupertino Design-এর নির্দিষ্ট UI style
     সরাসরি সরবরাহ করে না।
   - Application-এর মৌলিক infrastructure এবং configuration পরিচালনা করে।

📌 WidgetsApp-এর প্রধান কাজ:

   1. Application-এর root হিসেবে কাজ করা।
   2. Navigator এবং route configuration পরিচালনা করা।
   3. Localization configuration সরবরাহ করা।
   4. Supported locale নির্ধারণ করা।
   5. Application title নির্ধারণ করা।
   6. Application-level builder সরবরাহ করা।
   7. Keyboard shortcuts এবং actions configure করা।
   8. Debugging ও restoration-এর কিছু সুবিধা configure করা।

📌 WidgetsApp-এর সাথে অন্য App Widget-এর সম্পর্ক:

   WidgetsApp
       ├── MaterialApp
       └── CupertinoApp

   - MaterialApp হলো Material Design ভিত্তিক application widget।
   - CupertinoApp হলো iOS-style application widget।
   - উভয় widget-ই WidgetsApp-এর infrastructure ব্যবহার করে।

📌 WidgetsApp বনাম MaterialApp:

   WidgetsApp:
       - Low-level application configuration।
       - নিজে Material Design component সরবরাহ করে না।
       - প্রয়োজন অনুযায়ী widget ও navigation configure করতে হয়।

   MaterialApp:
       - Material Design ভিত্তিক application setup।
       - ThemeData, Scaffold, Material component ইত্যাদির সুবিধা দেয়।

📌 WidgetsApp-এর color:

   - color হলো application-এর primary color।
   - এটি screen-এর background color নয়।
   - Android task switcher-এ application-এর color হিসেবে ব্যবহৃত হয়।

📌 WidgetsApp-এর builder:

   - Type: TransitionBuilder?
   - দুটি parameter গ্রহণ করে:
       1. BuildContext context
       2. Widget? child
   - একটি Widget return করে।
   - child সাধারণত Navigator-এর UI ধারণ করতে পারে।
   - child বাদ দিলে route-based UI প্রদর্শিত নাও হতে পারে।

📌 গুরুত্বপূর্ণ বিষয়:

   - builder ব্যবহার না করলে WidgetsApp-এর নিজস্ব navigation structure
     ব্যবহার করা যায়।
   - builder ব্যবহার করলে child-কে প্রয়োজন অনুযায়ী wrapper widget-এর
     মধ্যে রাখতে হয়।
   - builder থেকে সরাসরি অন্য Widget return করলে Navigator-এর child
     প্রদর্শিত হবে না, যদি সেটিকে ব্যবহার না করা হয়।
   - WidgetsApp নিজে MaterialApp-এর মতো Material theme সরবরাহ করে না।

📌 শেখার লক্ষ্য:

   - WidgetsApp-এর কাজ বোঝা।
   - MaterialApp ও CupertinoApp-এর সাথে সম্পর্ক বোঝা।
   - builder এবং child-এর ভূমিকা বোঝা।
   - Navigation ও localization configuration সম্পর্কে ধারণা পাওয়া।


================================================================================
🇧🇩 04. MAIN API REFERENCE: WIDGETSAPP
================================================================================

📌 WidgetsApp Constructor-এর গুরুত্বপূর্ণ Properties:

WidgetsApp(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. navigatorKey
  // Type: GlobalKey<NavigatorState>?
  // Default: null
  navigatorKey: null,

  // 3. home
  // Type: Widget?
  // Default: null
  home: null,

  // 4. routes
  // Type: Map<String, WidgetBuilder>
  // Default: const <String, WidgetBuilder>{}
  routes: const <String, WidgetBuilder>{},

  // 5. initialRoute
  // Type: String?
  // Default: null
  initialRoute: null,

  // 6. onGenerateRoute
  // Type: RouteFactory?
  // Default: null
  onGenerateRoute: null,

  // 7. onGenerateInitialRoutes
  // Type: InitialRouteListFactory?
  // Default: Navigator.defaultGenerateInitialRoutes
  onGenerateInitialRoutes: Navigator.defaultGenerateInitialRoutes,

  // 8. onUnknownRoute
  // Type: RouteFactory?
  // Default: null
  onUnknownRoute: null,

  // 9. navigatorObservers
  // Type: List<NavigatorObserver>
  // Default: const <NavigatorObserver>[]
  navigatorObservers: const <NavigatorObserver>[],

  // 10. builder
  // Type: TransitionBuilder?
  // Default: null
  builder: null,

  // 11. title
  // Type: String
  // Default: ''
  title: '',

  // 12. onGenerateTitle
  // Type: GenerateAppTitle?
  // Default: null
  onGenerateTitle: null,

  // 13. color
  // Type: Color
  // Required
  color: Colors.teal,

  // 14. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 15. localizationsDelegates
  // Type: Iterable<LocalizationsDelegate<dynamic>>?
  // Default: null
  localizationsDelegates: null,

  // 16. localeListResolutionCallback
  // Type: LocaleListResolutionCallback?
  // Default: null
  localeListResolutionCallback: null,

  // 17. localeResolutionCallback
  // Type: LocaleResolutionCallback?
  // Default: null
  localeResolutionCallback: null,

  // 18. supportedLocales
  // Type: Iterable<Locale>
  // Default: const <Locale>[Locale('en', 'US')]
  supportedLocales: const <Locale>[Locale('en', 'US')],

  // 19. showPerformanceOverlay
  // Type: bool
  // Default: false
  showPerformanceOverlay: false,

  // 20. checkerboardRasterCacheImages
  // Type: bool
  // Default: false
  checkerboardRasterCacheImages: false,

  // 21. checkerboardOffscreenLayers
  // Type: bool
  // Default: false
  checkerboardOffscreenLayers: false,

  // 22. showSemanticsDebugger
  // Type: bool
  // Default: false
  showSemanticsDebugger: false,

  // 23. debugShowWidgetInspector
  // Type: bool
  // Default: false
  debugShowWidgetInspector: false,

  // 24. debugShowCheckedModeBanner
  // Type: bool
  // Default: true
  debugShowCheckedModeBanner: true,

  // 25. shortcuts
  // Type: Map<ShortcutActivator, Intent>?
  // Default: null
  shortcuts: null,

  // 26. actions
  // Type: Map<Type, Action<Intent>>?
  // Default: null
  actions: null,

  // 27. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,
);


📌 WidgetsApp-এর গুরুত্বপূর্ণ Methods:

   - createState()
       WidgetsApp-এর State তৈরি করে।

   - createElement()
       Widget-এর Element তৈরি করে।

   - toDiagnosticsNode()
       Debugging-এর জন্য diagnostic information তৈরি করে।

   - toString()
       Widget-এর String representation return করে।

   Note:
       এগুলো Widget base class-এর inherited API।


================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. TransitionBuilder

   Syntax:

   Widget Function(BuildContext context, Widget? child)

   কাজ:
       - WidgetsApp-এর builder callback-এর type।
       - BuildContext এবং nullable child গ্রহণ করে।
       - একটি Widget return করে।

📌 B. WidgetBuilder

   Syntax:

   Widget Function(BuildContext context)

   কাজ:
       - Route তৈরি করার সময় widget return করে।
       - routes property-তে ব্যবহার করা হয়।

📌 C. RouteFactory

   Syntax:

   Route<dynamic>? Function(RouteSettings settings)

   কাজ:
       - Route তৈরি করার জন্য callback।
       - onGenerateRoute এবং onUnknownRoute-এ ব্যবহার করা হয়।

📌 D. Navigator

   কাজ:
       - Application-এর route এবং page navigation পরিচালনা করে।

   গুরুত্বপূর্ণ Properties:
       - key
       - pages
       - onDidRemovePage
       - initialRoute
       - onGenerateRoute
       - onUnknownRoute
       - observers
       - restorationScopeId

📌 E. Locale

   কাজ:
       - Application-এর ভাষা ও অঞ্চল নির্ধারণে ব্যবহৃত হয়।

   Example:

   const Locale('bn', 'BD')

   এখানে:
       - bn = বাংলা ভাষা
       - BD = বাংলাদেশ

📌 F. LocalizationsDelegate

   কাজ:
       - Application-এর localization resource load করতে ব্যবহৃত হয়।

📌 G. NavigatorObserver

   কাজ:
       - Navigator-এর route পরিবর্তন পর্যবেক্ষণ করে।

📌 H. ShortcutActivator

   কাজ:
       - Keyboard shortcut নির্ধারণ করতে ব্যবহৃত হয়।

📌 I. Intent

   কাজ:
       - Keyboard বা অন্য input action-এর উদ্দেশ্য প্রকাশ করে।

📌 J. Action

   কাজ:
       - Intent-এর বিপরীতে নির্দিষ্ট কাজ সম্পাদন করে।


================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. WidgetsApp with Home

WidgetsApp(
  color: Colors.teal,
  home: const Center(
    child: Text('Home Page'),
  ),
);


📌 B. WidgetsApp with Routes

WidgetsApp(
  color: Colors.teal,
  initialRoute: '/',
  routes: {
    '/': (context) => const Center(
          child: Text('Home Page'),
        ),
    '/about': (context) => const Center(
          child: Text('About Page'),
        ),
  },
);


📌 C. WidgetsApp with Builder

WidgetsApp(
  color: Colors.teal,
  builder: (context, child) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Text('WidgetsApp Builder'),
      ),
    );
  },
);


📌 D. WidgetsApp with Bangla Locale

WidgetsApp(
  color: Colors.teal,
  locale: const Locale('bn', 'BD'),
  supportedLocales: const [
    Locale('en', 'US'),
    Locale('bn', 'BD'),
  ],
  builder: (context, child) {
    return child ?? const SizedBox.shrink();
  },
);


📌 E. Hide Debug Banner

WidgetsApp(
  color: Colors.teal,
  debugShowCheckedModeBanner: false,
  home: const Center(
    child: Text('No Debug Banner'),
  ),
);


================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

📌 Application Widgets:
   - WidgetsApp
   - MaterialApp
   - CupertinoApp

📌 Navigation:
   - Navigator
   - NavigatorState
   - NavigatorObserver
   - Route
   - RouteSettings
   - Page

📌 Localization:
   - Locale
   - Localizations
   - LocalizationsDelegate

📌 Core Widgets:
   - Widget
   - StatelessWidget
   - StatefulWidget
   - Directionality
   - MediaQuery
   - Builder

📌 Keyboard:
   - Shortcuts
   - Actions
   - Intent
   - Action


================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

1. একটি সাধারণ WidgetsApp তৈরি করো।

2. WidgetsApp-এর color property-তে Colors.teal ব্যবহার করো।

3. builder ব্যবহার করে Center-এর মধ্যে Text প্রদর্শন করো।

4. home property ব্যবহার করে একটি Home Page তৈরি করো।

5. routes ব্যবহার করে দুটি route তৈরি করো।

6. initialRoute ব্যবহার করে নির্দিষ্ট route থেকে application শুরু করো।

7. debugShowCheckedModeBanner false করে পরীক্ষা করো।

8. supportedLocales-এ English এবং Bangla যোগ করো।

9. WidgetsApp ও MaterialApp-এর মধ্যে পার্থক্য লেখো।

10. builder-এর child parameter ব্যবহার করে Navigator-এর UI সংরক্ষণ করো।

================================================================================
*/
