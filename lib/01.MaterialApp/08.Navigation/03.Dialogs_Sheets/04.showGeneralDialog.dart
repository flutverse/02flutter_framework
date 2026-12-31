import 'package:material_ui/material_ui.dart';

void main() => runApp(const GeneralDialogLessonApp());

class GeneralDialogLessonApp extends StatelessWidget {
  const GeneralDialogLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const GeneralDialogLessonPage(),
      );
}

class GeneralDialogLessonPage extends StatefulWidget {
  const GeneralDialogLessonPage({super.key});

  @override
  State<GeneralDialogLessonPage> createState() =>
      _GeneralDialogLessonPageState();
}

class _GeneralDialogLessonPageState extends State<GeneralDialogLessonPage> {
  String _result = 'No dialog result';

  Future<void> _openDialog() async {
    final result = await showGeneralDialog<String>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss general dialog',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) => Center(
        child: Material(
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Custom general dialog'),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pop('Confirmed'),
                  child: const Text('Confirm'),
                ),
              ],
            ),
          ),
        ),
      ),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOut);
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(scale: curved, child: child),
        );
      },
    );

    if (!mounted || result == null) return;
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('showGeneralDialog')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: _openDialog,
                child: const Text('Open general dialog'),
              ),
              const SizedBox(height: 12),
              Text('Result: $_result'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showGeneralDialog custom pageBuilder ও transitionBuilder দিয়ে dialog দেখায়।
Confirm button String result return করে; barrier tap-এও dialog dismiss হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. pageBuilder dialog content তৈরি করে।
2. barrierDismissible barrier tap-এ dismiss allow করে।
3. barrierLabel accessibility label।
4. barrierColor background barrier color।
5. transitionDuration animation duration।
6. transitionBuilder fade ও scale animation তৈরি করে।
7. Navigator.pop('Confirmed') result return করে।

================================================================================
🇧🇩 3. LEARNING API FOCUSED EXPLANATION – SHOWGENERALDIALOG
================================================================================
showGeneralDialog lower-level dialog route তৈরি করে। AlertDialog-এর built-in
layout-এর বদলে custom page content, barrier ও transition control করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
showGeneralDialog<T extends Object?>({
  required BuildContext context,
  required RoutePageBuilder pageBuilder,
  bool barrierDismissible = false,
  String? barrierLabel,
  Color barrierColor = const Color(0x80000000),
  Duration transitionDuration = const Duration(milliseconds: 200),
  RouteTransitionsBuilder? transitionBuilder,
  RouteBarrierBuilder? barrierBuilder,
  bool useRootNavigator = true,
  bool fullscreenDialog = false,
  RouteSettings? routeSettings,
  Offset? anchorPoint,
  bool? requestFocus,
})
}) → Future<T?>

- pageBuilder: dialog page widget।
- barrierDismissible: outside tap dismiss allow।
- barrierLabel: accessibility label।
- barrierColor: modal barrier color।
- transitionBuilder: custom route transition।
- barrierBuilder: custom modal barrier builder।
- useRootNavigator: root Navigator ব্যবহার করবে কি না।
- fullscreenDialog: route fullscreen-dialog flag।
- routeSettings: route metadata।
- anchorPoint: display feature/sub-screen selection।
- requestFocus: dialog route focus request করবে কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- showDialog<T>(): standard dialog route।
- DialogRoute<T>: dialog route class।
- AlertDialog: Material alert layout।
- PageRouteBuilder<T>: custom page transition।
- Navigator.pop<T>(): result সহ dialog close।
- ModalRoute<T>: modal route base।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- transitionBuilder-এ SlideTransition যোগ করো।
- barrierDismissible false করে compare করো।
- useRootNavigator false করে nested Navigator test করো।
- routeSettings.name configure করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- showGeneralDialog<T>
- DialogRoute<T>
- RoutePageBuilder
- RouteTransitionsBuilder
- ModalRoute<T>
- Navigator
- CurvedAnimation

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Custom general dialog তৈরি করো।
2. Fade/scale transition যোগ করো।
3. barrier tap দিয়ে dismiss করো।
4. Dialog থেকে result return করো।
================================================================================
*/