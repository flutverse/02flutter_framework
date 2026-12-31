import 'package:cupertino_ui/cupertino_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    CupertinoApp

উদ্দেশ্য:
    Flutter-এর Cupertino Design ভিত্তিক একটি সাধারণ Application তৈরি করা।
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: const Text('CupertinoApp'),
        ),
        child: const Center(child: Text('My first CupertinoApp')),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

1. import 'package:cupertino_ui/cupertino_ui.dart';

   - Flutter-এর Cupertino library import করা হয়েছে।
   - CupertinoApp, CupertinoPageScaffold, CupertinoNavigationBar,
     CupertinoButton এবং অন্যান্য Cupertino Widget ব্যবহার করা যায়।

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

7. CupertinoApp(...)

   - Cupertino Design ভিত্তিক application root widget।
   - Theme, Navigation এবং Localization configure করতে ব্যবহার করা হয়।

8. home: CupertinoPageScaffold(...)

   - Application-এর প্রথম page নির্ধারণ করে।
   - CupertinoPageScaffold একটি Cupertino-style page structure তৈরি করে।

9. navigationBar: CupertinoNavigationBar(...)

   - Page-এর উপরের navigation bar তৈরি করে।

10. middle: Text(...)

    - Navigation bar-এর মাঝখানে title প্রদর্শন করে।

11. child: Center(...)

    - CupertinoPageScaffold-এর মূল content নির্ধারণ করে।
    - Center তার child-কে মাঝখানে রাখে।

12. Text(...)

    - Screen-এ লেখা প্রদর্শন করে।


================================================================================
🇧🇩 03. LEARNING TOPIC: CUPERTINOAPP
================================================================================

📌 CupertinoApp কী?

   - CupertinoApp হলো Flutter-এর Cupertino Design ভিত্তিক
     application root widget।
   - এটি Apple-এর iOS-style design language অনুসরণ করে।
   - এটি WidgetsApp-এর উপর ভিত্তি করে তৈরি।
   - Application-এর Theme, Navigation, Localization এবং অন্যান্য
     configuration পরিচালনা করে।

📌 CupertinoApp-এর প্রধান কাজ:

   1. Application-এর root হিসেবে কাজ করা।
   2. Cupertino Theme সরবরাহ করা।
   3. Route এবং Navigation পরিচালনা করা।
   4. Application title নির্ধারণ করা।
   5. Localization configuration সরবরাহ করা।
   6. Debugging options configure করা।
   7. Application-level builder সরবরাহ করা।

📌 Widget Hierarchy:

   MyApp
     └── CupertinoApp
           └── CupertinoPageScaffold
                 ├── CupertinoNavigationBar
                 │     └── Text
                 └── Child
                       └── Center
                             └── Text

📌 CupertinoApp-এর সাথে WidgetsApp-এর সম্পর্ক:

   WidgetsApp
       └── CupertinoApp

   - WidgetsApp হলো Flutter-এর low-level application widget।
   - CupertinoApp WidgetsApp-এর infrastructure ব্যবহার করে।
   - CupertinoApp অতিরিক্ত Cupertino Design সুবিধা সরবরাহ করে।

📌 Cupertino Design:

   Cupertino Design হলো Apple-এর iOS interface design language।

   গুরুত্বপূর্ণ Cupertino Widgets:

   - CupertinoApp
   - CupertinoPageScaffold
   - CupertinoNavigationBar
   - CupertinoButton
   - CupertinoSwitch
   - CupertinoSlider
   - CupertinoTextField
   - CupertinoTabScaffold

📌 CupertinoPageScaffold:

   - Cupertino-style page-এর basic structure তৈরি করে।
   - navigationBar দিয়ে উপরের navigation bar নির্ধারণ করা যায়।
   - child দিয়ে মূল page content নির্ধারণ করা হয়।

📌 CupertinoNavigationBar:

   - Cupertino page-এর navigation bar তৈরি করে।
   - middle property দিয়ে মাঝখানের title নির্ধারণ করা যায়।
   - leading property দিয়ে বাম পাশের content নির্ধারণ করা যায়।
   - trailing property দিয়ে ডান পাশের content নির্ধারণ করা যায়।

📌 Theme:

   CupertinoApp-এর মাধ্যমে Cupertino Theme নির্ধারণ করা যায়।

   গুরুত্বপূর্ণ Properties:

   - theme
   - brightness
   - primaryColor
   - scaffoldBackgroundColor
   - barBackgroundColor
   - textTheme

📌 Navigation:

   CupertinoApp-এর মাধ্যমে route configuration করা যায়।

   গুরুত্বপূর্ণ Properties:

   - home
   - routes
   - initialRoute
   - onGenerateRoute
   - onUnknownRoute
   - navigatorKey

📌 Localization:

   CupertinoApp-এর মাধ্যমে application-এর ভাষা ও অঞ্চল configure করা যায়।

   গুরুত্বপূর্ণ Properties:

   - locale
   - supportedLocales
   - localizationsDelegates
   - localeResolutionCallback
   - localeListResolutionCallback

📌 State Management:

   - CupertinoApp একটি StatefulWidget।
   - এর নিজস্ব internal state রয়েছে।
   - তবে এটি Provider, BLoC, Riverpod বা অন্য কোনো
     application state management solution-এর বিকল্প নয়।

📌 গুরুত্বপূর্ণ বিষয়:

   - CupertinoApp শুধু iOS বা macOS-এ সীমাবদ্ধ নয়।
   - Android, Web এবং Desktop-এও Cupertino Widget ব্যবহার করা যায়।
   - CupertinoPageScaffold-এর মূল content property হলো child।
   - CupertinoNavigationBar-এর title property নয়, middle property
     দিয়ে মাঝখানের title নির্ধারণ করা হয়।
   - CupertinoThemeData দিয়ে Cupertino Widget-এর theme configure করা যায়।
   - CupertinoApp নিজে CupertinoPageScaffold তৈরি করে না।

📌 শেখার লক্ষ্য:

   - CupertinoApp-এর কাজ বোঝা।
   - CupertinoThemeData ব্যবহার করা।
   - CupertinoPageScaffold ও CupertinoNavigationBar ব্যবহার করা।
   - Cupertino Widget-এর navigation structure বোঝা।
   - MaterialApp ও CupertinoApp-এর পার্থক্য বোঝা।


================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. CupertinoApp Constructor-এর গুরুত্বপূর্ণ Properties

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
  // Type: Color?
  // Default: null
  color: null,

  // 14. theme
  // Type: CupertinoThemeData
  // Default: CupertinoThemeData()
  theme: const CupertinoThemeData(),

  // 15. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 16. localizationsDelegates
  // Type: Iterable<LocalizationsDelegate<dynamic>>?
  // Default: null
  localizationsDelegates: null,

  // 17. localeListResolutionCallback
  // Type: LocaleListResolutionCallback?
  // Default: null
  localeListResolutionCallback: null,

  // 18. localeResolutionCallback
  // Type: LocaleResolutionCallback?
  // Default: null
  localeResolutionCallback: null,

  // 19. supportedLocales
  // Type: Iterable<Locale>
  // Default: const <Locale>[Locale('en', 'US')]
  supportedLocales: const <Locale>[Locale('en', 'US')],

  // 20. showPerformanceOverlay
  // Type: bool
  // Default: false
  showPerformanceOverlay: false,

  // 21. checkerboardRasterCacheImages
  // Type: bool
  // Default: false
  checkerboardRasterCacheImages: false,

  // 22. checkerboardOffscreenLayers
  // Type: bool
  // Default: false
  checkerboardOffscreenLayers: false,

  // 23. showSemanticsDebugger
  // Type: bool
  // Default: false
  showSemanticsDebugger: false,

  // 24. debugShowCheckedModeBanner
  // Type: bool
  // Default: true
  debugShowCheckedModeBanner: true,

  // 25. restorationScopeId
  // Type: String?
  // Default: null
  restorationScopeId: null,
);


📌 B. CupertinoThemeData Constructor-এর গুরুত্বপূর্ণ Properties

CupertinoThemeData(
  // 1. brightness
  // Type: Brightness?
  // Default: null
  // Values: Brightness.light, Brightness.dark
  brightness: null,

  // 2. primaryColor
  // Type: Color?
  // Default: CupertinoColors.systemBlue
  primaryColor: CupertinoColors.systemBlue,

  // 3. primaryContrastingColor
  // Type: Color?
  // Default: CupertinoColors.white
  primaryContrastingColor: CupertinoColors.white,

  // 4. scaffoldBackgroundColor
  // Type: Color?
  // Default: null
  scaffoldBackgroundColor: null,

  // 5. barBackgroundColor
  // Type: Color?
  // Default: null
  barBackgroundColor: null,

  // 6. textTheme
  // Type: CupertinoTextThemeData?
  // Default: null
  textTheme: null,

  // 7. applyThemeToAll
  // Type: bool?
  // Default: null
  applyThemeToAll: null,

  // 8. primaryColorBrightness
  // Type: Brightness?
  // Default: null
  primaryColorBrightness: null,

  // 9. selectionHandleColor
  // Type: Color?
  // Default: null
  selectionHandleColor: null,
);


📌 C. Brightness Enum

enum Brightness {
  dark,
  light,
}

   - Brightness.light: Light appearance ব্যবহার করে।
   - Brightness.dark: Dark appearance ব্যবহার করে।


================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. CupertinoThemeData

   কাজ:
       - Cupertino Widget-এর theme নির্ধারণ করে।

   গুরুত্বপূর্ণ Properties:
       - brightness
       - primaryColor
       - primaryContrastingColor
       - scaffoldBackgroundColor
       - barBackgroundColor
       - textTheme
       - applyThemeToAll

📌 B. CupertinoTheme

   গুরুত্বপূর্ণ Methods:

       CupertinoTheme.of(context)

   কাজ:
       - বর্তমান BuildContext থেকে CupertinoThemeData সংগ্রহ করে।

📌 C. CupertinoPageScaffold

   কাজ:
       - Cupertino-style page-এর basic structure তৈরি করে।

   গুরুত্বপূর্ণ Properties:
       - key
       - navigationBar
       - backgroundColor
       - resizeToAvoidBottomInset
       - child

📌 D. CupertinoNavigationBar

   কাজ:
       - Cupertino-style navigation bar তৈরি করে।

   গুরুত্বপূর্ণ Properties:
       - leading
       - automaticallyImplyLeading
       - automaticallyImplyTitle
       - middle
       - trailing
       - backgroundColor
       - border
       - brightness
       - padding
       - transitionBetweenRoutes

📌 E. CupertinoButton

   কাজ:
       - Cupertino-style button তৈরি করে।

   গুরুত্বপূর্ণ Properties:
       - child
       - onPressed
       - color
       - padding
       - borderRadius
       - disabledColor
       - minimumSize

📌 F. CupertinoColors

   কাজ:
       - Cupertino Design-এর predefined color সরবরাহ করে।

   গুরুত্বপূর্ণ Colors:
       - activeBlue
       - activeGreen
       - activeOrange
       - systemBackground
       - secondarySystemBackground
       - label
       - secondaryLabel
       - separator

📌 G. Navigator

   কাজ:
       - Application-এর route navigation পরিচালনা করে।

   গুরুত্বপূর্ণ Methods:

       Navigator.push()
       Navigator.pop()
       Navigator.pushNamed()
       Navigator.pushReplacement()

📌 H. Locale

   কাজ:
       - Application-এর ভাষা ও অঞ্চল নির্ধারণ করে।

   Example:

       const Locale('bn', 'BD')

📌 I. WidgetsApp

   কাজ:
       - Flutter-এর low-level application root widget।

📌 J. CupertinoTextThemeData

   কাজ:
       - Cupertino Widget-এর text style নির্ধারণ করে।


================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic CupertinoApp

CupertinoApp(
  home: CupertinoPageScaffold(
    child: Center(
      child: Text('Hello Cupertino'),
    ),
  ),
);


📌 B. CupertinoApp with Navigation Bar

CupertinoApp(
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: Text('Home'),
    ),
    child: Center(
      child: Text('Home Page'),
    ),
  ),
);


📌 C. CupertinoApp with Dark Theme

CupertinoApp(
  theme: const CupertinoThemeData(
    brightness: Brightness.dark,
  ),
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: Text('Dark Mode'),
    ),
    child: Center(
      child: Text('Dark Theme'),
    ),
  ),
);


📌 D. CupertinoApp with Custom Primary Color

CupertinoApp(
  theme: const CupertinoThemeData(
    primaryColor: CupertinoColors.activeGreen,
  ),
  home: CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(
      middle: Text('Custom Theme'),
    ),
    child: Center(
      child: CupertinoButton(
        onPressed: () {},
        child: Text('Press Me'),
      ),
    ),
  ),
);


📌 E. CupertinoApp with Routes

CupertinoApp(
  initialRoute: '/',
  routes: {
    '/': (context) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text('Home'),
          ),
          child: Center(
            child: Text('Home Page'),
          ),
        ),
    '/about': (context) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text('About'),
          ),
          child: Center(
            child: Text('About Page'),
          ),
        ),
  },
);


📌 F. CupertinoApp with Bangla Locale

CupertinoApp(
  locale: const Locale('bn', 'BD'),
  supportedLocales: const [
    Locale('en', 'US'),
    Locale('bn', 'BD'),
  ],
  home: CupertinoPageScaffold(
    child: Center(
      child: Text('বাংলা অ্যাপ্লিকেশন'),
    ),
  ),
);


📌 G. Hide Debug Banner

CupertinoApp(
  debugShowCheckedModeBanner: false,
  home: CupertinoPageScaffold(
    child: Center(
      child: Text('No Debug Banner'),
    ),
  ),
);


================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

📌 Application Widgets:
   - CupertinoApp
   - WidgetsApp
   - MaterialApp

📌 Cupertino Page Structure:
   - CupertinoPageScaffold
   - CupertinoNavigationBar
   - CupertinoTabScaffold
   - CupertinoTabBar

📌 Cupertino Controls:
   - CupertinoButton
   - CupertinoSwitch
   - CupertinoSlider
   - CupertinoTextField
   - CupertinoPicker

📌 Theme:
   - CupertinoTheme
   - CupertinoThemeData
   - CupertinoTextThemeData
   - CupertinoColors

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

📌 Core Classes:
   - Widget
   - StatelessWidget
   - StatefulWidget
   - BuildContext


================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

1. একটি সাধারণ CupertinoApp তৈরি করো।

2. CupertinoApp-এর home property-তে CupertinoPageScaffold ব্যবহার করো।

3. CupertinoPageScaffold-এর মধ্যে CupertinoNavigationBar যোগ করো।

4. CupertinoNavigationBar-এর middle property-তে Text ব্যবহার করো।

5. child property ব্যবহার করে Center-এর মধ্যে Text প্রদর্শন করো।

6. CupertinoThemeData ব্যবহার করে Dark Theme তৈরি করো।

7. primaryColor পরিবর্তন করে পরীক্ষা করো।

8. CupertinoButton ব্যবহার করে একটি Button তৈরি করো।

9. routes ব্যবহার করে Home এবং About Page তৈরি করো।

10. supportedLocales-এ English এবং Bangla যোগ করো।

11. debugShowCheckedModeBanner false করে পরীক্ষা করো।

12. MaterialApp এবং CupertinoApp-এর মধ্যে পার্থক্য লেখো।

================================================================================
*/
