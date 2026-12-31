// File: 01.ElevatedButton.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const ElevatedButtonApp());
class ElevatedButtonApp extends StatelessWidget {
  const ElevatedButtonApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
    home: const ElevatedButtonPage(),
  );
}
class ElevatedButtonPage extends StatefulWidget {
  const ElevatedButtonPage({super.key});
  @override
  State<ElevatedButtonPage> createState() => _ElevatedButtonPageState();
}
class _ElevatedButtonPageState extends State<ElevatedButtonPage> {
  String _message = 'Press the button';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ElevatedButton')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(_message),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () => setState(() => _message = 'Elevated action completed'),
        onLongPress: () => setState(() => _message = 'Long press detected'),
        child: const Text('Elevated action'),
      ),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
ElevatedButton tap ও long press callback দিয়ে message update করে। App-এর
ColorScheme seed teal করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. onPressed tap action চালায়।
2. onLongPress long-press callback।
3. child button-এর content।
4. style ButtonStyle দিয়ে appearance customize করে।
5. callback null হলে button disabled হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ELEVATEDBUTTON
================================================================================
ElevatedButton হলো Material button, যা elevation ও filled surface দিয়ে
prominent action দেখায়। Primary action-এর জন্য ব্যবহার করা যায়; তবে Material 3
design-এ FilledButton সাধারণত প্রধান filled action-এর preferred style।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- onPressed: VoidCallback?; tap callback।
- onLongPress: VoidCallback?; long-press callback।
- onHover: ValueChanged<bool>?; hover state callback।
- onFocusChange: ValueChanged<bool>?; focus state callback।
- style: ButtonStyle?; visual configuration।
- focusNode: FocusNode?; focus control।
- autofocus: bool; initial focus।
- clipBehavior: Clip; child clipping।
- statesController: WidgetStatesController?; button-এর WidgetState externally observe/control করার controller।
- child: Widget; button content।

ElevatedButton({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool autofocus = false,
  Clip clipBehavior = Clip.none,
  WidgetStatesController? statesController,
  required Widget child,
})

ElevatedButton.icon({
  Key? key,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool autofocus = false,
  Clip clipBehavior = Clip.none,
  WidgetStatesController? statesController,
  Widget? icon,
  required Widget label,
  IconAlignment? iconAlignment,
})

- ElevatedButton.icon: icon ও label-সহ button তৈরি করে।
- icon: Widget?; leading/trailing icon।
- label: Widget; button-এর মূল content।
- iconAlignment: IconAlignment?; icon ও label-এর relative position।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ElevatedButton.icon: icon ও label-সহ constructor।
- ElevatedButton.styleFrom(): ButtonStyle তৈরি করে।
- ButtonStyle: state-based button style।
- ButtonStyleButton: Material button base class।
- FilledButton: filled Material 3 alternative।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- onPressed null করে disabled state পরীক্ষা করুন।
- styleFrom দিয়ে elevation ও shape পরিবর্তন করুন।
- ElevatedButton.icon ব্যবহার করুন।
- onHover ও onFocusChange observe করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- ElevatedButton
- ButtonStyle
- ButtonStyleButton
- FocusNode
- WidgetStateProperty
- FilledButton
- OutlinedButton

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Button label পরিবর্তন করুন।
2. disabled state দেখান।
3. icon যোগ করুন।
4. button চাপলে page navigation করুন।
================================================================================
*/