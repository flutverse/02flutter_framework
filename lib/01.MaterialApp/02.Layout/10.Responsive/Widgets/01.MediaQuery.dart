import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MediaQueryPracticeApp());

class MediaQueryPracticeApp extends StatelessWidget {
  const MediaQueryPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('MediaQuery Practice')),
        body: Builder(
          builder: (context) {
            final size = MediaQuery.sizeOf(context);
            final padding = MediaQuery.paddingOf(context);
            final viewInsets = MediaQuery.viewInsetsOf(context);
            final textScaler = MediaQuery.textScalerOf(context);

            final isCompact = size.width < 600;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('View size: ${size.width.toStringAsFixed(0)} × '
                      '${size.height.toStringAsFixed(0)}'),
                  Text('Safe padding: $padding'),
                  Text('View insets: $viewInsets'),
                  Text('Text scale: ${textScaler.scale(16).toStringAsFixed(1)}'),
                  const SizedBox(height: 16),
                  if (isCompact)
                    const Text('Compact layout')
                  else
                    const Text('Wide layout'),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Open keyboard to inspect viewInsets',
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MediaQuery.sizeOf(context) current Flutter view-এর logical size দেয়।
2. MediaQuery.paddingOf(context) safe-area padding দেয়।
3. MediaQuery.viewInsetsOf(context) keyboard-এর মতো fully obscured area জানায়।
4. MediaQuery.textScalerOf(context) current accessibility text scaling strategy দেয়।
5. size.width < 600 হলে compact layout দেখানো হয়।
6. TextField focus করলে keyboard open হয়; viewInsets.bottom পরিবর্তিত হয়।
7. নির্দিষ্ট MediaQuery method ব্যবহার করায় শুধু সংশ্লিষ্ট property বদলালে widget rebuild হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – MEDIAQUERY
================================================================================

📌 MediaQuery-এর কাজ:
   - Current Flutter view/window-এর size, insets, text scaling, accessibility ও
     display-related information descendant widgets-কে সরবরাহ করে।
   - Responsive layout, keyboard-aware layout ও accessibility adaptation-এ ব্যবহার হয়।

📌 Widget type:
   - MediaQuery একটি InheritedModel।
   - এটি নিজে application state রাখে না; inherited data descendant widgets-এ সরবরাহ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. MediaQuery.of(context) সম্পূর্ণ MediaQueryData ফেরত দেয়।
   2. of() ব্যবহার করলে MediaQueryData-এর যেকোনো field পরিবর্তনে dependent widget rebuild হয়।
   3. sizeOf(), paddingOf(), viewInsetsOf() ইত্যাদি নির্দিষ্ট property-এর উপর depend করে।
   4. নির্দিষ্ট property দরকার হলে সংশ্লিষ্ট static method ব্যবহার করো।
   5. maybeOf()/maybe...Of() method ancestor না থাকলে null ফেরত দেয়।
   6. MediaQuery.sizeOf(context) view size দেয়, local parent constraints নয়।
   7. Local available space জানতে LayoutBuilder ব্যবহার করো।
   8. textScaleFactor deprecated; textScaler ব্যবহার করো।
   9. MediaQuery.fromWindow deprecated; MediaQuery.fromView ব্যবহার করো।

📌 Insets-এর পার্থক্য:
   - padding: Safe-area region-এর অবশিষ্ট inset; viewInsets দ্বারা obscured অংশ বাদ যায়।
   - viewPadding: Keyboard open/close নির্বিশেষে system safe-area inset।
   - viewInsets: Keyboard-এর মতো fully obscured region।
   - systemGestureInsets: OS gesture system input consume করতে পারে এমন edge area।

📌 শেখার লক্ষ্য:
   - View size ও local constraints-এর পার্থক্য বোঝা।
   - Keyboard ও safe-area inset ব্যবহার করা।
   - TextScaler দিয়ে accessibility support করা।
   - Specific MediaQuery dependency দিয়ে unnecessary rebuild কমানো।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MEDIAQUERY
================================================================================

📌 A. MediaQuery constructor

MediaQuery({
  Key? key,
  required MediaQueryData data,
  required Widget child,
})

1. data → MediaQueryData
   - Required।
   - Descendant widgets-এর জন্য media information সরবরাহ করে।

2. child → Widget
   - Required।
   - যে subtree MediaQueryData access করবে।

📌 B. Common static methods

1. MediaQuery.of(BuildContext context) → MediaQueryData
   - সম্পূর্ণ MediaQueryData ফেরত দেয়।
   - যেকোনো field বদলালে dependent widget rebuild হয়।

2. MediaQuery.maybeOf(BuildContext context) → MediaQueryData?
   - Ancestor না থাকলে null ফেরত দেয়।

3. MediaQuery.sizeOf(BuildContext context) → Size
   - View-এর logical size ফেরত দেয়।

4. MediaQuery.maybeSizeOf(BuildContext context) → Size?
   - Ancestor না থাকলে null ফেরত দেয়।

5. MediaQuery.widthOf(BuildContext context) → double
   - View width ফেরত দেয়।

6. MediaQuery.heightOf(BuildContext context) → double
   - View height ফেরত দেয়।

7. MediaQuery.orientationOf(BuildContext context) → Orientation
   - Current view orientation ফেরত দেয়।

8. MediaQuery.devicePixelRatioOf(BuildContext context) → double
   - Device pixel ratio ফেরত দেয়।

9. MediaQuery.textScalerOf(BuildContext context) → TextScaler
   - Current text scaling strategy ফেরত দেয়।

10. MediaQuery.paddingOf(BuildContext context) → EdgeInsets
    - Safe-area padding ফেরত দেয়।

11. MediaQuery.viewPaddingOf(BuildContext context) → EdgeInsets
    - View padding ফেরত দেয়।

12. MediaQuery.viewInsetsOf(BuildContext context) → EdgeInsets
    - Fully obscured area-এর inset ফেরত দেয়।

13. MediaQuery.systemGestureInsetsOf(BuildContext context) → EdgeInsets
    - System gesture inset ফেরত দেয়।

14. MediaQuery.platformBrightnessOf(BuildContext context) → Brightness
    - Platform light/dark preference ফেরত দেয়।

15. MediaQuery.disableAnimationsOf(BuildContext context) → bool
    - Platform animation reduce/disable preference ফেরত দেয়।

16. MediaQuery.boldTextOf(BuildContext context) → bool
    - Bold text accessibility preference ফেরত দেয়।

17. MediaQuery.highContrastOf(BuildContext context) → bool
    - High-contrast accessibility preference ফেরত দেয়।

18. MediaQuery.invertColorsOf(BuildContext context) → bool
    - Color inversion preference ফেরত দেয়।

19. MediaQuery.accessibleNavigationOf(BuildContext context) → bool
    - Accessible navigation preference ফেরত দেয়।

20. MediaQuery.alwaysUse24HourFormatOf(BuildContext context) → bool
    - 24-hour time format preference ফেরত দেয়।

📌 Additional property-specific methods:

   - MediaQuery.orientationOf(context) / maybeOrientationOf(context)
   - MediaQuery.devicePixelRatioOf(context) / maybeDevicePixelRatioOf(context)
   - MediaQuery.accessibleNavigationOf(context) / maybeAccessibleNavigationOf(context)
   - MediaQuery.alwaysUse24HourFormatOf(context) / maybeAlwaysUse24HourFormatOf(context)
   - MediaQuery.boldTextOf(context) / maybeBoldTextOf(context)
   - MediaQuery.disableAnimationsOf(context) / maybeDisableAnimationsOf(context)
   - MediaQuery.highContrastOf(context) / maybeHighContrastOf(context)
   - MediaQuery.invertColorsOf(context) / maybeInvertColorsOf(context)
   - MediaQuery.onOffSwitchLabelsOf(context) / maybeOnOffSwitchLabelsOf(context)
   - MediaQuery.reduceMotionOf(context) / maybeReduceMotionOf(context)
   - MediaQuery.supportsAnnounceOf(context) / maybeSupportsAnnounceOf(context)
   - MediaQuery.supportsShowingSystemContextMenu(context) /
     maybeSupportsShowingSystemContextMenu(context)
   - MediaQuery.navigationModeOf(context) / maybeNavigationModeOf(context)
   - MediaQuery.gestureSettingsOf(context) / maybeGestureSettingsOf(context)
   - MediaQuery.displayFeaturesOf(context) / maybeDisplayFeaturesOf(context)
   - MediaQuery.displayCornerRadiiOf(context) / maybeDisplayCornerRadiiOf(context)
   - MediaQuery.systemGestureInsetsOf(context) / maybeSystemGestureInsetsOf(context)
   - MediaQuery.maybeWidthOf(context)
   - MediaQuery.maybeTextScalerOf(context)
   - MediaQuery.maybePlatformBrightnessOf(context)
   - maybeLineHeightScaleFactorOverrideOf(), maybeLetterSpacingOverrideOf(),
     maybeWordSpacingOverrideOf(), maybeParagraphSpacingOverrideOf()

📌 Deprecated:
   - MediaQuery.textScaleFactorOf(context) → MediaQuery.textScalerOf(context) ব্যবহার করো।
   - maybeTextScaleFactorOf() → maybeTextScalerOf() ব্যবহার করো।

================================================================================
🇧🇩 4.1 MEDIAQUERYDATA – CONSTRUCTOR
================================================================================

MediaQueryData({
  Size size = Size.zero,
  double devicePixelRatio = 1.0,
  @Deprecated('Use textScaler instead.')
  double textScaleFactor = 1.0,
  TextScaler textScaler = _kUnspecifiedTextScaler, // Framework-private default sentinel
  Brightness platformBrightness = Brightness.light,
  EdgeInsets padding = EdgeInsets.zero,
  EdgeInsets viewInsets = EdgeInsets.zero,
  EdgeInsets systemGestureInsets = EdgeInsets.zero,
  EdgeInsets viewPadding = EdgeInsets.zero,
  bool alwaysUse24HourFormat = false,
  bool accessibleNavigation = false,
  bool invertColors = false,
  bool highContrast = false,
  bool onOffSwitchLabels = false,
  bool disableAnimations = false,
  bool reduceMotion = false,
  bool boldText = false,
  bool supportsAnnounce = false,
  NavigationMode navigationMode = NavigationMode.traditional,
  DeviceGestureSettings gestureSettings =
      const DeviceGestureSettings(touchSlop: kTouchSlop),
  List<DisplayFeature> displayFeatures = const <DisplayFeature>[],
  bool supportsShowingSystemContextMenu = false,
  double? lineHeightScaleFactorOverride,
  double? letterSpacingOverride,
  double? wordSpacingOverride,
  double? paragraphSpacingOverride,
  BorderRadius? displayCornerRadii,
})

📌 গুরুত্বপূর্ণ:
   - সাধারণ application-এ MediaQueryData constructor সরাসরি ব্যবহার করা খুব কম প্রয়োজন।
   - Framework সাধারণত current FlutterView থেকে MediaQueryData তৈরি করে।
   - textScaleFactor deprecated; নতুন code-এ textScaler ব্যবহার করো।

================================================================================
🇧🇩 4.2 MEDIAQUERYDATA – IMPORTANT PROPERTIES
================================================================================

1. size → Size
   - View-এর logical width ও height।

1.1 orientation → Orientation
   - size অনুযায়ী portrait বা landscape orientation ফেরত দেয়।

2. devicePixelRatio → double
   - প্রতি logical pixel-এর বিপরীতে physical pixel সংখ্যা।

3. textScaler → TextScaler
   - Accessibility text scaling strategy।

4. platformBrightness → Brightness
   - Platform-এর light/dark preference।

5. padding → EdgeInsets
   - Safe-area inset; viewInsets দ্বারা obscured অংশ বাদ দেওয়া হয়।

6. viewPadding → EdgeInsets
   - Keyboard visibility নির্বিশেষে safe-area inset।

7. viewInsets → EdgeInsets
   - Keyboard-এর মতো fully obscured region।

8. systemGestureInsets → EdgeInsets
   - System gesture-sensitive edge area।

9. alwaysUse24HourFormat → bool
   - 24-hour time format preference।

10. accessibleNavigation → bool
    - Accessibility navigation preference।

11. invertColors → bool
    - Platform color inversion preference।

12. highContrast → bool
    - High contrast preference।

13. onOffSwitchLabels → bool
    - Switch-এ on/off label দেখানোর accessibility preference।

14. disableAnimations → bool
    - Animation disable/reduce preference।

15. reduceMotion → bool
    - Reduced motion preference।

16. boldText → bool
    - Bold text preference।

17. supportsAnnounce → bool
    - Accessibility announcement support।

18. navigationMode → NavigationMode
    - Platform navigation mode।

19. gestureSettings → DeviceGestureSettings
    - View-এর gesture settings।

20. displayFeatures → List<DisplayFeature>
    - Fold/hinge/cutout-এর মতো display feature।
    - এটি populated হলে সাধারণত Android device-এর display feature তথ্য দেয়।

21. supportsShowingSystemContextMenu → bool
    - System context menu support করে কি না।

22. displayCornerRadii → BorderRadius?
    - Display corner radius information।

23. lineHeightScaleFactorOverride → double?
    - Text line-height scaling override।

24. letterSpacingOverride → double?
    - Letter spacing override।

25. wordSpacingOverride → double?
    - Word spacing override।

26. paragraphSpacingOverride → double?
    - Paragraph spacing override।

📌 Deprecated property:
   - textScaleFactor → textScaler ব্যবহার করো।

================================================================================
🇧🇩 4.3 MEDIAQUERY – OTHER CONSTRUCTORS AND METHODS
================================================================================

📌 Constructors:

1. MediaQuery.fromView({
     Key? key,
     required FlutterView view,
     required Widget child,
   })
   - নির্দিষ্ট FlutterView থেকে MediaQueryData তৈরি করে।

2. MediaQuery.removePadding({
     Key? key,
     required BuildContext context,
     bool removeLeft = false,
     bool removeTop = false,
     bool removeRight = false,
     bool removeBottom = false,
     required Widget child,
   })
   - Selected padding sides remove করে child-কে MediaQuery দিয়ে wrap করে।

3. MediaQuery.removeViewPadding(...)
   - Selected viewPadding sides remove করে।

4. MediaQuery.removeViewInsets(...)
   - Selected viewInsets sides remove করে।

📌 Deprecated constructor:
   - MediaQuery.fromWindow() → MediaQuery.fromView() ব্যবহার করো।

📌 MediaQueryData constructors and methods:

   - MediaQueryData.fromView(FlutterView view, {MediaQueryData? platformData})
     → FlutterView থেকে MediaQueryData তৈরি করে।
   - MediaQueryData.fromWindow(FlutterView window)
     → Deprecated; fromView ব্যবহার করো।
   - copyWith(...) → নির্দিষ্ট field পরিবর্তন করে নতুন MediaQueryData তৈরি করে।
   - applyTextStyleOverrides({...}) → line height/letter/word/paragraph spacing override update করে।
   - applyDisplayCornerRadii(BorderRadius? displayCornerRadii)
     → display corner radii update করে।
   - removePadding(...) → নির্দিষ্ট padding sides zero করে।
   - removeViewPadding(...) → নির্দিষ্ট viewPadding sides zero করে।
   - removeViewInsets(...) → নির্দিষ্ট viewInsets sides zero করে।
   - removeDisplayFeatures(Rect subScreen)
     → নির্দিষ্ট sub-screen-এর বাইরে থাকা display features remove করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. LayoutBuilder
   - Local parent constraints জানায়; MediaQuery view size-এর বিকল্প নয়।

2. SafeArea
   - MediaQuery padding ব্যবহার করে content safe area-তে রাখে।

3. MediaQueryData
   - MediaQuery-এর data model।

4. TextScaler
   - Nonlinear text scaling support করে।

5. DisplayFeature
   - Fold/hinge/cutout-এর মতো display feature বর্ণনা করে।

6. DeviceGestureSettings
   - Gesture recognition-এর device settings ধারণ করে।

7. Orientation
   - Portrait/Landscape orientation enum।

8. EdgeInsets
   - Insets ও padding represent করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Responsive view width

final width = MediaQuery.sizeOf(context).width;

if (width < 600) {
  // Compact layout
} else {
  // Wide layout
}

📌 B. Keyboard-aware bottom padding

Padding(
  padding: EdgeInsets.only(
    bottom: MediaQuery.viewInsetsOf(context).bottom,
  ),
  child: const TextField(),
);

📌 C. Safe-area padding

final safePadding = MediaQuery.paddingOf(context);

📌 D. Text scaling

final textScaler = MediaQuery.textScalerOf(context);

Text(
  'Accessible text',
  textScaler: textScaler,
);

📌 E. Read MediaQueryData once

final media = MediaQuery.of(context);
final width = media.size.width;
final keyboardInset = media.viewInsets.bottom;

📌 F. Update selected MediaQuery data

final updatedData = MediaQuery.of(context).copyWith(
  textScaler: const TextScaler.linear(1.2),
);

MediaQuery(
  data: updatedData,
  child: const MyContent(),
);

📌 G. View size vs local constraints
   - MediaQuery.sizeOf(context): current Flutter view-এর size।
   - LayoutBuilder: current parent-এর available constraints।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MediaQuery
- MediaQueryData
- InheritedModel
- BuildContext
- Size
- EdgeInsets
- TextScaler
- Orientation
- Brightness
- DisplayFeature
- DeviceGestureSettings
- NavigationMode
- LayoutBuilder
- SafeArea
- FlutterView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display current view width and height.
2. Create compact and wide layouts using sizeOf().
3. Compare MediaQuery.sizeOf() with LayoutBuilder constraints.
4. Display keyboard inset using viewInsetsOf().
5. Create a keyboard-aware TextField layout.
6. Compare padding, viewPadding and viewInsets.
7. Use textScalerOf() and test large accessibility text.
8. Use platformBrightnessOf() to read light/dark preference.
9. Use maybeOf() when MediaQuery ancestor may not exist.
10. Replace deprecated textScaleFactor usage with textScaler.
11. Create a MediaQueryData copy using copyWith().
12. Use SafeArea and compare it with manual MediaQuery padding.

================================================================================
*/
