import 'package:material_ui/material_ui.dart';

void main() => runApp(const ShowDialogLessonApp());

class ShowDialogLessonApp extends StatelessWidget {
  const ShowDialogLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ShowDialogHomePage(),
      );
}

class ShowDialogHomePage extends StatefulWidget {
  const ShowDialogHomePage({super.key});

  @override
  State<ShowDialogHomePage> createState() => _ShowDialogHomePageState();
}

class _ShowDialogHomePageState extends State<ShowDialogHomePage> {
  String _result = 'No decision yet';

  Future<void> _confirmAction() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm action'),
        content: const Text('Do you want to continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed == null) return;
    setState(() => _result = confirmed ? 'Confirmed' : 'Cancelled');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('showDialog')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_result),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _confirmAction,
                child: const Text('Show confirmation dialog'),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showDialog<bool>() confirmation dialog open করে। Cancel false এবং Continue true
return করে। Dialog dismiss না হওয়া পর্যন্ত Future pending থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showDialog<bool>() একটি DialogRoute push করে এবং Future<bool?> দেয়।
2. context দিয়ে Navigator ও Theme lookup হয়।
3. builder dialog-এর widget tree তৈরি করে; এটি caller-এর একই BuildContext নয়।
4. barrierDismissible false হলে barrier tap করে dialog বন্ধ করা যায় না।
5. Navigator.pop(dialogContext, true/false) dialog close করে result দেয়।
6. mounted check asynchronous result-এর পরে State নিরাপদ রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWDIALOG
================================================================================
showDialog হলো Material dialog প্রদর্শনের function; এটি Widget constructor নয়।
এটি modal barrier, Material entrance/exit transition এবং DialogRoute ব্যবহার
করে। Confirmation, warning, form বা short decision নেওয়ার জন্য উপযোগী।

Dialog builder-এর context caller context থেকে আলাদা। Dialog-এর ভিতরে local
state দরকার হলে StatefulBuilder বা custom StatefulWidget ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Future<T?> showDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useSafeArea = true,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  Offset? anchorPoint,
  TraversalEdgeBehavior? traversalEdgeBehavior,
  bool fullscreenDialog = false,
  bool? requestFocus,
  AnimationStyle? animationStyle,
})

- context: Navigator ও Theme lookup context।
- builder: dialog widget builder।
- barrierDismissible: barrier tap-এ dismiss হবে কি না।
- barrierColor: modal barrier color।
- barrierLabel: accessibility barrier label।
- useSafeArea: screen safe area respect করবে কি না।
- useRootNavigator: root Navigator ব্যবহার করবে কি না।
- routeSettings: DialogRoute metadata।
- anchorPoint: display feature/sub-screen নির্বাচন।
- traversalEdgeBehavior: dialog focus traversal behavior।
- fullscreenDialog: fullscreen dialog route flag।
- requestFocus: dialog show হলে focus request করবে কি না।
- animationStyle: entrance/exit animation style।
- return: Navigator.pop(result) দিয়ে পাঠানো T? value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- AlertDialog: title/content/actions-সহ Material dialog।
- SimpleDialog: option selection dialog।
- Dialog: low-level dialog surface।
- DialogRoute<T>: showDialog-এর Material route implementation।
- Navigator.pop<T>(): dialog result ফেরত দিয়ে close করে।
- showGeneralDialog<T>(): custom dialog route।
- showAdaptiveDialog<T>(): platform-adaptive dialog।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- barrierDismissible true/false behavior compare করো।
- StatefulBuilder দিয়ে dialog-এর ভিতরে checkbox state update করো।
- useRootNavigator false দিয়ে nested Navigator পরীক্ষা করো।
- animationStyle দিয়ে dialog transition customize করো।
- State restoration দরকার হলে Navigator.restorablePush ও DialogRoute ব্যবহার করো;
  showDialog নিজে state restoration enable করে না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- showDialog<T>
- DialogRoute<T>
- AlertDialog
- SimpleDialog
- Dialog
- Navigator
- RouteSettings
- StatefulBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Confirmation dialog থেকে bool result return করো।
2. Cancel ও Continue action আলাদা করো।
3. Dialog-এর ভিতরে StatefulBuilder দিয়ে checkbox যোগ করো।
4. barrierDismissible ও useSafeArea পরিবর্তন করে পরীক্ষা করো।
================================================================================
*/
