import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: const AdaptiveNavBarExample(),
    );
  }
}

class AdaptiveNavBarExample extends StatelessWidget {
  const AdaptiveNavBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    final TargetPlatform platform = Theme.of(context).platform;

    if (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS) {
      return const CupertinoNavBarPage();
    }

    return const MaterialNavBarPage();
  }
}

class MaterialNavBarPage extends StatelessWidget {
  const MaterialNavBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Material AppBar'),
        actions: [
          IconButton(
            onPressed: () => debugPrint('Navigation action 1 pressed'),
            icon: const Icon(Icons.search),
            tooltip: 'Search',
          ),
          IconButton(
            onPressed: () => debugPrint('Navigation action 2 pressed'),
            icon: const Icon(Icons.more_vert),
            tooltip: 'More options',
          ),
        ],
      ),
      body: const Center(
        child: Text('Material Navigation Bar', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}

class CupertinoNavBarPage extends StatelessWidget {
  const CupertinoNavBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Cupertino Navigation Bar'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => debugPrint('Navigation action 3 pressed'),
          child: const Icon(CupertinoIcons.back),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => debugPrint('Navigation action 4 pressed'),
          child: const Icon(CupertinoIcons.search),
        ),
      ),
      child: const Center(
        child: Text('Cupertino Navigation Bar', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে platform অনুযায়ী Material ও Cupertino navigation bar
নির্বাচন করা হয়েছে।

Android / Windows / Linux:
  MaterialApp
    └── Scaffold
         ├── AppBar
         └── Body

iOS / macOS:
  MaterialApp
    └── CupertinoPageScaffold
         ├── CupertinoNavigationBar
         └── Child

Material Navigation Bar:
  - AppBar
  - IconButton
  - Material design

Cupertino Navigation Bar:
  - CupertinoNavigationBar
  - CupertinoButton
  - iOS design

Theme.of(context).platform ব্যবহার করে বর্তমান platform শনাক্ত করা হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. main()

   Application-এর entry point।
   runApp() দিয়ে MyApp widget চালু করে।

2. MyApp

   Application-এর root widget।

3. MaterialApp

   Material application-এর configuration এবং navigation environment
   তৈরি করে।

4. AdaptiveNavBarExample

   Platform অনুযায়ী উপযুক্ত navigation page নির্বাচন করে।

5. Theme.of(context).platform

   বর্তমান application theme-এর TargetPlatform value প্রদান করে।

6. TargetPlatform.iOS

   iOS platform শনাক্ত করে।

7. TargetPlatform.macOS

   macOS platform শনাক্ত করে।

8. MaterialNavBarPage

   Material navigation interface তৈরি করে।

9. Scaffold

   Material page-এর basic visual structure তৈরি করে।

10. AppBar

    Material application-এর উপরের navigation এবং action bar তৈরি করে।

11. actions

    AppBar-এর ডান পাশে action widgets প্রদর্শন করে।

12. IconButton

    Search এবং More options action প্রদর্শন করে।

13. CupertinoNavBarPage

    Cupertino navigation interface তৈরি করে।

14. CupertinoPageScaffold

    Cupertino page-এর basic visual structure তৈরি করে।

15. navigationBar

    Cupertino page-এর navigation bar নির্ধারণ করে।

16. CupertinoNavigationBar

    iOS-style navigation bar তৈরি করে।

17. middle

    Navigation bar-এর মাঝখানে title প্রদর্শন করে।

18. leading

    Navigation bar-এর বাম পাশে widget প্রদর্শন করে।

19. trailing

    Navigation bar-এর ডান পাশে widget প্রদর্শন করে।

20. CupertinoButton

    Cupertino-style button তৈরি করে।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

Material AppBar কী?

AppBar হলো Material Design-এর top application bar।

এটি সাধারণত Scaffold-এর appBar property-তে ব্যবহার করা হয়।

প্রধান কাজ:
  - Page title প্রদর্শন।
  - Navigation action প্রদর্শন।
  - Search বা অন্যান্য action রাখা।
  - Leading icon বা back button প্রদর্শন।
  - Application-এর top-level navigation support করা।

CupertinoNavigationBar কী?

CupertinoNavigationBar হলো iOS-style navigation bar।

এটি সাধারণত CupertinoPageScaffold-এর navigationBar property-তে
ব্যবহার করা হয়।

প্রধান কাজ:
  - iOS-style page title প্রদর্শন।
  - Leading navigation action প্রদর্শন।
  - Trailing action প্রদর্শন।
  - Cupertino visual design অনুসরণ করা।

Material AppBar বনাম CupertinoNavigationBar:

Material AppBar:
  - Material Design অনুসরণ করে।
  - Scaffold-এর appBar property-তে ব্যবহৃত হয়।
  - actions property ব্যবহার করে একাধিক action রাখা যায়।
  - Material widgets-এর সঙ্গে কাজ করে।

CupertinoNavigationBar:
  - iOS visual design অনুসরণ করে।
  - CupertinoPageScaffold-এর navigationBar property-তে ব্যবহৃত হয়।
  - leading, middle এবং trailing ব্যবহার করে layout তৈরি করে।
  - Cupertino widgets-এর সঙ্গে কাজ করে।

Platform Adaptive Navigation:

Adaptive navigation বলতে platform অনুযায়ী উপযুক্ত UI pattern
নির্বাচন করাকে বোঝায়।

উদাহরণ:

  Android  → Material AppBar
  Windows  → Material AppBar
  Linux    → Material AppBar
  iOS      → CupertinoNavigationBar
  macOS    → CupertinoNavigationBar

গুরুত্বপূর্ণ বিষয়:

Theme.of(context).platform application-এর configured platform
অনুসারে value দেয়।

এটি সবসময় physical device-এর platform শনাক্ত করার সমান নয়।

MaterialApp-এর পরিবর্তে সম্পূর্ণ Cupertino application তৈরি করতে
CupertinoApp ব্যবহার করা যায়।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. AppBar

Material Design top application bar।

গুরুত্বপূর্ণ properties:

- leading
- automaticallyImplyLeading
- title
- actions
- flexibleSpace
- bottom
- elevation
- scrolledUnderElevation
- shadowColor
- surfaceTintColor
- backgroundColor
- foregroundColor
- iconTheme
- actionsIconTheme
- primary
- centerTitle
- excludeHeaderSemantics
- titleSpacing
- toolbarOpacity
- bottomOpacity
- toolbarHeight
- leadingWidth
- toolbarTextStyle
- titleTextStyle
- systemOverlayStyle
- shape
- clipBehavior
- notificationPredicate
- forceMaterialTransparency

B. CupertinoNavigationBar

iOS-style navigation bar।

গুরুত্বপূর্ণ properties:

- leading
- automaticallyImplyLeading
- automaticallyImplyMiddle
- previousPageTitle
- middle
- trailing
- border
- backgroundColor
- brightness
- padding
- transitionBetweenRoutes
- heroTag
- bottom
- brightness
- automaticBackgroundVisibility
- enableBackgroundFilterBlur
- largeTitle

C. CupertinoSliverNavigationBar

Large-title সহ sliver-based Cupertino navigation bar।

গুরুত্বপূর্ণ properties:

- leading
- automaticallyImplyLeading
- automaticallyImplyTitle
- previousPageTitle
- middle
- largeTitle
- trailing
- border
- backgroundColor
- brightness
- padding
- transitionBetweenRoutes
- heroTag
- bottom
- stretch
- alwaysShowMiddle
- largeExpanded
- largeTitleTextStyle
- middleTextStyle

D. CupertinoPageScaffold

Cupertino page layout তৈরি করে।

গুরুত্বপূর্ণ properties:

- navigationBar
- backgroundColor
- resizeToAvoidBottomInset
- child

================================================================================
05. RELATED API REFERENCE
================================================================================

A. MaterialApp

Material application-এর root widget।

গুরুত্বপূর্ণ properties:

- home
- routes
- initialRoute
- onGenerateRoute
- theme
- darkTheme
- themeMode
- debugShowCheckedModeBanner
- builder
- locale
- supportedLocales

B. CupertinoApp

Cupertino application-এর root widget।

গুরুত্বপূর্ণ properties:

- home
- routes
- initialRoute
- onGenerateRoute
- theme
- builder
- locale
- supportedLocales
- debugShowCheckedModeBanner

C. Scaffold

Material page structure তৈরি করে।

গুরুত্বপূর্ণ properties:

- appBar
- body
- drawer
- endDrawer
- floatingActionButton
- bottomNavigationBar
- bottomSheet
- backgroundColor
- resizeToAvoidBottomInset

D. CupertinoPageScaffold

Cupertino page structure তৈরি করে।

গুরুত্বপূর্ণ properties:

- navigationBar
- backgroundColor
- resizeToAvoidBottomInset
- child

E. TargetPlatform

Flutter-এর supported target platform নির্দেশ করে।

গুরুত্বপূর্ণ enum values:

- android
- fuchsia
- iOS
- linux
- macOS
- windows

F. Theme

Material application-এর theme access করতে ব্যবহৃত হয়।

গুরুত্বপূর্ণ properties:

- platform
- colorScheme
- appBarTheme
- iconTheme
- textTheme

G. IconButton

Material icon-based button।

গুরুত্বপূর্ণ properties:

- icon
- onPressed
- tooltip
- iconSize
- color
- padding
- alignment
- constraints

H. CupertinoButton

Cupertino-style button।

গুরুত্বপূর্ণ properties:

- child
- onPressed
- color
- disabledColor
- padding
- borderRadius
- minSize
- pressedOpacity
- alignment

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. AppBar-এর title পরিবর্তন করুন।

2. AppBar-এর centerTitle true এবং false করে পরীক্ষা করুন।

3. AppBar-এর backgroundColor পরিবর্তন করুন।

4. AppBar-এর leading property ব্যবহার করে custom icon যোগ করুন।

5. AppBar-এর actions-এ তিনটি IconButton যোগ করুন।

6. CupertinoNavigationBar-এর middle পরিবর্তন করুন।

7. CupertinoNavigationBar-এর leading এবং trailing পরিবর্তন করুন।

8. CupertinoNavigationBar-এর backgroundColor পরিবর্তন করুন।

9. CupertinoNavigationBar-এর border পরিবর্তন করে দেখুন।

10. CupertinoSliverNavigationBar ব্যবহার করে large title তৈরি করুন।

11. MaterialApp-এর পরিবর্তে CupertinoApp ব্যবহার করে আলাদা
    application তৈরি করুন।

12. Android এবং iOS platform অনুযায়ী navigation bar পরীক্ষা করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Material:
  - AppBar
  - Scaffold
  - MaterialApp
  - IconButton
  - PreferredSizeWidget
  - AppBarTheme
  - NavigationToolbar

Cupertino:
  - CupertinoNavigationBar
  - CupertinoSliverNavigationBar
  - CupertinoPageScaffold
  - CupertinoApp
  - CupertinoButton
  - CupertinoNavigationBarBackButton

Platform:
  - TargetPlatform
  - Theme
  - ThemeData
  - BuildContext

Layout:
  - Center
  - Column
  - SizedBox
  - Padding
  - SafeArea

================================================================================
08. PRACTICE TASKS
================================================================================

1. Material AppBar তৈরি করে title প্রদর্শন করুন।

2. AppBar-এর leading property দিয়ে back button তৈরি করুন।

3. AppBar-এর actions property দিয়ে Search এবং Settings button যোগ করুন।

4. CupertinoNavigationBar তৈরি করে middle title প্রদর্শন করুন।

5. CupertinoNavigationBar-এর leading এবং trailing ব্যবহার করুন।

6. Android platform-এ Material AppBar প্রদর্শন করুন।

7. iOS platform-এ CupertinoNavigationBar প্রদর্শন করুন।

8. MaterialApp এবং CupertinoApp-এর পার্থক্য লিখুন।

9. AppBar এবং CupertinoNavigationBar-এর পার্থক্য লিখুন।

10. CupertinoSliverNavigationBar ব্যবহার করে একটি large-title page তৈরি করুন।

================================================================================
*/
