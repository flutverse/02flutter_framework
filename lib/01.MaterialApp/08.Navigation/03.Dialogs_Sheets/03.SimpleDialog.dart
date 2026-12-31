import 'package:material_ui/material_ui.dart';

void main() => runApp(const SimpleDialogLessonApp());

class SimpleDialogLessonApp extends StatelessWidget {
  const SimpleDialogLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const SimpleDialogHomePage(),
      );
}

class SimpleDialogHomePage extends StatefulWidget {
  const SimpleDialogHomePage({super.key});

  @override
  State<SimpleDialogHomePage> createState() => _SimpleDialogHomePageState();
}

class _SimpleDialogHomePageState extends State<SimpleDialogHomePage> {
  String _selection = 'Nothing selected';

  Future<void> _chooseOption() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Choose a topic'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, 'Flutter'),
            child: const Text('Flutter'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, 'Dart'),
            child: const Text('Dart'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, 'Firebase'),
            child: const Text('Firebase'),
          ),
        ],
      ),
    );

    if (!mounted || choice == null) return;
    setState(() => _selection = choice);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('SimpleDialog')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Selected: $_selection'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _chooseOption,
                child: const Text('Choose topic'),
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
SimpleDialog একাধিক option দেখায়। SimpleDialogOption tap করলে selected value
Navigator.pop() দিয়ে ফেরত যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showDialog<String>() SimpleDialog-কে modal route-এ দেখায়।
2. title dialog-এর heading।
3. children List<Widget> হিসেবে option rows নেয়।
4. SimpleDialogOption tap করলে onPressed callback চলে।
5. Navigator.pop(dialogContext, 'Flutter') dialog close করে String result দেয়।
6. showDialog-এর Future result parent State-এ ফিরে আসে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SIMPLEDIALOG
================================================================================
SimpleDialog হলো Material dialog যা কয়েকটি choice/option তালিকা হিসেবে দেখায়।
এটি সাধারণত showDialog() দিয়ে প্রদর্শন করা হয়। Action button-সমৃদ্ধ confirmation
dialog-এর জন্য AlertDialog বেশি উপযুক্ত; option list-এর জন্য SimpleDialog ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
SimpleDialog({
  Key? key,
  Widget? title,
  EdgeInsetsGeometry? titlePadding,
  TextStyle? titleTextStyle,
  List<Widget>? children,
  EdgeInsetsGeometry? contentPadding,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  String? semanticLabel,
  EdgeInsets? insetPadding,
  Clip? clipBehavior,
  ShapeBorder? shape,
  AlignmentGeometry? alignment,
})

- title/titlePadding/titleTextStyle: dialog heading।
- children: option বা custom content widget list।
- contentPadding: children area padding।
- semanticLabel: accessibility announcement label।
- insetPadding: screen edge থেকে dialog gap।
- shape/elevation/backgroundColor: dialog surface styling।
- alignment: dialog position alignment।
- clipBehavior: content clipping behavior।

SimpleDialogOption({
  Key? key,
  VoidCallback? onPressed,
  Widget? child,
  EdgeInsetsGeometry? padding,
})
- onPressed: option select হলে callback।
- child: option content।
- padding: option row padding।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- showDialog<T>(): SimpleDialog modal route-এ দেখায়।
- SimpleDialogOption: selectable option row।
- AlertDialog: title/content/actions dialog।
- Navigator.pop<T>(): selected result দিয়ে dialog close করে।
- DialogRoute<T>: dialog route implementation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- Option-এর মধ্যে icon ও subtitle যোগ করো।
- showDialog result null হলে cancellation handle করো।
- Long option list-এর জন্য scroll behavior পরীক্ষা করো।
- AlertDialog ও SimpleDialog-এর use case তুলনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- SimpleDialog
- SimpleDialogOption
- AlertDialog
- Dialog
- showDialog<T>
- DialogRoute<T>
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি department option তৈরি করো।
2. Selected department String হিসেবে ফেরত পাঠাও।
3. Option-এ icon ও subtitle যোগ করো।
4. Cancel/dismiss হলে আগের selection অক্ষত রাখো।
================================================================================
*/
