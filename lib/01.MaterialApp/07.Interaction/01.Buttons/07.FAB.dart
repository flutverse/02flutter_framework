import 'package:material_ui/material_ui.dart';

void main() => runApp(const FabLessonApp());

class FabLessonApp extends StatelessWidget {
  const FabLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const FabLessonPage(),
      );
}

class FabLessonPage extends StatefulWidget {
  const FabLessonPage({super.key});

  @override
  State<FabLessonPage> createState() => _FabLessonPageState();
}

class _FabLessonPageState extends State<FabLessonPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('FloatingActionButton')),
        body: Center(child: Text('Count: $_count')),
        floatingActionButton: FloatingActionButton(
          onPressed: () => setState(() => _count++),
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Scaffold-এর floatingActionButton slot-এ FloatingActionButton রাখা হয়েছে।
Press করলে counter বাড়ে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. floatingActionButton Scaffold-এর floating action position।
2. onPressed action callback।
3. tooltip accessibility ও hover hint।
4. child icon বা label।
5. setState counter update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FLOATINGACTIONBUTTON
================================================================================
FloatingActionButton screen-এর primary action prominentভাবে দেখায়। সাধারণত
একটি screen-এ একটি প্রধান FAB রাখা হয়। Extended variant icon ও text label
দেখাতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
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
  Object? heroTag = const _DefaultHeroTag(),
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

- mini: bool; default false; legacy compact-size option. Prefer
  FloatingActionButton.small() for an explicitly small FAB.
- enableFeedback: bool?; controls platform interaction feedback.

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FloatingActionButton.extended: icon/text extended FAB।
- FloatingActionButton.small: compact FAB।
- FloatingActionButton.large: large FAB।
- Scaffold: FAB placement ও layout।
- Hero: route transition animation।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- small/large/extended variants compare করো।
- heroTag unique রাখো যখন একই route-এ একাধিক FAB থাকে।
- onPressed null করে disabled state দেখো।
- FloatingActionButtonLocation দিয়ে position বদলাও।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- FloatingActionButton
- Scaffold
- FloatingActionButtonLocation
- Hero
- Icon
- VoidCallback

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Counter increment FAB তৈরি করো।
2. Extended FAB দিয়ে label দেখাও।
3. FAB location পরিবর্তন করো।
4. Disabled FAB state পরীক্ষা করো।
================================================================================
*/