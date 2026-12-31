import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    MaterialApp

উদ্দেশ্য:
    Flutter-এর Material Design ভিত্তিক একটি সাধারণ Application তৈরি করা।
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('MaterialApp')),
        body: const Center(child: Text('My first MaterialApp')),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

1. import 'package:material_ui/material_ui.dart';

   - Flutter-এর Material library import করা হয়েছে।
   - MaterialApp, Scaffold, AppBar, Text এবং অন্যান্য Material Widget
     ব্যবহার করার জন্য এটি প্রয়োজন।

2. void main()

   - Dart program-এর entry point।
   - Flutter application এখান থেকে শুরু হয়।

3. runApp(const MyApp());

   - MyApp-কে application-এর root widget হিসেবে চালু করে।

4. class MyApp extends StatelessWidget

   - MyApp একটি StatelessWidget।
   - এটি নিজে কোনো পরিবর্তনশীল UI state পরিচালনা করে না।

5. const MyApp({super.key});

   - MyApp-এর const constructor।
   - super.key দিয়ে parent Widget-এর key গ্রহণ করা হয়।

6. Widget build(BuildContext context)

   - MyApp-এর UI তৈরি করে।
   - build() একটি Widget return করে।

7. MaterialApp(...)

   - Material Design ভিত্তিক application root widget।
   - Theme, Navigation, Localization এবং অন্যান্য application-level
     configuration পরিচালনা করে।

8. home: Scaffold(...)

   - Application-এর প্রথম screen নির্ধারণ করে।
   - Scaffold একটি Material page structure সরবরাহ করে।

9. appBar: AppBar(...)

   - Screen-এর উপরের application bar তৈরি করে।

10. body: Center(...)

    - Scaffold-এর মূল content নির্ধারণ করে।
    - Center তার child-কে মাঝখানে রাখে।

11. Text(...)

    - Screen-এ লেখা প্রদর্শন করে।


================================================================================
🇧🇩 03. LEARNING TOPIC: MATERIALAPP
================================================================================

📌 MaterialApp কী?

   - MaterialApp হলো Flutter-এর Material Design ভিত্তিক application
     root widget।
   - এটি সাধারণত Flutter application-এর root position-এ ব্যবহার করা হয়।
   - এটি WidgetsApp-এর উপর ভিত্তি করে তৈরি।
   - Application-এর Theme, Navigation, Localization এবং অন্যান্য
     configuration পরিচালনা করে।

📌 MaterialApp-এর প্রধান কাজ:

   1. Application-এর root হিসেবে কাজ করা।
   2. Material Theme সরবরাহ করা।
   3. Light ও Dark Theme configure করা।
   4. Route এবং Navigation পরিচালনা করা।
   5. Application title নির্ধারণ করা।
   6. Localization configuration সরবরাহ করা।
   7. Debugging options configure করা।
   8. Scroll behavior configure করা।
   9. Application-level builder সরবরাহ করা।

📌 Widget Hierarchy:

   MyApp
     └── MaterialApp
           └── Scaffold
                 ├── AppBar
                 │     └── Text
                 └── Body
                       └── Center
                             └── Text

📌 MaterialApp-এর সাথে WidgetsApp-এর সম্পর্ক:

   WidgetsApp
       └── MaterialApp

   - WidgetsApp হলো Flutter-এর low-level application widget।
   - MaterialApp WidgetsApp-এর infrastructure ব্যবহার করে।
   - MaterialApp অতিরিক্ত Material Design সুবিধা সরবরাহ করে।

📌 MaterialApp নিজে কী তৈরি করে?

   MaterialApp নিজে সরাসরি নিচের Widget তৈরি করে না:

   - Scaffold
   - AppBar
   - Drawer
   - BottomNavigationBar
   - FloatingActionButton

   এগুলো আলাদা Material Widget।
   MaterialApp এগুলো ব্যবহার করার জন্য প্রয়োজনীয় Material
   application configuration সরবরাহ করে।

📌 Theme:

   MaterialApp-এর মাধ্যমে Application-এর Theme নির্ধারণ করা যায়।

   গুরুত্বপূর্ণ Properties:

   - theme
   - darkTheme
   - themeMode

   ThemeMode-এর Values:

   - ThemeMode.light
   - ThemeMode.dark
   - ThemeMode.system

   ThemeMode.system হলো default value।

📌 Material 3:

   - Flutter-এর আধুনিক Material Design system হলো Material 3।
   - useMaterial3 দিয়ে Material 3 ব্যবহার নিয়ন্ত্রণ করা যায়।
   - বর্তমান Flutter version-গুলোতে এর default true।
   - ColorScheme.fromSeed() দিয়ে seed color থেকে ColorScheme
     তৈরি করা যায়।

📌 Navigation:

   MaterialApp-এর মাধ্যমে route configuration করা যায়।

   গুরুত্বপূর্ণ Properties:

   - home
   - routes
   - initialRoute
   - onGenerateRoute
   - onUnknownRoute
   - navigatorKey

📌 Localization:

   MaterialApp-এর মাধ্যমে application-এর ভাষা ও অঞ্চল configure করা যায়।

   গুরুত্বপূর্ণ Properties:

   - locale
   - supportedLocales
   - localizationsDelegates
   - localeResolutionCallback
   - localeListResolutionCallback

📌 State Management:

   - MaterialApp একটি StatefulWidget।
   - এর নিজস্ব internal state রয়েছে।
   - তবে এটি Provider, BLoC, Riverpod বা অন্য কোনো
     application state management solution-এর বিকল্প নয়।

📌 গুরুত্বপূর্ণ বিষয়:

   - MaterialApp সাধারণত application-এর root widget।
   - home এবং routes দিয়ে application-এর screen নির্ধারণ করা যায়।
   - theme এবং darkTheme দিয়ে theme configuration করা যায়।
   - themeMode দিয়ে কোন theme ব্যবহার হবে তা নির্ধারণ করা যায়।
   - debugShowCheckedModeBanner false করলে Debug banner লুকানো যায়।
   - MaterialApp-এর home এবং initialRoute একসঙ্গে ব্যবহার করার ক্ষেত্রে
     navigation configuration সম্পর্কে সতর্ক থাকতে হবে।

📌 শেখার লক্ষ্য:

   - MaterialApp-এর কাজ বোঝা।
   - ThemeData ব্যবহার করা।
   - Material 3 এবং ColorScheme বোঝা।
   - Light ও Dark Theme configure করা।
   - Route এবং Navigation সম্পর্কে ধারণা পাওয়া।
   - Localization configuration বোঝা।


================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. MaterialApp Constructor-এর গুরুত্বপূর্ণ Properties

MaterialApp(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. navigatorKey
  // Type: GlobalKey<NavigatorState>?
  // Default: null
  navigatorKey: null,

  // 3. scaffoldMessengerKey
  // Type: GlobalKey<ScaffoldMessengerState>?
  // Default: null
  scaffoldMessengerKey: null,

  // 4. home
  // Type: Widget?
  // Default: null
  home: null,

  // 5. routes
  // Type: Map<String, WidgetBuilder>
  // Default: const <String, WidgetBuilder>{}
  routes: const <String, WidgetBuilder>{},

  // 6. initialRoute
  // Type: String?
  // Default: null
  initialRoute: null,

  // 7. onGenerateRoute
  // Type: RouteFactory?
  // Default: null
  onGenerateRoute: null,

  // 8. onGenerateInitialRoutes
  // Type: InitialRouteListFactory?
  // Default: Navigator.defaultGenerateInitialRoutes
  onGenerateInitialRoutes: Navigator.defaultGenerateInitialRoutes,

  // 9. onUnknownRoute
  // Type: RouteFactory?
  // Default: null
  onUnknownRoute: null,

  // 10. navigatorObservers
  // Type: List<NavigatorObserver>
  // Default: const <NavigatorObserver>[]
  navigatorObservers: const <NavigatorObserver>[],

  // 11. builder
  // Type: TransitionBuilder?
  // Default: null
  builder: null,

  // 12. title
  // Type: String
  // Default: ''
  title: '',

  // 13. onGenerateTitle
  // Type: GenerateAppTitle?
  // Default: null
  onGenerateTitle: null,

  // 14. color
  // Type: Color?
  // Default: null
  color: null,

  // 15. theme
  // Type: ThemeData?
  // Default: null
  theme: null,

  // 16. darkTheme
  // Type: ThemeData?
  // Default: null
  darkTheme: null,

  // 17. highContrastTheme
  // Type: ThemeData?
  // Default: null
  highContrastTheme: null,

  // 18. highContrastDarkTheme
  // Type: ThemeData?
  // Default: null
  highContrastDarkTheme: null,

  // 19. themeMode
  // Type: ThemeMode
  // Default: ThemeMode.system
  // Values: ThemeMode.light, ThemeMode.dark, ThemeMode.system
  themeMode: ThemeMode.system,

  // 20. themeAnimationDuration
  // Type: Duration
  // Default: Duration(milliseconds: 200)
  themeAnimationDuration: const Duration(milliseconds: 200),

  // 21. themeAnimationCurve
  // Type: Curve
  // Default: Curves.linear
  themeAnimationCurve: Curves.linear,

  // 22. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 23. localizationsDelegates
  // Type: Iterable<LocalizationsDelegate<dynamic>>?
  // Default: null
  localizationsDelegates: null,

  // 24. localeListResolutionCallback
  // Type: LocaleListResolutionCallback?
  // Default: null
  localeListResolutionCallback: null,

  // 25. localeResolutionCallback
  // Type: LocaleResolutionCallback?
  // Default: null
  localeResolutionCallback: null,

  // 26. supportedLocales
  // Type: Iterable<Locale>
  // Default: const <Locale>[Locale('en', 'US')]
  supportedLocales: const <Locale>[Locale('en', 'US')],

  // 27. showPerformanceOverlay
  // Type: bool
  // Default: false
  showPerformanceOverlay: false,

  // 28. checkerboardRasterCacheImages
  // Type: bool
  // Default: false
  checkerboardRasterCacheImages: false,

  // 29. checkerboardOffscreenLayers
  // Type: bool
  // Default: false
  checkerboardOffscreenLayers: false,

  // 30. showSemanticsDebugger
  // Type: bool
  // Default: false
  showSemanticsDebugger: false,

  // 31. debugShowMaterialGrid
  // Type: bool
  // Default: false
  debugShowMaterialGrid: false,

  // 32. debugShowCheckedModeBanner
  // Type: bool
  // Default: true
  debugShowCheckedModeBanner: true,

  // 33. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,

  // 34. scrollBehavior
  // Type: ScrollBehavior?
  // Default: null
  scrollBehavior: null,

  // 35. shortcuts
  // Type: Map<ShortcutActivator, Intent>?
  // Default: null
  shortcuts: null,

  // 36. actions
  // Type: Map<Type, Action<Intent>>?
  // Default: null
  actions: null,
);


📌 B. ThemeData Constructor-এর গুরুত্বপূর্ণ Properties

ThemeData(
  // 1. brightness
  // Type: Brightness?
  // Default: Brightness.light
  brightness: Brightness.light,

  // 2. colorScheme
  // Type: ColorScheme?
  // Default: null
  colorScheme: null,

  // 3. colorSchemeSeed
  // Type: Color?
  // Default: null
  colorSchemeSeed: null,

  // 4. useMaterial3
  // Type: bool?
  // Default: true in current Flutter versions
  useMaterial3: true,

  // 5. scaffoldBackgroundColor
  // Type: Color?
  // Default: null
  scaffoldBackgroundColor: null,

  // 6. appBarTheme
  // Type: AppBarTheme?
  // Default: null
  appBarTheme: null,

  // 7. textTheme
  // Type: TextTheme?
  // Default: null
  textTheme: null,

  // 8. primaryTextTheme
  // Type: TextTheme?
  // Default: null
  primaryTextTheme: null,

  // 9. iconTheme
  // Type: IconThemeData?
  // Default: null
  iconTheme: null,

  // 10. primaryIconTheme
  // Type: IconThemeData?
  // Default: null
  primaryIconTheme: null,

  // 11. inputDecorationTheme
  // Type: InputDecorationThemeData?
  // Default: null
  inputDecorationTheme: null,

  // 12. elevatedButtonTheme
  // Type: ElevatedButtonThemeData?
  // Default: null
  elevatedButtonTheme: null,

  // 13. textButtonTheme
  // Type: TextButtonThemeData?
  // Default: null
  textButtonTheme: null,

  // 14. outlinedButtonTheme
  // Type: OutlinedButtonThemeData?
  // Default: null
  outlinedButtonTheme: null,

  // 15. cardTheme
  // Type: CardThemeData?
  // Default: null
  cardTheme: null,

  // 16. dialogTheme
  // Type: DialogThemeData?
  // Default: null
  dialogTheme: null,

  // 17. dividerTheme
  // Type: DividerThemeData?
  // Default: null
  dividerTheme: null,

  // 18. bottomAppBarTheme
  // Type: BottomAppBarThemeData?
  // Default: null
  bottomAppBarTheme: null,

  // 19. fontFamily
  // Type: String?
  // Default: null
  fontFamily: null,
);


📌 C. ThemeMode Enum

enum ThemeMode {
  system,
  light,
  dark,
}

   - system: Device-এর system theme অনুসরণ করে।
   - light: Light theme ব্যবহার করে।
   - dark: Dark theme ব্যবহার করে।


================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. ThemeData

   কাজ:
       - Application-এর Material theme নির্ধারণ করে।

   গুরুত্বপূর্ণ Properties:
       - brightness
       - colorScheme
       - colorSchemeSeed
       - useMaterial3
       - scaffoldBackgroundColor
       - appBarTheme
       - textTheme
       - iconTheme
       - fontFamily

📌 B. ColorScheme

   কাজ:
       - Material component-এর জন্য বিভিন্ন semantic color নির্ধারণ করে।

   গুরুত্বপূর্ণ Constructors:

       ColorScheme.fromSeed({
         required Color seedColor,
         Brightness brightness = Brightness.light,
       })

       ColorScheme.light()

       ColorScheme.dark()

📌 C. ThemeMode

   কাজ:
       - Application-এর কোন Theme ব্যবহার হবে তা নির্ধারণ করে।

   Values:
       - ThemeMode.system
       - ThemeMode.light
       - ThemeMode.dark

📌 D. Theme

   গুরুত্বপূর্ণ Methods:

       Theme.of(context)

   কাজ:
       - বর্তমান BuildContext থেকে ThemeData সংগ্রহ করে।

📌 E. Navigator

   কাজ:
       - Application-এর route navigation পরিচালনা করে।

   গুরুত্বপূর্ণ Methods:

       Navigator.push()
       Navigator.pop()
       Navigator.pushNamed()
       Navigator.popUntil()
       Navigator.pushReplacement()

📌 F. ScaffoldMessenger

   কাজ:
       - SnackBar এবং MaterialBanner প্রদর্শন পরিচালনা করে।

   গুরুত্বপূর্ণ Methods:

       ScaffoldMessenger.of(context).showSnackBar()
       ScaffoldMessenger.of(context).showMaterialBanner()
       ScaffoldMessenger.of(context).hideCurrentSnackBar()

📌 G. Locale

   কাজ:
       - Application-এর ভাষা ও অঞ্চল নির্ধারণ করে।

   Example:

       const Locale('bn', 'BD')

📌 H. WidgetsApp

   কাজ:
       - Flutter-এর low-level application root widget।

📌 I. Scaffold

   কাজ:
       - Material Design screen-এর basic visual structure তৈরি করে।

   গুরুত্বপূর্ণ Properties:

       - appBar
       - body
       - drawer
       - endDrawer
       - floatingActionButton
       - bottomNavigationBar


================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic MaterialApp

MaterialApp(
  home: const Scaffold(
    body: Center(
      child: Text('Hello Material'),
    ),
  ),
);


📌 B. MaterialApp with Theme

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
    ),
    useMaterial3: true,
  ),
  home: const Scaffold(
    body: Center(
      child: Text('Themed App'),
    ),
  ),
);


📌 C. MaterialApp with Dark Theme

MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
  ),
  darkTheme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
  ),
  themeMode: ThemeMode.dark,
  home: const Scaffold(
    body: Center(
      child: Text('Dark Mode'),
    ),
  ),
);


📌 D. MaterialApp with Routes

MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const Scaffold(
          body: Center(
            child: Text('Home Page'),
          ),
        ),
    '/profile': (context) => const Scaffold(
          body: Center(
            child: Text('Profile Page'),
          ),
        ),
  },
);


📌 E. MaterialApp with Builder

MaterialApp(
  builder: (context, child) {
    return child ?? const SizedBox.shrink();
  },
  home: const Scaffold(
    body: Center(
      child: Text('Builder Example'),
    ),
  ),
);


📌 F. MaterialApp with Bangla Locale

MaterialApp(
  locale: const Locale('bn', 'BD'),
  supportedLocales: const [
    Locale('en', 'US'),
    Locale('bn', 'BD'),
  ],
  home: const Scaffold(
    body: Center(
      child: Text('বাংলা অ্যাপ্লিকেশন'),
    ),
  ),
);


📌 G. Hide Debug Banner

MaterialApp(
  debugShowCheckedModeBanner: false,
  home: const Scaffold(
    body: Center(
      child: Text('No Debug Banner'),
    ),
  ),
);


================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

📌 Application Widgets:
   - MaterialApp
   - WidgetsApp
   - CupertinoApp

📌 Theme:
   - Theme
   - ThemeData
   - ColorScheme
   - ThemeMode
   - Brightness

📌 Navigation:
   - Navigator
   - NavigatorState
   - NavigatorObserver
   - Route
   - RouteSettings
   - Page

📌 Screen Structure:
   - Scaffold
   - AppBar
   - Drawer
   - FloatingActionButton
   - BottomNavigationBar

📌 Localization:
   - Locale
   - Localizations
   - LocalizationsDelegate

📌 Messaging:
   - ScaffoldMessenger
   - SnackBar
   - MaterialBanner

📌 Core Classes:
   - Widget
   - StatelessWidget
   - StatefulWidget
   - BuildContext


================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

1. একটি সাধারণ MaterialApp তৈরি করো।

2. MaterialApp-এর home property-তে Scaffold ব্যবহার করো।

3. Scaffold-এর মধ্যে AppBar এবং Center যোগ করো।

4. ThemeData ব্যবহার করে একটি Teal ColorScheme তৈরি করো।

5. useMaterial3 true এবং false করে পার্থক্য পরীক্ষা করো।

6. একটি Light Theme এবং একটি Dark Theme তৈরি করো।

7. themeMode ব্যবহার করে Dark Theme চালু করো।

8. routes ব্যবহার করে Home এবং Profile Page তৈরি করো।

9. initialRoute ব্যবহার করে নির্দিষ্ট Page থেকে Application শুরু করো।

10. debugShowCheckedModeBanner false করে পরীক্ষা করো।

11. supportedLocales-এ English এবং Bangla যোগ করো।

12. WidgetsApp এবং MaterialApp-এর মধ্যে পার্থক্য লেখো।

================================================================================
*/
