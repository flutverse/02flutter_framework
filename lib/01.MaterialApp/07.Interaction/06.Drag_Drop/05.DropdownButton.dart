import 'package:flutter/material.dart';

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
DropdownButton থেকে option নির্বাচন করলে selected value state-এ update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value current selected item।
2. items DropdownMenuItem list।
3. DropdownMenuItem.value unique option value।
4. onChanged নতুন value বা null দেয়।
5. setState selected value update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DROPDOWNBUTTON
================================================================================
DropdownButton menu থেকে একটি option select করতে দেয়। এটি controlled selection
widget; value items-এর কোনো value-এর সঙ্গে match করতে হবে। Modern Material 3
design-এ নতুন DropdownMenu widget-ও বিবেচনা করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DropdownButton<T>({
  required List<DropdownMenuItem<T>>? items,
  T? value,
  ValueChanged<T?>? onChanged,
  Widget? hint,
  Widget? disabledHint,
  double elevation = 8,
  TextStyle? style,
  Widget? underline,
  Widget? icon,
  Color? iconEnabledColor,
  Color? iconDisabledColor,
  double iconSize = 24,
  bool isExpanded = false,
  double? menuWidth,
  FocusNode? focusNode,
  bool autofocus = false,
  BorderRadius? borderRadius,
})

- value: selected item value।
- items: menu entries।
- onChanged: selection callback।
- hint: no selection হলে hint।
- isExpanded: available width use করে।
- menuWidth: menu width।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DropdownMenu<T>: Material 3 dropdown।
- DropdownMenuItem<T>: option item।
- DropdownButtonFormField<T>: form integration।
- MenuAnchor: lower-level menu anchor।
- FormField<T>: form field state/validation।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- hint যোগ করো।
- isExpanded true করে width compare করো।
- DropdownButtonFormField দিয়ে validation করো।
- DropdownMenu ও DropdownButton compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- DropdownButton<T>
- DropdownMenuItem<T>
- DropdownButtonFormField<T>
- DropdownMenu<T>
- MenuAnchor
- FormField<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি option থেকে select করো।
2. Selected value Text-এ দেখাও।
3. hint ও disabledHint যোগ করো।
4. DropdownButtonFormField দিয়ে required validation করো।
================================================================================
*/