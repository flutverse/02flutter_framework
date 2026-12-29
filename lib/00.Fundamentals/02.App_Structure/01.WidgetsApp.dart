import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const WidgetsAppPracticeApp());
}

class WidgetsAppPracticeApp extends StatelessWidget {
  const WidgetsAppPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFFFFFFFF),
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('WidgetsApp Practice')),
          body: child ?? const Center(child: Text('Hello, Flutter!')),
        );
      },
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: WidgetsApp)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   [ 🎯 WidgetsApp ] ➔ Scaffold ➔ Center ➔ Text

📌 WidgetsApp-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ফ্লাটার অ্যাপের সবচেয়ে লো-লেভেল (low-level) রুট অ্যাপ্লিকেশন উইজেট।
   - MaterialApp ও CupertinoApp উভয়ই এই WidgetsApp-এর উপর ভিত্তি করে তৈরি।
   - WidgetsBinding, Navigator, Theme, Locale, Media Query প্রভৃতি সেট করে।
   - builder দিয়ে সরাসরি UI রেন্ডার করা যায়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - color: অ্যাপের primary color হিসেবে ব্যবহৃত হয়; Android task switcher-এ
     অ্যাপের রঙ চিহ্নিত করতেও এটি ব্যবহৃত হয়। এটি screen background নয়।
   - builder: BuildContext ও nullable child গ্রহণ করে Widget return করে।
     child-এ Navigator-এর UI থাকতে পারে; সেটি বাদ দিলে route content দেখা নাও যেতে পারে।
   - title: টাস্ক সুইচারে অ্যাপের শিরোনাম।
   - initialRoute / routes / onGenerateRoute: নেভিগেশন পরিচালনা।
   - theme / darkTheme / themeMode: থিম সেটিং।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - লো-লেভেল রুট উইজেট।
   - builder দিয়ে Navigator child-কে wrapper Widget-এর মধ্যে রাখা যায়।
   - builder থেকে child বাদ দিলে Navigator-এর route UI হারিয়ে যেতে পারে।
   - color অ্যাপের primary color নির্ধারণে ব্যবহৃত হয়।
   - Locale, Directionality, MediaQuery স্বয়ংক্রিয়ভাবে সেট হয়।

4. Child Relationship:
   - WidgetsApp একটি Widget এবং সাধারণত application root হিসেবে ব্যবহার করা হয়।
   - এটি builder, home অথবা route configuration-এর মাধ্যমে application UI সরবরাহ করে।
   - প্রযুক্তিগতভাবে এটি অন্য Widget-এর child হিসেবেও বসানো সম্ভব, তবে সাধারণ
     application structure-এ root position-ই উপযুক্ত।

5. State Management:
   - WidgetsApp নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - প্যারেন্ট রি-বিল্ড হলে builder আবার কল হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - color প্রোপার্টি স্ক্রিন ব্যাকগ্রাউন্ড রঙ নয়, টাস্ক সুইচার কার্ডের ব্র্যান্ড কালার।
   - builder রাউটিং বাইপাস করে সরাসরি UI প্রদান করে।
   - Flutter 3.x-এ WidgetsApp এখনও সক্রিয় এবং MaterialApp/CupertinoApp এর ভিত্তি।

📌 শেখার লক্ষ্য (Learning Objectives):
   - WidgetsApp-এর ভূমিকা এবং MaterialApp/CupertinoApp-এর সাথে সম্পর্ক বোঝা।
   - color প্রোপার্টির প্রকৃত অর্থ বোঝা।
   - builder দিয়ে সরাসরি UI রেন্ডার করা।
   - initialRoute, routes, onGenerateRoute দিয়ে নেভিগেশন পরিচালনা করা।

================================================================================
🇧🇩 3. WIDGETSAPP – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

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
  // Values: Any Widget (Scaffold, Center, Text, etc.)
  home: null,

  // 4. routes
  // Type: Map<String, WidgetBuilder>?
  // Default: const <String, WidgetBuilder>{}
  // Values: {'/': (context) => Home(), '/about': (context) => About()}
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

  // 8. onGenerateInitialRoutes
  // Type: InitialRouteListFactory?
  // Default: null
  onGenerateInitialRoutes: null,

  // 9. navigatorObservers
  // Type: List<NavigatorObserver>?
  // Default: const <NavigatorObserver>[]
  navigatorObservers: const <NavigatorObserver>[],

  // 10. builder
  // Type: TransitionBuilder?
  // Default: null
  // Values: (context, child) => Widget
  builder: null,

  // 11. title
  // Type: String
  // Default: ''
  // Values: Any String
  title: '',

  // 12. onGenerateTitle
  // Type: GenerateAppTitle?
  // Default: null
  onGenerateTitle: null,

  // 13. color
  // Type: Color?
  // Default: null
  // Values: Any Color (e.g., Color(0xFFFFFFFF))
  color: null,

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
  // Values: true, false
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

  // 24. inspectorSelectButtonBuilder
  // Type: InspectorSelectButtonBuilder?
  // Default: null
  inspectorSelectButtonBuilder: null,

  // 25. shortcuts
  // Type: Map<LogicalKeySet, Intent>?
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

  // 28. useInheritedMediaQuery
  // Type: bool
  // Default: false
  useInheritedMediaQuery: false,
);


================================================================================
🇧🇩 4. NAVIGATOR – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Navigator(
  // 1. key
  // Type: GlobalKey<NavigatorState>?
  // Default: null
  key: null,

  // 2. pages
  // Type: List<Page<dynamic>>
  // Default: const <Page<dynamic>>[]
  pages: const <Page<dynamic>>[],

  // 3. onDidRemovePage
  // Type: void Function(Page<Object?> page)?
  // Default: null
  // কাজ: একটি Page Navigator থেকে remove হলে notification দেয়।
  onDidRemovePage: null,

  // 4. initialRoute
  // Type: String?
  // Default: null
  initialRoute: null,

  // 5. onGenerateRoute
  // Type: RouteFactory?
  // Default: null
  onGenerateRoute: null,

  // 6. onUnknownRoute
  // Type: RouteFactory?
  // Default: null
  onUnknownRoute: null,

  // 7. observers
  // Type: List<NavigatorObserver>?
  // Default: const <NavigatorObserver>[]
  observers: const <NavigatorObserver>[],

  // 8. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic WidgetsApp with builder

WidgetsApp(
  color: Colors.white,
  builder: (context, child) => const Center(child: Text('Hello')),
);

📌 B. WidgetsApp with routes

WidgetsApp(
  color: Colors.white,
  initialRoute: '/',
  routes: {
    '/': (context) => const Text('Home'),
    '/about': (context) => const Text('About'),
  },
);

📌 C. WidgetsApp with home

WidgetsApp(
  color: Colors.white,
  home: const Scaffold(
    body: Center(child: Text('Home Page')),
  ),
);

📌 D. WidgetsApp with debugShowCheckedModeBanner false

WidgetsApp(
  color: Colors.white,
  debugShowCheckedModeBanner: false,
  builder: (context, child) => const Center(child: Text('No Banner')),
);

📌 G. Important Related Widgets:
   - WidgetsApp
   - MaterialApp
   - CupertinoApp
   - Navigator
   - Scaffold
   - MediaQuery
   - Directionality

📌 H. Practice Tasks:
   1. Create a minimal WidgetsApp with color and builder.
   2. Add two routes and navigate between them.
   3. Set debugShowCheckedModeBanner to false.
   4. Use initialRoute to start on a specific page.
   5. Wrap a Scaffold inside builder.
   6. Compare WidgetsApp vs MaterialApp (Material adds theme + Material components).
   7. Set supportedLocales and locale for Bangla.

================================================================================
*/