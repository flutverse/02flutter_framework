import 'package:flutter/cupertino.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

*/
void main() {
  runApp(const CupertinoAppPracticeApp());
}

class CupertinoAppPracticeApp extends StatelessWidget {
  const CupertinoAppPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text('CupertinoApp')),
        child: Center(child: Text('Hello, Cupertino!')),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoApp)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   [ 🎯 CupertinoApp ] ➔ CupertinoPageScaffold ➔ CupertinoNavigationBar / Center / Text

📌 CupertinoApp-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Apple-এর Cupertino design language অনুসরণ করে এমন অ্যাপের root application widget।
   - Cupertino theme, navigation ও iOS-ধাঁচের interaction-এর সুবিধা দেয়। নির্দিষ্ট font বা gesture সব platform-এ একই হবে—এমন নিশ্চয়তা দেয় না।
   - CupertinoPageScaffold, CupertinoNavigationBar, CupertinoButton প্রভৃতি প্রদান করে।
   - WidgetsApp-এর উপর ভিত্তি করে তৈরি, আইওএস স্টাইলিং যোগ করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - home: প্রধান কনটেন্ট (সাধারণত CupertinoPageScaffold)।
   - theme: CupertinoThemeData দিয়ে লাইট/ডার্ক থিম সেট করা।
   - title: টাস্ক সুইচারে অ্যাপের শিরোনাম।
   - routes / initialRoute / onGenerateRoute: রুট নেভিগেশন।
   - debugShowCheckedModeBanner: ডিবাগ ব্যানার দেখান/লুকান।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - রুট অ্যাপ উইজেট, পুরো অ্যাপের প্রশাসক।
   - iOS-ধাঁচের look and feel দেয়; font ও navigation bar-এর appearance platform এবং configuration অনুযায়ী বদলাতে পারে।
   - CupertinoPageScaffold-এ child প্রোপার্টি (body নয়) মূল কনটেন্ট হিসেবে কাজ করে।
   - CupertinoNavigationBar-এ middle প্রোপার্টি (title নয়) টাইটেল হিসেবে কাজ করে।

4. Child Relationship:
   - সাধারণত CupertinoApp অ্যাপের root widget হিসেবে থাকে, তবে এটি widget tree-তে অন্য widget-এর child হিসেবেও রাখা সম্ভব।
   - home-এ যেকোনো Widget দেওয়া যায়; CupertinoPageScaffold ব্যবহার করলে navigationBar ও child দিয়ে page সাজানো যায়।

5. State Management:
   - CupertinoApp নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - প্যারেন্ট রি-বিল্ড হলে whole app tree রিবিল্ড হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - CupertinoApp শুধু iOS/macOS-এ সীমাবদ্ধ নয়; Android, web ও desktop-এও ব্যবহার করা যায়। Material Design UI চাইলে MaterialApp ব্যবহার করুন।
   - CupertinoThemeData দিয়ে brightness সেট করে লাইট/ডার্ক মোড তৈরি করা যায়।
   - CupertinoNavigationBar-এর background blur/translucency তার configuration ও rendering context-এর ওপর নির্ভর করে; সব অবস্থায় frosted-glass effect হয় না।

📌 শেখার লক্ষ্য (Learning Objectives):
   - CupertinoApp কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলি শিখা।
   - theme (CupertinoThemeData) দিয়ে থিম কাস্টমাইজ করা।
   - CupertinoPageScaffold, CupertinoNavigationBar, CupertinoButton ব্যবহার করা।
   - MaterialApp vs CupertinoApp পার্থক্য বোঝা।

================================================================================
🇧🇩 3. CUPERTINOAPP – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

CupertinoApp(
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
  // Type: Map<String, WidgetBuilder>?
  // Default: const <String, WidgetBuilder>{}
  routes: const <String, WidgetBuilder>{},

  // 5. initialRoute
  // Type: String?
  // Default: null (uses '/')
  initialRoute: null,

  // 6. onGenerateRoute
  // Type: RouteFactory?
  // Default: null
  onGenerateRoute: null,

  // 7. onUnknownRoute
  // Type: RouteFactory?
  // Default: null
  onUnknownRoute: null,

  // 8. navigatorObservers
  // Type: List<NavigatorObserver>?
  // Default: const <NavigatorObserver>[]
  navigatorObservers: const <NavigatorObserver>[],

  // 9. builder
  // Type: TransitionBuilder?
  // Default: null
  builder: null,

  // 10. title
  // Type: String
  // Default: ''
  title: '',

  // 11. onGenerateTitle
  // Type: GenerateAppTitle?
  // Default: null
  onGenerateTitle: null,

  // 12. color
  // Type: Color?
  // Default: null
  color: null,

  // 13. theme
  // Type: CupertinoThemeData?
  // Default: null
  theme: null,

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

  // 23. debugShowCheckedModeBanner
  // Type: bool
  // Default: true
  debugShowCheckedModeBanner: true,

  // 24. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,
);


================================================================================
🇧🇩 4. CUPERTINOTHEMEDATA – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

CupertinoThemeData(
  // 1. brightness
  // Type: Brightness?
  // Default: null (follows system brightness)
  // Values: Brightness.light, Brightness.dark
  brightness: null,

  // 2. primaryColor
  // Type: Color?
  // Default: CupertinoColors.activeBlue
  // Values: Colors.blue, CupertinoColors.activeBlue, Colors.purple, etc.
  primaryColor: CupertinoColors.activeBlue,

  // 3. primaryContrastingColor
  // Type: Color?
  // Default: Colors.white
  primaryContrastingColor: Colors.white,

  // 4. scaffoldBackgroundColor
  // Type: Color?
  // Default: CupertinoColors.systemBackground
  scaffoldBackgroundColor: CupertinoColors.systemBackground,

  // 5. barBackgroundColor
  // Type: Color?
  // Default: CupertinoColors.systemBackground
  barBackgroundColor: CupertinoColors.systemBackground,

  // 6. textTheme
  // Type: CupertinoTextThemeData?
  // Default: null
  textTheme: null,

  // 7. applyThemeToAll
  // Type: bool?
  // Default: null
  applyThemeToAll: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic CupertinoApp with CupertinoPageScaffold

CupertinoApp(
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(middle: Text('Home')),
    child: Center(child: Text('Hello Cupertino')),
  ),
);

📌 B. CupertinoApp with dark theme

CupertinoApp(
  theme: CupertinoThemeData(brightness: Brightness.dark),
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(middle: Text('Dark')),
    child: Center(child: Text('Dark Mode')),
  ),
);

📌 C. CupertinoApp with routes

CupertinoApp(
  initialRoute: '/',
  routes: {
    '/': (context) => CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('Home')),
      child: Center(child: Text('Home Page')),
    ),
    '/about': (context) => CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('About')),
      child: Center(child: Text('About Page')),
    ),
  },
);

📌 D. CupertinoApp with primaryColor override

CupertinoApp(
  theme: CupertinoThemeData(primaryColor: CupertinoColors.activeOrange),
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(middle: Text('Orange Theme')),
    child: Center(child: CupertinoButton(child: Text('Press Me'), onPressed: () {})),
  ),
);

📌 G. Important Related Widgets:
   - CupertinoApp
   - CupertinoPageScaffold
   - CupertinoNavigationBar
   - CupertinoThemeData
   - CupertinoButton
   - CupertinoColors

📌 H. Practice Tasks:
   1. Create a CupertinoApp with a CupertinoPageScaffold home.
   2. Set a CupertinoNavigationBar with middle title.
   3. Switch brightness to Brightness.dark.
   4. Override primaryColor with CupertinoColors.activeGreen.
   5. Add two routes and navigate between them.
   6. Compare CupertinoApp vs MaterialApp visuals.
   7. Set debugShowCheckedModeBanner to false.

================================================================================
*/