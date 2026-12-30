// File: 04.Theme_platform.dart
import 'package:flutter/material.dart';

void main() => runApp(const ThemePlatformDemoApp());

class ThemePlatformDemoApp extends StatelessWidget {
  const ThemePlatformDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Platform Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const ThemePlatformHomePage(),
    );
  }
}

class ThemePlatformHomePage extends StatelessWidget {
  const ThemePlatformHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme & Platform Awareness'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getPlatformIcon(platform),
                        size: 64,
                        color: Colors.deepPurple,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Current Platform: ${_getPlatformName(platform)}',
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Theme Mode: ${isDark ? "Dark" : "Light"}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'TargetPlatform enum: ${platform.name}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Builder(
                builder: (context) {
                  // Demonstrates platform-aware widget selection
                  switch (Theme.of(context).platform) {
                    case TargetPlatform.iOS:
                    case TargetPlatform.macOS:
                      return _buildCupertinoStyleCard(context);
                    case TargetPlatform.android:
                    case TargetPlatform.fuchsia:
                    case TargetPlatform.linux:
                    case TargetPlatform.windows:
                      return _buildMaterialStyleCard(context);
                    default:
                      return _buildMaterialStyleCard(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCupertinoStyleCard(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.phone_iphone, color: Colors.blue, size: 32),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('iOS/macOS Style', style: Theme.of(context).textTheme.titleMedium),
                Text('Uses Cupertino widgets for native feel', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialStyleCard(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.android, color: Colors.green, size: 32),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Android/Other Style', style: Theme.of(context).textTheme.titleMedium),
                Text('Uses Material widgets for native feel', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getPlatformIcon(TargetPlatform platform) {
    switch (platform) {
      case TargetPlatform.iOS:
        return Icons.phone_iphone;
      case TargetPlatform.macOS:
        return Icons.laptop_mac;
      case TargetPlatform.android:
        return Icons.android;
      case TargetPlatform.windows:
        return Icons.desktop_windows;
      case TargetPlatform.linux:
        return Icons.computer;
      case TargetPlatform.fuchsia:
        return Icons.developer_board;
      default:
        return Icons.device_unknown;
    }
  }

  String _getPlatformName(TargetPlatform platform) {
    switch (platform) {
      case TargetPlatform.iOS:
        return 'iOS';
      case TargetPlatform.macOS:
        return 'macOS';
      case TargetPlatform.android:
        return 'Android';
      case TargetPlatform.windows:
        return 'Windows';
      case TargetPlatform.linux:
        return 'Linux';
      case TargetPlatform.fuchsia:
        return 'Fuchsia';
      default:
        return 'Unknown';
    }
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Theme & Platform Awareness)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 Builder + Platform Checks ]

📌 মূল ধারণা ও ভূমিকা:
1. উদ্দেশ্য (Purpose):
   - Theme.of(context) দিয়ে current theme (colors, typography, brightness) অ্যাক্সেস করা
   - Theme.of(context).platform দিয়ে runtime platform (iOS, Android, Web, etc.) detect করা
   - Platform-aware UI decisions নেওয়া (Material vs Cupertino widgets)
   - Responsive design based on platform conventions

2. কীভাবে কাজ করে (How it works):
   - MaterialApp internally wraps app with Theme & MediaQuery
   - Theme.of(context) looks up the Theme ancestor widget in the widget tree
   - ThemeData.platform returns TargetPlatform enum (iOS, android, macOS, windows, linux, fuchsia)
   - ThemeData.brightness returns Brightness.light or Brightness.dark
   - Builder widget provides a new BuildContext to access Theme at that point

3. প্ল্যাটফর্ম-অ্যোয়ার ডিজাইন প্যাটার্ন (Platform-Aware Design Patterns):
   - iOS/macOS: CupertinoNavigationBar, CupertinoButton, CupertinoSlider, CupertinoSwitch
   - Android/Other: AppBar, ElevatedButton, Slider, Switch (Material 3)
   - Adaptive widgets: adaptive_dialog, adaptive_navigation packages

4. ব্যবহারের ক্ষেত্রে (Use Cases):
   - Cross-platform apps needing native look/feel
   - Platform-specific navigation patterns (bottom tabs vs nav rail)
   - Platform-specific interactions (swipe back on iOS, back button on Android)
   - Theme switching (light/dark/system)

================================================================================
*/

/*
================================================================================
SECTION 3: Theme & Platform - ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
ThemeData (from Theme.of(context)) – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
/*
  // ColorScheme & Colors
  ColorScheme colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // M3 default
  Brightness brightness: Brightness.light,
  Color primaryColor: Color(0xFF2196F3),
  Color primaryColorLight: Color(0xFF64B5F6),
  Color primaryColorDark: Color(0xFF1976D2),
  Color accentColor: Color(0xFFFF4081), // deprecated, use colorScheme.secondary
  Color canvasColor: Color(0xFFFAFAFA),
  Color scaffoldBackgroundColor: Color(0xFFFAFAFA),
  Color bottomAppBarColor: Color(0xFFFFFFFF),
  Color cardColor: Color(0xFFFFFFFF),
  Color dividerColor: Color(0x1F000000), // 12% black
  Color focusColor: Color(0x1F000000), // 12% black
  Color hoverColor: Color(0x0F000000), // 6% black
  Color highlightColor: Color(0x0F000000), // 6% black
  Color splashColor: Color(0x1F000000), // 12% black
  Color splashFactory: InkRipple.splashFactory,
  Color secondaryHeaderColor: Color(0xFFF5F5F5),
  Color unselectedWidgetColor: Color(0xB3000000), // 70% black
  Color disabledColor: Color(0x61000000), // 38% black
  Color errorColor: Color(0xFFB00020),

  // Typography (TextTheme)
  TextTheme textTheme: TextTheme(
    displayLarge: TextStyle(fontSize: 57, fontWeight: FontWeight.w400, letterSpacing: -0.25),
    displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.w400),
    displaySmall: TextStyle(fontSize: 36, fontWeight: FontWeight.w400),
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w400),
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, letterSpacing: 0),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.5),
    labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.5),
  ),

  // InputDecorationTheme
  InputDecorationTheme inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(),
    filled: false,
    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
  ),

  // Component Themes
  AppBarTheme appBarTheme: AppBarTheme(
    elevation: 4,
    centerTitle: false,
    titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
    toolbarTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    iconTheme: IconThemeData(color: Colors.black, size: 24),
    actionsIconTheme: IconThemeData(color: Colors.black, size: 24),
    toolbarHeight: kToolbarHeight,
    leadingWidth: 56,
    shadowColor: Colors.black,
    surfaceTintColor: null,
    scrolledUnderElevation: 4,
  ),

  BottomNavigationBarThemeData bottomNavigationBarTheme: BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    selectedItemColor: null,
    unselectedItemColor: null,
    backgroundColor: null,
    elevation: 8,
    selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    unselectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    showSelectedLabels: true,
    showUnselectedLabels: true,
    iconSize: 24,
    selectedIconTheme: IconThemeData(size: 24),
    unselectedIconTheme: IconThemeData(size: 24),
    landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
  ),

  NavigationBarThemeData navigationBarTheme: NavigationBarThemeData(
    height: 70,
    elevation: 0,
    indicatorColor: Color(0x3D000000), // 24% opacity
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.blue);
      }
      return TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.grey);
    }),
    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return IconThemeData(color: Colors.blue, size: 24);
      }
      return IconThemeData(color: Colors.grey, size: 24);
    }),
    backgroundColor: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
  ),

  NavigationRailThemeData navigationRailTheme: NavigationRailThemeData(
    elevation: 0,
    indicatorColor: Color(0x3D000000),
    labelType: NavigationRailLabelType.none,
    selectedIconTheme: IconThemeData(size: 24),
    unselectedIconTheme: IconThemeData(size: 24),
    minWidth: 72,
    minExtendedWidth: 216,
    extended: false,
    backgroundColor: null,
    surfaceTintColor: null,
    shadowColor: Colors.black,
  ),

  DrawerThemeData drawerTheme: DrawerThemeData(
    elevation: 16,
    shape: RoundedRectangleBorder(),
    backgroundColor: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
    scrimColor: Color(0x99000000), // 60% black
    width: 304,
  ),

  BottomSheetThemeData bottomSheetTheme: BottomSheetThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    clipBehavior: Clip.none,
    backgroundColor: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
    modalBackgroundColor: Colors.white,
    dragHandleColor: Colors.grey,
    showDragHandle: false,
    enableDrag: true,
    isScrollControlled: false,
    constraints: BoxConstraints(minWidth: double.infinity),
  ),

  FloatingActionButtonThemeData floatingActionButtonTheme: FloatingActionButtonThemeData(
    elevation: 6,
    focusElevation: 6,
    hoverElevation: 8,
    highlightElevation: 12,
    backgroundColor: ColorScheme.primary,
    foregroundColor: ColorScheme.onPrimary,
    focusColor: null,
    hoverColor: null,
    splashColor: null,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    extendedIconLabelSpacing: 8,
    iconSize: 24,
    largeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    largeSizeConstraints: BoxConstraints(minWidth: 96, minHeight: 48),
    smallSizeConstraints: BoxConstraints(minWidth: 40, minHeight: 40),
    extendedPadding: EdgeInsets.symmetric(horizontal: 24),
    enableFeedback: true,
  ),

  CardTheme cardTheme: CardTheme(
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: EdgeInsets.all(4),
    clipBehavior: Clip.none,
    color: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
  ),

  ChipThemeData chipTheme: ChipThemeData(
    backgroundColor: Color(0x1F000000),
    deleteIconColor: Color(0xB3000000),
    disabledColor: Color(0x0F000000),
    selectedColor: Color(0x3D000000),
    secondarySelectedColor: Color(0x3D000000),
    padding: EdgeInsets.all(4),
    labelStyle: TextStyle(fontSize: 14, color: Colors.black),
    secondaryLabelStyle: TextStyle(fontSize: 14, color: Colors.white),
    brightness: Brightness.light,
    elevation: 0,
    pressElevation: 0,
    shape: StadiumBorder(),
    side: BorderSide.none,
    iconTheme: IconThemeData(size: 18),
    checkmarkColor: Colors.white,
  ),

  DialogTheme dialogTheme: DialogTheme(
    elevation: 24,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    backgroundColor: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
    titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black),
    contentTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),
    alignment: Alignment.center,
    insetPadding: EdgeInsets.symmetric(horizontal: 40, vertical: 24),
    clipBehavior: Clip.none,
  ),

  PopupMenuThemeData popupMenuTheme: PopupMenuThemeData(
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    color: Colors.white,
    surfaceTintColor: null,
    shadowColor: Colors.black,
    textStyle: TextStyle(fontSize: 14, color: Colors.black),
    labelTextStyle: WidgetStateProperty.all(TextStyle(fontSize: 14, color: Colors.black)),
    iconColor: Colors.black,
    enableFeedback: true,
  ),

  MenuThemeData menuTheme: MenuThemeData(
    style: MenuStyle(
      backgroundColor: WidgetStateProperty.all(Colors.white),
      elevation: WidgetStateProperty.all(8),
      shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      padding: WidgetStateProperty.all(EdgeInsets.zero),
      maximumSize: WidgetStateProperty.all(Size.infinite),
      minimumSize: WidgetStateProperty.all(Size.zero),
      visualDensity: WidgetStateProperty.all(VisualDensity.standard),
    ),
  ),

  ProgressIndicatorThemeData progressIndicatorTheme: ProgressIndicatorThemeData(
    color: null, // uses colorScheme.primary
    linearTrackColor: null,
    circularTrackColor: null,
    refreshBackgroundColor: null,
    linearMinHeight: 4,
  ),

  SliderThemeData sliderTheme: SliderThemeData(
    activeTrackColor: null,
    inactiveTrackColor: null,
    disabledActiveTrackColor: null,
    disabledInactiveTrackColor: null,
    thumbColor: null,
    disabledThumbColor: null,
    overlayColor: null,
    valueIndicatorColor: null,
    valueIndicatorTextStyle: TextStyle(fontSize: 12, color: Colors.white),
    trackHeight: 4,
    thumbShape: RoundSliderThumbShape(),
    overlayShape: RoundSliderOverlayShape(),
    valueIndicatorShape: PaddleSliderValueIndicatorShape(),
    showValueIndicator: ShowValueIndicator.onlyForDiscrete,
    minThumbSeparation: 0,
    rangeThumbShape: RoundRangeSliderThumbShape(),
    rangeValueIndicatorShape: PaddleRangeSliderValueIndicatorShape(),
    tickMarkShape: RoundSliderTickMarkShape(),
    activeTickMarkColor: null,
    inactiveTickMarkColor: null,
  ),

  TabBarTheme tabBarTheme: TabBarTheme(
    indicatorColor: null,
    indicatorSize: TabBarIndicatorSize.tab,
    indicatorWeight: 2,
    indicator: null,
    labelColor: null,
    unselectedLabelColor: null,
    labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    unselectedLabelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
    overlayColor: null,
    splashFactory: InkRipple.splashFactory,
    dividerColor: null,
    dividerHeight: 1,
    physics: ClampingScrollPhysics(),
    dragStartBehavior: DragStartBehavior.start,
    mouseCursor: SystemMouseCursors.click,
    enableFeedback: true,
  ),

  TooltipThemeData tooltipTheme: TooltipThemeData(
    decoration: BoxDecoration(
      color: Color(0xDE000000),
      borderRadius: BorderRadius.circular(8),
    ),
    textStyle: TextStyle(fontSize: 12, color: Colors.white, height: 1.5),
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    margin: EdgeInsets.zero,
    verticalOffset: 24,
    preferBelow: true,
    excludeFromSemantics: false,
    enableFeedback: true,
    triggerMode: TooltipTriggerMode.longPress,
  ),

  SnackBarThemeData snackBarTheme: SnackBarThemeData(
    backgroundColor: Color(0xDE323232),
    actionTextColor: Colors.blueAccent,
    contentTextStyle: TextStyle(fontSize: 14, color: Colors.white),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    behavior: SnackBarBehavior.fixed,
    elevation: 6,
    width: 288,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    actionOverflowThreshold: 0.25,
    dismissDirection: DismissDirection.horizontal,
    showCloseIcon: false,
    closeIconColor: Colors.white70,
  ),

  MaterialTapTargetSize materialTapTargetSize: MaterialTapTargetSize.padded,
  VisualDensity visualDensity: VisualDensity.standard,
  bool useMaterial3: true,
  String fontFamily: 'Roboto',
  String fontFamilyFallback: null,
  TargetPlatform platform: TargetPlatform.android, // default, overridden by platform
  bool applyElevationOverlayOnDark: true,
  PageTransitionsTheme pageTransitionsTheme: PageTransitionsTheme(
    builders: <TargetPlatform, PageTransitionsBuilder>{
      TargetPlatform.android: ZoomPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: ZoomPageTransitionsBuilder(),
      TargetPlatform.linux: ZoomPageTransitionsBuilder(),
      TargetPlatform.fuchsia: ZoomPageTransitionsBuilder(),
    },
  ),
*/
*/

/*
================================================================================
SECTION 4: TargetPlatform – ALL VALUES
================================================================================
/*
enum TargetPlatform {
  android,      // Android phones, tablets, ChromeOS
  iOS,          // iPhone, iPad
  macOS,        // macOS desktop
  windows,      // Windows desktop
  linux,        // Linux desktop
  fuchsia,      // Google Fuchsia OS
}
*/
*/

/*
================================================================================
SECTION 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔹 Practice Snippet 1: Platform-Adaptive AppBar
------------------------------------------------
AppBar(
  title: const Text('Adaptive Title'),
  leading: Platform.isIOS ? null : Icon(Icons.menu), // iOS uses swipe back
  actions: [
    IconButton(
      icon: Icon(Platform.isIOS ? Icons.ios_share : Icons.share),
      onPressed: () {},
    ),
  ],
)

🔹 Practice Snippet 2: Theme-Aware Colors
------------------------------------------
Container(
  color: Theme.of(context).colorScheme.surfaceContainerHighest,
  child: Text(
    'Adapts to light/dark',
    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    ),
  ),
)

🔹 Practice Snippet 3: Platform-Specific Navigation
----------------------------------------------------
Widget buildNavigation(BuildContext context) {
  final platform = Theme.of(context).platform;
  if (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(items: [...]),
      tabBuilder: (context, index) => pages[index],
    );
  }
  return Scaffold(
    bottomNavigationBar: NavigationBar(destinations: [...]),
    body: pages[currentIndex],
  );
}

🔹 Related Widgets & Classes:
-----------------------------
- MediaQuery.of(context) – screen size, orientation, devicePixelRatio, platformBrightness
- WidgetsBinding.instance.platformDispatcher – platform info without context
- ThemeData – complete theming configuration
- ColorScheme – semantic color system (M3)
- TargetPlatform – enum for platform detection
- Platform (dart:io) – compile-time platform detection (not for web)
- kIsWeb (package:flutter/foundation.dart) – web detection
- defaultTargetPlatform – default platform for current build
- CupertinoTheme – iOS-style theming
- AdaptiveLayout packages: adaptive_dialog, adaptive_navigation, flutter_platform_widgets

🔹 Practice Tasks:
------------------
1. Create a widget that shows Material button on Android and Cupertino button on iOS
2. Build a theme switcher (Light/Dark/System) using ThemeMode
3. Implement platform-adaptive bottom navigation (NavigationBar vs CupertinoTabBar)
4. Create a card that uses Theme.colorScheme for all colors (no hardcoded colors)
5. Build a settings page that adapts layout based on platform (list vs grouped)
6. Use MediaQuery.platformBrightness to detect system dark mode
7. Create a custom ThemeExtension for brand-specific tokens
*/

// End of file

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Theme platform)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Theme platform ]

📌 Theme platform-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Theme platform কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `primarySwatch`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `useMaterial3`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `elevation`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `size`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - API / configuration বোঝা
   - Parent-child relationship ও constraints
   - Layout, rendering অথবা interaction-এর প্রভাব
   - Responsive behavior ও edge-case handling
   - Accessibility এবং performance বিবেচনা

4. Child Relationship:
   - এটি Widget হলে child/children গ্রহণ করে কি না তা constructor অনুযায়ী নির্ধারিত হয়।
   - Helper, enum বা controller হলে নিজে Widget tree-তে child node তৈরি করে না।
   - Parent widget-এর মাধ্যমে UI tree-তে ব্যবহার করা হয়।

5. State Management:
   - নিজে stateful হলে controller/state lifecycle ও dispose করার নিয়ম মানতে হবে।
   - অন্যথায় parent state, callback বা controller-এর মাধ্যমে পরিবর্তন নিয়ন্ত্রণ করা হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Theme platform-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. THEME PLATFORM – API / CONFIGURATION REFERENCE
================================================================================

Theme platform:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. primarySwatch: এই ফাইলে ব্যবহৃত named argument
  // 4. useMaterial3: এই ফাইলে ব্যবহৃত named argument
  // 5. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. padding: এই ফাইলে ব্যবহৃত named argument
  // 8. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 9. elevation: এই ফাইলে ব্যবহৃত named argument
  // 10. size: এই ফাইলে ব্যবহৃত named argument
  // 11. color: এই ফাইলে ব্যবহৃত named argument
  // 12. height: এই ফাইলে ব্যবহৃত named argument
  // 13. Platform: এই ফাইলে ব্যবহৃত named argument
  // 14. style: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – THEMEDATA
================================================================================

ThemeData:
  // এই ফাইলে শনাক্ত companion/configuration type: ThemeData
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `Theme platform`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, primarySwatch, useMaterial3, backgroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Theme platform, ThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Theme platform-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
