import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MaterialAppPracticeApp());
}

class MaterialAppPracticeApp extends StatelessWidget {
  const MaterialAppPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MaterialApp Practice',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: const Text('MaterialApp')),
        body: const Center(child: Text('Hello, Material!')),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MaterialApp)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   [ 🎯 MaterialApp ] ➔ Scaffold ➔ AppBar / Center / Text

📌 MaterialApp-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - গুগল মেটেরিয়াল ডিজাইন রুট অ্যাপ্লিকেশন উইজেট।
   - থিম, নেভিগেশন, লোকেল, মিডিয়া কুয়েরি, ডিবাগ ব্যানার প্রভৃতি সেট করে।
   - WidgetsApp-এর উপর ভিত্তি করে তৈরি, মেটেরিয়াল événements যোগ করে।
   -home, routes, initialRoute, onGenerateRoute দিয়ে স্ক্রিন পরিচালনা করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - home: স্ক্রিনের প্রধান কনটেন্ট (সাধারণত Scaffold)।
   - theme / darkTheme / themeMode: লাইট/ডার্ক থিম ও মেটেরিয়াল ৩ কালার সীড।
   - title: টাস্ক সুইচারে অ্যাপের শিরোনাম।
   - routes / initialRoute / onGenerateRoute: রুট নেভিগেশন।
   - debugShowCheckedModeBanner: ডিবাগ ব্যানার দেখান বা লুকাতে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - রুট অ্যাপ উইজেট, পুরো অ্যাপের প্রশাসক।
   - Swiftles font size, LTR, smooth page transition ও মেটেরিয়াল কালার প্যালেট」。
   - Scaffold, AppBar,Drawer, BottomNavigationBar-এর ভিত্তি তৈরি করে।
   - ThemeData, Localizations, MediaQuery স্বয়ংক্রিয়ভাবে সরবরাহ করে।

4. Child Relationship:
   - MaterialApp একটি রুট উইজেট, অন্য উইজেটের চাইল্ড হিসেবে ব্যবহার করা হয় না।
   - Scaffold-কে home হিসেবে গ্রহণ করে,-appBar / body / floatingActionButton প্রভৃতি প্রদান করে।

5. State Management:
   - MaterialApp নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - প্যারেন্ট রি-বিল্ড হলে whole app tree রিবিল্ড হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - MaterialApp যেহেতু Material Design অavor, cuivretoninoApp এর বদলে ব্যবহার করি অ্যান্ড্রয়েড/ওয়েব/ডেস্কটপের জন্য।
   - darkTheme এবং themeMode ব্যবহার করে লাইট/ডার্ক মোড تبدিল করা যায়।
   - debugShowCheckedModeBanner false লিখলে ডিবগ রibera ব্যানার লুকায়ে যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - MaterialApp কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলি শিখা।
   - theme, darkTheme, themeMode দিয়ে থিম কাস্টমাইজ করা।
   - routes / initialRoute দিয়ে নেভিগেশন সেটআপ করা।
   - home に Scaffold যুক্ত করে পেজ কাঠামো তৈরি করা।

================================================================================
🇧🇩 3. MATERIALAPP – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

MaterialApp(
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

  // 14. theme
  // Type: ThemeData?
  // Default: null (uses ThemeData.fallback())
  theme: null,

  // 15. darkTheme
  // Type: ThemeData?
  // Default: null
  darkTheme: null,

  // 16. themeMode
  // Type: ThemeMode?
  // Default: ThemeMode.system
  // Values: ThemeMode.light, ThemeMode.dark, ThemeMode.system
  themeMode: ThemeMode.system,

  // 17. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 18. localizationsDelegates
  // Type: Iterable<LocalizationsDelegate<dynamic>>?
  // Default: null
  localizationsDelegates: null,

  // 19. localeListResolutionCallback
  // Type: LocaleListResolutionCallback?
  // Default: null
  localeListResolutionCallback: null,

  // 20. localeResolutionCallback
  // Type: LocaleResolutionCallback?
  // Default: null
  localeResolutionCallback: null,

  // 21. supportedLocales
  // Type: Iterable<Locale>
  // Default: const <Locale>[Locale('en', 'US')]
  supportedLocales: const <Locale>[Locale('en', 'US')],

  // 22. showPerformanceOverlay
  // Type: bool
  // Default: false
  showPerformanceOverlay: false,

  // 23. checkerboardRasterCacheImages
  // Type: bool
  // Default: false
  checkerboardRasterCacheImages: false,

  // 24. checkerboardOffscreenLayers
  // Type: bool
  // Default: false
  checkerboardOffscreenLayers: false,

  // 25. showSemanticsDebugger
  // Type: bool
  // Default: false
  showSemanticsDebugger: false,

  // 26. debugShowCheckedModeBanner
  // Type: bool
  // Default: true
  debugShowCheckedModeBanner: true,

  // 27. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,

  // 28. scrollBehavior
  // Type: ScrollBehavior?
  // Default: null
  scrollBehavior: null,

  // 29. builder (shortcut builder)
  // Type: TransitionBuilder?
  // Default: null
  builder: null,
);


================================================================================
🇧🇩 4. THEMEDATA – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

ThemeData(
  // 1. brightness
  // Type: Brightness?
  // Default: Brightness.light
  // Values: Brightness.light, Brightness.dark
  brightness: Brightness.light,

  // 2. primaryColor
  // Type: Color?
  // Default: Colors.blue
  // Values: Colors.blue, Colors.red, Colors.green, etc.
  primaryColor: Colors.blue,

  // 3. primaryColorLight
  // Type: Color?
  // Default: Color(0xFF86A8FF)
  primaryColorLight: const Color(0xFF86A8FF),

  // 4. primaryColorDark
  // Type: Color?
  // Default: Color(0xFF2A56C2)
  primaryColorDark: const Color(0xFF2A56C2),

  // 5. colorScheme
  // Type: ColorScheme
  // Default: ColorScheme.light()
  // Values: ColorScheme.light(), ColorScheme.dark(), ColorScheme.fromSeed(seed: Colors.blue)
  colorScheme: const ColorScheme.light(),

  // 6. useMaterial3
  // Type: bool
  // Default: false
  // Values: true, false
  useMaterial3: false,

  // 7. scaffoldBackgroundColor
  // Type: Color?
  // Default: null (falls back to colorScheme.surface)
  scaffoldBackgroundColor: null,

  // 8. appBarTheme
  // Type: AppBarTheme?
  // Default: null
  appBarTheme: null,

  // 9. textTheme
  // Type: TextTheme?
  // Default: null
  textTheme: null,

  // 10. iconTheme
  // Type: IconThemeData?
  // Default: null
  iconTheme: null,

  // 11. primaryIconTheme
  // Type: IconThemeData?
  // Default: null
  primaryIconTheme: null,

  // 12. inputDecorationTheme
  // Type: InputDecorationTheme?
  // Default: null
  inputDecorationTheme: null,

  // 13. elevatedButtonTheme
  // Type: ElevatedButtonThemeData?
  // Default: null
  elevatedButtonTheme: null,

  // 14. textButtonTheme
  // Type: TextButtonThemeData?
  // Default: null
  textButtonTheme: null,

  // 15. outlinedButtonTheme
  // Type: OutlinedButtonThemeData?
  // Default: null
  outlinedButtonTheme: null,

  // 16. dialogTheme
  // Type: DialogTheme?
  // Default: null
  dialogTheme: null,

  // 17. dividerTheme
  // Type: DividerThemeData?
  // Default: null
  dividerTheme: null,

  // 18. bottomAppBarTheme
  // Type: BottomAppBarTheme?
  // Default: null
  bottomAppBarTheme: null,

  // 19. cardTheme
  // Type: CardTheme?
  // Default: null
  cardTheme: null,

  // 20. fontFamily
  // Type: String?
  // Default: null
  fontFamily: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic MaterialApp with Scaffold

MaterialApp(
  home: Scaffold(
    appBar: AppBar(title: const Text('Home')),
    body: const Center(child: Text('Hello Material')),
  ),
);

📌 B. MaterialApp with Theme

MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorSchemeSeed: Colors.deepPurple,
    scaffoldBackgroundColor: Colors.grey[100],
  ),
  home: const Scaffold(body: Center(child: Text('Themed App'))),
);

📌 C. MaterialApp with darkTheme and themeMode

MaterialApp(
  themeMode: ThemeMode.dark,
  darkTheme: ThemeData.dark(),
  home: const Scaffold(body: Center(child: Text('Dark Mode'))),
);

📌 D. MaterialApp with routes

MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const Scaffold(body: Center(child: Text('Home'))),
    '/profile': (context) => const Scaffold(body: Center(child: Text('Profile'))),
  },
);

📌 G. Important Related Widgets:
   - MaterialApp
   - WidgetsApp
   - CupertinoApp
   - Scaffold
   - ThemeData
   - AppBar
   - Navigator

📌 H. Practice Tasks:
   1. Create a MaterialApp with home set to a Scaffold.
   2. Add a ThemeData with colorSchemeSeed and useMaterial3: true.
   3. Set darkTheme and themeMode to ThemeMode.dark.
   4. Add initialRoute and two routes, then navigate between them.
   5. Hide the debug banner with debugShowCheckedModeBanner: false.
   6. Change scaffoldBackgroundColor via ThemeData.
   7. Compare MaterialApp vs CupertinoApp side-by-side.

================================================================================
*/