// File: 01.DropdownMenu.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const DropdownMenuApp());
class DropdownMenuApp extends StatelessWidget {
  const DropdownMenuApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: DropdownMenuPage());
}
class DropdownMenuPage extends StatefulWidget {
  const DropdownMenuPage({super.key});
  @override
  State<DropdownMenuPage> createState() => _DropdownMenuPageState();
}
class _DropdownMenuPageState extends State<DropdownMenuPage> {
  String? _selected = 'Dart';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('DropdownMenu')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      DropdownMenu<String>(
        initialSelection: _selected,
        label: const Text('Language'),
        dropdownMenuEntries: const [
          DropdownMenuEntry(value: 'Dart', label: 'Dart'),
          DropdownMenuEntry(value: 'Flutter', label: 'Flutter'),
          DropdownMenuEntry(value: 'Kotlin', label: 'Kotlin'),
        ],
        onSelected: (value) => setState(() => _selected = value),
      ),
      const SizedBox(height: 16),
      Text('Selected: ${_selected ?? 'None'}'),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
DropdownMenu দিয়ে Dart, Flutter ও Kotlin থেকে একটি language নির্বাচন করা হয়।
নির্বাচিত value state-এ রেখে নিচে দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. DropdownMenu<T> generic type selection value-এর type নির্ধারণ করে।
2. initialSelection শুধু initial selected value নির্ধারণ করে; এটি reactive value property নয়।
3. dropdownMenuEntries প্রতিটি option-এর value ও label দেয়।
4. onSelected নতুন selected value দেয়।
5. setState() selected value update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DROPDOWNMENU
================================================================================
DropdownMenu হলো Material 3 text-field-like dropdown selection widget।
ব্যবহারকারী menu open করে একটি entry নির্বাচন করে। onSelected callback parent-কে
নতুন value জানায়; initialSelection শুধু initial value, external state বদলালেই
menu-এর internal selection স্বয়ংক্রিয়ভাবে controlled value হিসেবে sync হয় না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- initialSelection: T?; initial selected value।
- dropdownMenuEntries: List<DropdownMenuEntry<T>>; menu options।
- onSelected: ValueChanged<T?>?; selection callback।
- label: Widget?; field label।
- hintText: String?; empty field hint।
- helperText: String?; supporting text।
- errorText: String?; error text।
- enabled: bool; menu enabled state।
- controller: TextEditingController?; displayed text control।
- enableFilter: bool; typed text দিয়ে options filter।
- enableSearch: bool; typed text দিয়ে options search।
- requestFocusOnTap: bool?; tap-এ focus request।
- menuHeight: double?; menu max height।
- expandedInsets: EdgeInsetsGeometry?; field expansion inset।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DropdownMenuEntry<T>: individual option।
- DropdownMenuEntry.label: visible label।
- DropdownMenuEntry.value: selected value।
- TextEditingController: displayed text control।
- MenuAnchor: lower-level anchored menu widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- enableFilter true করে type-to-filter পরীক্ষা করুন।
- leadingIcon ও trailingIcon customize করুন।
- controller দিয়ে displayed text control করুন।
- disabled entry দিয়ে option disable করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- DropdownMenu
- DropdownMenuEntry
- MenuAnchor
- MenuItemButton
- TextEditingController
- WidgetStateProperty
- ValueChanged

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Department selection menu তৈরি করুন।
2. initialSelection বাদ দিয়ে শুরু করুন।
3. enableFilter true করুন।
4. selected value দিয়ে page content পরিবর্তন করুন।
================================================================================
*/