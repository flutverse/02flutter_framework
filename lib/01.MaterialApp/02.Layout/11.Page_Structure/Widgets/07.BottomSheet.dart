import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BottomSheetPracticeApp());

class BottomSheetPracticeApp extends StatelessWidget {
  const BottomSheetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const BottomSheetPracticePage(),
    );
  }
}

class BottomSheetPracticePage extends StatefulWidget {
  const BottomSheetPracticePage({super.key});

  @override
  State<BottomSheetPracticePage> createState() => _BottomSheetPracticePageState();
}

class _BottomSheetPracticePageState extends State<BottomSheetPracticePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(title: const Text('BottomSheet Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                _scaffoldKey.currentState?.showBottomSheet(
                  (context) => const _SheetContent(
                    title: 'Persistent bottom sheet',
                  ),
                  showDragHandle: true,
                  enableDrag: true,
                );
              },
              child: const Text('Show persistent sheet'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  showDragHandle: true,
                  builder: (context) => const _SheetContent(
                    title: 'Modal bottom sheet',
                  ),
                );
              },
              child: const Text('Show modal sheet'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetContent extends StatelessWidget {
  const _SheetContent({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const Text('Bottom sheet content'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ScaffoldState.showBottomSheet() persistent bottom sheet দেখায়।
2. showModalBottomSheet() modal route হিসেবে bottom sheet দেখায়।
3. showDragHandle: true drag handle দেখায়।
4. enableDrag: true user drag করে persistent sheet dismiss করতে দেয়।
5. isScrollControlled: true modal sheet-কে scrollable/DraggableScrollableSheet-এর
   জন্য বেশি height নিতে দেয়।
6. _SheetContent reusable sheet content তৈরি করে।
7. Modal sheet-এর Close button Navigator.pop(context) দিয়ে modal route বন্ধ করে।
8. Persistent sheet drag করে dismiss করা যায়; controller ব্যবহার করলে close() দিয়েও
   programmatically বন্ধ করা যায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BOTTOMSHEET
================================================================================

📌 BottomSheet-এর কাজ:
   - Screen-এর bottom থেকে supplementary content দেখায়।
   - Persistent ও modal—দুই ধরনের bottom sheet তৈরি করা যায়।

📌 দুই ধরনের BottomSheet:
   1. Persistent:
      - Main page-এর অংশ হিসেবে visible থাকে।
      - Scaffold.bottomSheet অথবা ScaffoldState.showBottomSheet() ব্যবহার করো।
      - showBottomSheet() local history entry তৈরি করে; AppBar-এ back button দেখা যেতে পারে।

   2. Modal:
      - Main content-এর উপর modal route হিসেবে দেখায়।
      - Background content-এর interaction block করে।
      - showModalBottomSheet() ব্যবহার করো।

📌 Widget type:
   - BottomSheet একটি StatefulWidget।
   - Framework সাধারণত Scaffold/showBottomSheet/showModalBottomSheet-এর মাধ্যমে এটি তৈরি করে।
   - BottomSheet widget নিজে সরাসরি instantiate করা সাধারণত প্রয়োজন হয় না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. onClosing required।
   2. builder required।
   3. enableDrag default true।
   4. showDragHandle null হলে theme/default behavior।
   5. drag handle default size Size(32, 4)।
   6. enableDrag true বা showDragHandle true হলে animationController প্রয়োজন।
   7. Scaffold/showModalBottomSheet helper এই controller internally manage করে।
   8. isScrollControlled true হলে modal sheet scrollable content-এর জন্য বেশি height নিতে পারে।
   9. DraggableScrollableSheet দিয়ে resizable modal bottom sheet তৈরি করা যায়।
   10. BottomSheetThemeData দিয়ে app-wide appearance configure করা যায়।

📌 শেখার লক্ষ্য:
   - Persistent ও modal sheet-এর পার্থক্য বোঝা।
   - showBottomSheet ও showModalBottomSheet ব্যবহার করা।
   - Drag handle ও drag behavior configure করা।
   - PersistentBottomSheetController lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BOTTOMSHEET
================================================================================

BottomSheet({
  Key? key,
  AnimationController? animationController,
  bool enableDrag = true,
  bool? showDragHandle,
  Color? dragHandleColor,
  Size? dragHandleSize,
  BottomSheetDragStartHandler? onDragStart,
  BottomSheetDragEndHandler? onDragEnd,
  Color? backgroundColor,
  Color? shadowColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  required VoidCallback onClosing,
  required WidgetBuilder builder,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. animationController → AnimationController?
   - Sheet entrance/exit animation control করে।
   - enableDrag/showDragHandle true হলে non-null controller প্রয়োজন।

3. enableDrag → bool
   - Default true।
   - User drag করে sheet dismiss করতে পারবে কি না।

4. showDragHandle → bool?
   - Drag handle show করবে কি না।
   - null হলে BottomSheetThemeData/default false।

5. dragHandleColor → Color?
   - Drag handle color।
   - null হলে theme বা ColorScheme.onSurfaceVariant।

6. dragHandleSize → Size?
   - Drag handle size।
   - null হলে theme বা Size(32, 4)।

7. onDragStart → BottomSheetDragStartHandler?
   - User drag শুরু করলে callback।

8. onDragEnd → BottomSheetDragEndHandler?
   - User drag শেষ করলে callback; isClosing জানায় sheet close হচ্ছে কি না।

9. backgroundColor → Color?
   - Sheet background color।

10. shadowColor → Color?
    - Sheet shadow color।

11. elevation → double?
    - Sheet Material elevation; non-negative হতে হবে।

12. shape → ShapeBorder?
    - Sheet-এর outer shape।

13. clipBehavior → Clip?
    - Child clipping behavior।

14. constraints → BoxConstraints?
    - Sheet-এর min/max size constraints।
    - Material 3-এ constraints null হলে default max width 640 logical pixels হতে পারে।

15. onClosing → VoidCallback
    - Sheet close শুরু হলে callback।

16. builder → WidgetBuilder
    - Required।
    - Sheet content তৈরি করে।

================================================================================
🇧🇩 4.1 BOTTOMSHEET – STATIC METHOD
================================================================================

BottomSheet.createAnimationController(
  TickerProvider vsync, {
  AnimationStyle? sheetAnimationStyle,
}) → AnimationController

📌 কাজ:
   - BottomSheet-এর entrance/exit animation-এর জন্য AnimationController তৈরি করে।
   - Direct BottomSheet construction-এ controller প্রয়োজন হলে ব্যবহার করা যায়।
   - সাধারণ application-এ Scaffold/showModalBottomSheet helper controller manage করে।

================================================================================
🇧🇩 4.2 SHOWBOTTOMSHEET – PERSISTENT SHEET
================================================================================

ScaffoldState.showBottomSheet(
  WidgetBuilder builder, {
  Color? backgroundColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  bool? enableDrag,
  bool? showDragHandle,
  AnimationController? transitionAnimationController,
  AnimationStyle? sheetAnimationStyle,
}) → PersistentBottomSheetController

📌 Important Parameters:

1. builder → WidgetBuilder
   - Required; persistent sheet content তৈরি করে।

2. enableDrag → bool?
   - User drag করে dismiss করতে পারবে কি না।

3. showDragHandle → bool?
   - Drag handle দেখাবে কি না।

4. transitionAnimationController → AnimationController?
   - Sheet transition animation control করে।

5. sheetAnimationStyle → AnimationStyle?
   - Entrance/reverse animation duration ও curve style override করে।

📌 PersistentBottomSheetController:

1. close() → void
   - Persistent sheet close করে।

2. setState(VoidCallback fn) → void
   - Persistent sheet content rebuild করে।

3. closed → Future<void>
   - Sheet close হলে complete হয়।

================================================================================
🇧🇩 4.3 SHOWMODALBOTTOMSHEET – MODAL SHEET
================================================================================

Future<T?> showModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  String? barrierLabel,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  Color? barrierColor,
  bool isScrollControlled = false,
  double scrollControlDisabledMaxHeightRatio = 9.0 / 16.0,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
  bool useSafeArea = false,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Offset? anchorPoint,
  AnimationStyle? sheetAnimationStyle,
  bool? requestFocus,
})

📌 Important Parameters:

1. context → BuildContext
   - Required; Navigator ও Theme locate করে।

2. builder → WidgetBuilder
   - Required; modal sheet content তৈরি করে।

3. backgroundColor → Color?
   - Modal sheet background।

4. barrierColor → Color?
   - Background scrim color।

5. isScrollControlled → bool
   - Default false।
   - true হলে scrollable/draggable sheet full available height ব্যবহার করতে পারে।

6. isDismissible → bool
   - Default true।
   - Barrier tap করলে modal sheet dismiss হবে কি না।

7. enableDrag → bool
   - Default true।
   - Drag করে modal sheet dismiss করা যাবে কি না।

8. showDragHandle → bool?
   - Drag handle দেখাবে কি না।

9. useSafeArea → bool
   - Default false।
   - Top/left/right safe area apply করবে কি না।

10. useRootNavigator → bool
    - Root Navigator ব্যবহার করবে কি না।

11. sheetAnimationStyle → AnimationStyle?
    - Modal sheet animation duration override করে।

12. requestFocus → bool?
    - Sheet route focus request করবে কি না।

================================================================================
🇧🇩 4.4 BOTTOMSHEETTHEMEDATA – CONSTRUCTOR
================================================================================

BottomSheetThemeData({
  Color? backgroundColor,
  Color? surfaceTintColor,
  double? elevation,
  Color? modalBackgroundColor,
  Color? modalBarrierColor,
  Color? shadowColor,
  double? modalElevation,
  ShapeBorder? shape,
  bool? showDragHandle,
  Color? dragHandleColor,
  Size? dragHandleSize,
  Clip? clipBehavior,
  BoxConstraints? constraints,
})

📌 Important Properties:
   - backgroundColor: Persistent sheet background।
   - modalBackgroundColor: Modal sheet background।
   - modalBarrierColor: Modal barrier color।
   - elevation/modalElevation: Persistent/modal sheet elevation।
   - shape: Sheet shape।
   - showDragHandle: Drag handle default visibility।
   - dragHandleColor/dragHandleSize: Drag handle appearance।
   - constraints: Sheet size constraints।
   - clipBehavior: Content clipping।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.bottomSheet
   - Scaffold-এর সঙ্গে persistent sheet স্থায়ীভাবে attach করে।

2. ScaffoldState.showBottomSheet
   - Temporary persistent sheet দেখায়।

3. showBottomSheet
   - Nearest Scaffold-এ persistent sheet দেখায়।

4. showModalBottomSheet
   - Modal route হিসেবে sheet দেখায়।

5. PersistentBottomSheetController
   - Persistent sheet close/rebuild control করে।

6. BottomSheetThemeData
   - Bottom sheet-এর common theme configuration।

7. DraggableScrollableSheet
   - Drag করে resize করা যায় এমন scrollable sheet content।

8. AnimationStyle
   - Sheet animation duration/curve configure করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Scaffold.bottomSheet

Scaffold(
  bottomSheet: Material(
    elevation: 8,
    child: SizedBox(
      height: 120,
      width: double.infinity,
      child: Center(child: Text('Persistent scaffold sheet')),
    ),
  ),
);

📌 B. Show persistent bottom sheet

Scaffold.of(context).showBottomSheet(
  (context) => const SizedBox(
    height: 180,
    child: Center(child: Text('Persistent content')),
  ),
  showDragHandle: true,
);

📌 C. Show modal bottom sheet

showModalBottomSheet<void>(
  context: context,
  builder: (context) => const SizedBox(
    height: 200,
    child: Center(child: Text('Modal content')),
  ),
);

📌 D. Scroll-controlled modal sheet

showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => DraggableScrollableSheet(
    expand: false,
    builder: (context, controller) {
      return ListView.builder(
        controller: controller,
        itemCount: 30,
        itemBuilder: (context, index) => ListTile(
          title: Text('Item $index'),
        ),
      );
    },
  ),
);

📌 E. Custom sheet shape and constraints

showModalBottomSheet<void>(
  context: context,
  constraints: const BoxConstraints(maxWidth: 600),
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  ),
  builder: (context) => const _SheetContent(title: 'Custom sheet'),
);

📌 F. Theme-wide bottom sheet style

ThemeData(
  bottomSheetTheme: const BottomSheetThemeData(
    showDragHandle: true,
    dragHandleSize: Size(40, 4),
    elevation: 8,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BottomSheet
- BottomSheetTheme
- BottomSheetThemeData
- BottomSheetDragStartHandler
- BottomSheetDragEndHandler
- PersistentBottomSheetController
- Scaffold
- ScaffoldState
- showBottomSheet
- showModalBottomSheet
- DraggableScrollableSheet
- AnimationController
- AnimationStyle

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Show a persistent sheet using ScaffoldState.showBottomSheet().
2. Show a modal sheet using showModalBottomSheet().
3. Compare persistent and modal interaction.
4. Add a drag handle.
5. Disable dragging and test dismissal.
6. Change sheet shape and elevation.
7. Use PersistentBottomSheetController.close().
8. Use PersistentBottomSheetController.setState().
9. Add DraggableScrollableSheet inside a scroll-controlled modal sheet.
10. Configure BottomSheetThemeData.
11. Compare Scaffold.bottomSheet and showBottomSheet().
12. Try AnimationStyle.noAnimation.

================================================================================
*/
