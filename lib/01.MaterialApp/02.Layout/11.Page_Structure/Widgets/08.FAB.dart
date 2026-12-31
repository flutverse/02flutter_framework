import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FloatingActionButtonPracticeApp());

class FloatingActionButtonPracticeApp extends StatelessWidget {
  const FloatingActionButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const FloatingActionButtonPracticePage(),
    );
  }
}

class FloatingActionButtonPracticePage extends StatefulWidget {
  const FloatingActionButtonPracticePage({super.key});

  @override
  State<FloatingActionButtonPracticePage> createState() =>
      _FloatingActionButtonPracticePageState();
}

class _FloatingActionButtonPracticePageState
    extends State<FloatingActionButtonPracticePage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FloatingActionButton Practice')),
      body: Center(
        child: Text(
          'Count: $_count',
          style: const TextStyle(fontSize: 24),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => _count++),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
        tooltip: 'Increase counter',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. FloatingActionButtonPracticePage একটি StatefulWidget।
2. _count State variable button press-এর count রাখে।
3. Scaffold.floatingActionButton slot-এ FloatingActionButton.extended রাখা হয়েছে।
4. icon ও label extended FAB-এর icon/text content তৈরি করে।
5. onPressed setState() দিয়ে count বাড়ায়।
6. tooltip accessibility/hover description দেয়।
7. floatingActionButtonLocation: endFloat button-কে bottom-right position-এ রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FLOATINGACTIONBUTTON
================================================================================

📌 FloatingActionButton-এর কাজ:
   - Screen-এর primary action-এর জন্য prominent circular/extended Material button।
   - সাধারণত Scaffold.floatingActionButton slot-এ ব্যবহার হয়।
   - Add, Create, Compose বা primary task trigger করতে উপযোগী।

📌 Widget type:
   - FloatingActionButton একটি StatelessWidget।
   - এটি Material elevation, interaction state ও Hero transition support করে।

📌 Named constructors:
   1. FloatingActionButton()
      - Standard FAB।

   2. FloatingActionButton.small()
      - Smaller FAB size।

   3. FloatingActionButton.large()
      - Larger FAB size।

   4. FloatingActionButton.extended()
      - Icon ও label-সহ extended FAB।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. onPressed null হলে button disabled।
   2. heroTag একই Navigator route-এ একাধিক FAB-এর মধ্যে unique হতে হবে।
   3. heroTag null দিলে Hero transition বন্ধ হয়।
   4. mini true small-size control; mini এখনও supported, তবে নতুন code-এ
   FloatingActionButton.small() named constructor আরও স্পষ্ট।
   5. extended FAB-এর icon ও label আলাদা parameter।
   6. shape দিয়ে button shape customize করা যায়।
   7. Scaffold.floatingActionButtonLocation দিয়ে position নির্ধারণ করা হয়।
   8. এক screen-এ একাধিক FAB থাকলে heroTag আলাদা করো বা null দাও।

📌 শেখার লক্ষ্য:
   - Standard, small, large ও extended FAB ব্যবহার করা।
   - Hero tag-এর uniqueness বোঝা।
   - FAB position configure করা।
   - Primary action ও secondary action-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLOATINGACTIONBUTTON
================================================================================

FloatingActionButton({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  bool mini = false,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool isExtended = false,
  bool? enableFeedback,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. child → Widget?
   - Button-এর content; সাধারণত Icon।

3. tooltip → String?
   - Long press/hover accessibility tooltip।

4. foregroundColor → Color?
   - Icon/child foreground color।

5. backgroundColor → Color?
   - Button background color।

6. focusColor → Color?
   - Focus overlay color।

7. hoverColor → Color?
   - Hover overlay color।

8. splashColor → Color?
   - Press splash color।

9. heroTag → Object?
   - Default defaultHeroTag।
   - Hero animation-এর tag।
   - একই route-এ একাধিক FAB-এর tag unique হতে হবে।

10. elevation → double?
    - Normal state elevation।

11. focusElevation → double?
    - Focus state elevation।

12. hoverElevation → double?
    - Hover state elevation।

13. highlightElevation → double?
    - Press/highlight state elevation।

14. disabledElevation → double?
    - Disabled state elevation।

15. onPressed → VoidCallback?
    - Required।
    - null হলে button disabled।

16. mouseCursor → MouseCursor?
    - Mouse hover cursor।

17. mini → bool
    - Default false।
    - Smaller standard FAB size; new code-এ FloatingActionButton.small() preferred।

18. shape → ShapeBorder?
    - Button shape।

19. clipBehavior → Clip
    - Default Clip.none।
    - Child clipping behavior।

20. focusNode → FocusNode?
    - Focus node।

21. autofocus → bool
    - Default false।
    - Build হলে automatically focus request করবে কি না।

22. materialTapTargetSize → MaterialTapTargetSize?
    - Tap target size behavior।

23. isExtended → bool
    - Default false।
    - FAB extended state হিসেবে render হবে কি না।

================================================================================
🇧🇩 4.1 FLOATINGACTIONBUTTON NAMED CONSTRUCTORS
================================================================================

📌 A. FloatingActionButton.small

FloatingActionButton.small({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool? enableFeedback,
})

   - Smaller standard FAB।

📌 B. FloatingActionButton.large

FloatingActionButton.large({
  Key? key,
  Widget? child,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool? enableFeedback,
})

   - Larger standard FAB।

📌 C. FloatingActionButton.extended

FloatingActionButton.extended({
  Key? key,
  Widget? icon,
  required Widget label,
  String? tooltip,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? heroTag,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  required VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  double? extendedIconLabelSpacing,
  EdgeInsetsGeometry? extendedPadding,
  TextStyle? extendedTextStyle,
  bool isExtended = true,
  bool? enableFeedback,
})

   - Icon ও text label-সহ extended FAB।
   - icon optional; label required।

================================================================================
🇧🇩 4.2 FLOATINGACTIONBUTTONLOCATION – COMMON POSITIONS
================================================================================

📌 Static locations:

1. endFloat
2. centerFloat
3. startFloat
4. endDocked
5. centerDocked
6. startDocked
7. endTop
8. centerTop
9. startTop
10. endContained
11. miniEndFloat
12. miniCenterFloat
13. miniStartFloat
14. miniEndDocked
15. miniCenterDocked
16. miniStartDocked
17. miniEndTop
18. miniCenterTop
19. miniStartTop

📌 end = trailing side, start = leading side; TextDirection অনুযায়ী visual position resolve হয়।
📌 mini variants ছোট FAB-এর জন্য optimized; endContained BottomAppBar-এর সঙ্গে contained position দেয়।

📌 Scaffold.floatingActionButtonLocation property দিয়ে position select করা হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.floatingActionButton
   - FAB রাখার standard Scaffold slot।

2. FloatingActionButtonTheme
   - Descendant FAB-এর common theme দেয়।

3. FloatingActionButtonThemeData
   - FAB visual configuration ধারণ করে।

4. FloatingActionButtonLocation
   - Scaffold-এর মধ্যে FAB position নির্ধারণ করে।

5. FloatingActionButtonAnimator
   - FAB location change animation পরিচালনা করে।

6. Hero
   - Route transition-এর মধ্যে FAB shared-element animation করে।

7. BottomAppBar
   - Docked FAB-এর সঙ্গে bottom app bar তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Standard FAB

FloatingActionButton(
  onPressed: () {},
  tooltip: 'Add item',
  child: const Icon(Icons.add),
);

📌 B. Small FAB

FloatingActionButton.small(
  onPressed: () {},
  child: const Icon(Icons.edit),
);

📌 C. Large FAB

FloatingActionButton.large(
  onPressed: () {},
  child: const Icon(Icons.add),
);

📌 D. Extended FAB

FloatingActionButton.extended(
  onPressed: () {},
  icon: const Icon(Icons.add),
  label: const Text('Create'),
);

📌 E. Disable FAB

FloatingActionButton(
  onPressed: null,
  child: const Icon(Icons.add),
);

📌 F. Disable Hero animation

FloatingActionButton(
  heroTag: null,
  onPressed: () {},
  child: const Icon(Icons.add),
);

📌 G. Multiple FABs need unique hero tags

Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    FloatingActionButton(
      heroTag: 'add',
      onPressed: () {},
      child: const Icon(Icons.add),
    ),
    const SizedBox(height: 12),
    FloatingActionButton(
      heroTag: 'edit',
      onPressed: () {},
      child: const Icon(Icons.edit),
    ),
  ],
);

📌 H. Dock FAB in BottomAppBar

Scaffold(
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: const Icon(Icons.add),
  ),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  bottomNavigationBar: BottomAppBar(
    shape: const CircularNotchedRectangle(),
    child: const SizedBox(height: 56),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FloatingActionButton
- FloatingActionButtonLocation
- FloatingActionButtonAnimator
- FloatingActionButtonTheme
- FloatingActionButtonThemeData
- Scaffold
- Hero
- BottomAppBar
- CircularNotchedRectangle
- Icon
- VoidCallback

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a standard FloatingActionButton.
2. Update a counter using onPressed.
3. Compare small, standard and large constructors.
4. Create an extended FAB with icon and label.
5. Disable the FAB by setting onPressed null.
6. Change backgroundColor and foregroundColor.
7. Set a custom tooltip.
8. Use unique heroTag values for multiple FABs.
9. Change FloatingActionButtonLocation.
10. Dock a FAB inside BottomAppBar.
11. Configure FloatingActionButtonThemeData.
12. Compare FAB with FilledButton and IconButton.

================================================================================
*/
