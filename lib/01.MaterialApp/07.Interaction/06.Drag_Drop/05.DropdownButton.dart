import 'package:material_ui/material_ui.dart';

void main() => runApp(const DropdownButtonLessonApp());

class DropdownButtonLessonApp extends StatelessWidget {
  const DropdownButtonLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: DropdownButtonLessonPage(),
      );
}

class DropdownButtonLessonPage extends StatefulWidget {
  const DropdownButtonLessonPage({super.key});

  @override
  State<DropdownButtonLessonPage> createState() =>
      _DropdownButtonLessonPageState();
}

class _DropdownButtonLessonPageState extends State<DropdownButtonLessonPage> {
  String _selected = 'One';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('DropdownButton')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton<String>(
                value: _selected,
                items: const [
                  DropdownMenuItem(value: 'One', child: Text('One')),
                  DropdownMenuItem(value: 'Two', child: Text('Two')),
                  DropdownMenuItem(value: 'Three', child: Text('Three')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _selected = value);
                },
              ),
              const SizedBox(height: 12),
              Text('Selected: $_selected'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে DropdownButton widget-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- DropdownButton<T> menu থেকে একটি value নির্বাচন করতে দেয়। items-এর প্রতিটি DropdownMenuItem-এর value একই generic type T হতে হবে; selected value state-এ রেখে onChanged-এ update করতে হয়।
- Example-এর state ও callback পর্যবেক্ষণ করে interaction-এর ফলাফল বুঝুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – DROPDOWNBUTTON
================================================================================
DropdownButton<T> menu থেকে একটি value নির্বাচন করতে দেয়। items-এর প্রতিটি DropdownMenuItem-এর value একই generic type T হতে হবে; selected value state-এ রেখে onChanged-এ update করতে হয়।

গুরুত্বপূর্ণ:
- Generic type T source ও target-এর payload type সামঞ্জস্য রাখে।
- Dismissible ব্যবহারে প্রতিটি item-এর stable unique Key দিতে হবে।
- DropdownButton-এর selected value items-এর value-এর সঙ্গে মিলতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DropdownButton<T>({
  Key? key,
  required List<DropdownMenuItem<T>>? items,
  DropdownButtonBuilder? selectedItemBuilder,
  T? value,
  Widget? hint,
  Widget? disabledHint,
  ValueChanged<T?>? onChanged,
  VoidCallback? onTap,
  int elevation = 8,
  TextStyle? style,
  Widget? underline,
  Widget? icon,
  Color? iconDisabledColor,
  Color? iconEnabledColor,
  double iconSize = 24.0,
  bool isDense = false,
  bool isExpanded = false,
  double? itemHeight = kMinInteractiveDimension,
  Color? focusColor,
  FocusNode? focusNode,
  bool autofocus = false,
  Color? dropdownColor,
  double? menuMaxHeight,
  bool? enableFeedback,
  AlignmentGeometry alignment = AlignmentDirectional.centerStart,
  BorderRadius? borderRadius,
  EdgeInsetsGeometry? padding,
})

প্রধান parameter:
- items: menu option list।
- value: বর্তমানে নির্বাচিত value; items-এর কোনো value-এর সঙ্গে match করতে হবে।
- onChanged: selection বদলালে নতুন nullable value দেয়; null হলে disabled।
- hint/disabledHint: selection না থাকলে বা disabled অবস্থায় দেখায়।
- selectedItemBuilder: closed button-এ selected item-এর custom presentation।
- isExpanded/isDense: button layout নিয়ন্ত্রণ করে।
- itemHeight/menuMaxHeight: item ও menu height control করে।
- dropdownColor/borderRadius/alignment/padding: menu appearance/layout।
- focusNode/autofocus/focusColor: keyboard focus behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DropdownMenuItem<T>: selectable menu entry।
- DropdownButtonFormField<T>: FormField integration ও validation।
- DropdownMenu<T>: Material 3 menu-based dropdown API।
- FormField<T>: form value/validation state।
- MenuAnchor: lower-level anchored menu API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. প্রধান callback-এ পাওয়া value/details print করে দেখুন।
2. edge case: null value, rejected payload বা cancelled gesture পরীক্ষা করুন।
3. state update ও widget rebuild পর্যবেক্ষণ করুন।
4. keyboard ও accessibility interaction-ও পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- DropdownButton
- DropdownMenuItem<T>: selectable menu entry।
- DropdownButtonFormField<T>: FormField integration ও validation।
- DropdownMenu<T>: Material 3 menu-based dropdown API।
- FormField<T>: form value/validation state।
- MenuAnchor: lower-level anchored menu API।
- State / callback API
- Key / generic data type

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এ আরেকটি option/item যোগ করুন।
2. Callback দিয়ে selected/accepted/dismissed state update করুন।
3. invalid বা cancelled interaction পরীক্ষা করুন।
4. বাস্তব UI-এর একটি ছোট use case তৈরি করুন।
================================================================================
*/
