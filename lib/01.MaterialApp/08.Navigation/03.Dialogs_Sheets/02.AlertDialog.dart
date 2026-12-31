import 'package:material_ui/material_ui.dart';

void main() => runApp(const AlertDialogLessonApp());

class AlertDialogLessonApp extends StatelessWidget {
  const AlertDialogLessonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const AlertDialogLessonPage(),
    );
  }
}

class AlertDialogLessonPage extends StatefulWidget {
  const AlertDialogLessonPage({super.key});

  @override
  State<AlertDialogLessonPage> createState() => _AlertDialogLessonPageState();
}

class _AlertDialogLessonPageState extends State<AlertDialogLessonPage> {
  String _result = 'No decision yet';

  Future<void> _showConfirmation() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.help_outline),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AlertDialog')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_result),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _showConfirmation,
              child: const Text('Show confirmation'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Button চাপলে showDialog<bool>() একটি modal AlertDialog দেখায়। Cancel false এবং
Continue true result pop করে। Home page Future result receive করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showDialog<bool>() AlertDialog-কে Navigator-এর modal route-এ দেখায়।
2. icon, title ও content dialog-এর প্রধান content।
3. actions dialog-এর action buttons ধারণ করে।
4. Navigator.pop(dialogContext, true/false) result ফেরত দেয়।
5. Cancel/dismiss করলে result null হতে পারে।
6. await-এর পরে mounted check করে State update করা হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ALERTDIALOG
================================================================================
AlertDialog হলো Material modal dialog widget। এটি সাধারণত showDialog() দিয়ে
দেখানো হয়; Scaffold body-তে সরাসরি বসালে সেটি modal route হয় না। Confirmation,
warning ও short decision-এর জন্য ব্যবহার করো। Dialog content বড় হলে scrollable
বা inset-aware layout বিবেচনা করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
AlertDialog({
  Widget? icon,
  EdgeInsetsGeometry? iconPadding,
  Color? iconColor,
  Widget? title,
  EdgeInsetsGeometry? titlePadding,
  TextStyle? titleTextStyle,
  Widget? content,
  EdgeInsetsGeometry? contentPadding,
  TextStyle? contentTextStyle,
  List<Widget>? actions,
  MainAxisAlignment? actionsAlignment,
  OverflowBarAlignment? actionsOverflowAlignment,
  VerticalDirection? actionsOverflowDirection,
  double? actionsOverflowButtonSpacing,
  EdgeInsetsGeometry? buttonPadding,
  EdgeInsetsGeometry? actionsPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets? insetPadding,
  Clip? clipBehavior,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
  BoxConstraints? constraints,
  bool scrollable = false,
})

- icon/iconPadding/iconColor: dialog icon configuration।
- title/titlePadding/titleTextStyle: title configuration।
- content/contentPadding/contentTextStyle: content configuration।
- actions: action widget list।
- actionsOverflowDirection/buttonPadding: action overflow layout configuration।
- scrollable: title/content scrolling enable করে।
- insetPadding: screen edge থেকে dialog inset; EdgeInsets? type।
- shape/alignment/constraints: dialog surface geometry ও size।
- semanticLabel: accessibility dialog label।
- clipBehavior: dialog content clipping behavior; nullable।
- elevation/colors: dialog surface styling।

showDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  Offset? anchorPoint,
  TraversalEdgeBehavior? traversalEdgeBehavior,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- showDialog<T>(): modal dialog route দেখায়।
- Dialog: lower-level dialog surface।
- SimpleDialog: choice list dialog।
- DialogRoute<T>: dialog route।
- Navigator.pop<T>(): result সহ dialog close করে।
- AlertDialog.adaptive(): platform-adaptive alert dialog।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- showDialog<void>() দিয়ে result ছাড়া dialog দেখাও।
- barrierDismissible false করে outside tap বন্ধ করো।
- scrollable true করে long content পরীক্ষা করো।
- AlertDialog.adaptive() ও standard AlertDialog তুলনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- AlertDialog
- Dialog
- DialogRoute<T>
- showDialog<T>()
- Navigator
- RouteSettings
- OverflowBar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Delete confirmation dialog তৈরি করো।
2. Cancel ও Confirm result আলাদা handle করো।
3. Long content-এর জন্য scrollable dialog তৈরি করো।
4. barrierDismissible false করে behavior পরীক্ষা করো।
*/
