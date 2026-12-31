import 'package:material_ui/material_ui.dart';

void main() => runApp(const PointerDownLessonApp());

class PointerDownLessonApp extends StatelessWidget {
  const PointerDownLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PointerDownLessonPage(),
      );
}

class PointerDownLessonPage extends StatefulWidget {
  const PointerDownLessonPage({super.key});

  @override
  State<PointerDownLessonPage> createState() => _PointerDownLessonPageState();
}

class _PointerDownLessonPageState extends State<PointerDownLessonPage> {
  String _details = 'Press on the surface';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PointerDownEvent')),
        body: Center(
          child: Listener(
            onPointerDown: (event) {
              setState(() {
                _details = 'Pointer: ${event.pointer}\n'
                    'Position: ${event.localPosition}\n'
                    'Kind: ${event.kind}';
              });
            },
            child: Container(
              width: 280,
              height: 180,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(_details, textAlign: TextAlign.center),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Surface-এ pointer press করলে PointerDownEvent থেকে pointer ID, local position
ও device kind দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Listener raw pointer events receive করে।
2. onPointerDown pointer contact শুরু হলে call হয়।
3. event.pointer pointer identifier।
4. event.localPosition Listener-এর local coordinate।
5. event.kind touch/mouse/stylus-এর মতো device type জানায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – POINTERDOWNEVENT
================================================================================
PointerDownEvent হলো PointerEvent-এর subtype; pointer contact শুরু হলে তৈরি হয়।
GestureDetector-এর semantic tap/drag recognizer-এর আগে low-level pointer event
observe করতে Listener ব্যবহার করা হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Listener.onPointerDown → PointerDownEventListener?
PointerDownEvent:
- pointer → int: pointer identifier।
- position → Offset: global position।
- localPosition → Offset: local coordinate।
- kind → PointerDeviceKind: device type।
- buttons → int: pressed button bit field।
- pressure → double: pressure value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PointerEvent: base event।
- PointerMoveEvent: pointer move।
- PointerUpEvent: pointer release।
- PointerCancelEvent: pointer sequence cancel।
- Listener: pointer event receiver।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- position ও localPosition compare করো।
- PointerDeviceKind অনুযায়ী UI adapt করো।
- Mouse button ও touch input compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PointerDownEvent
- PointerEvent
- PointerDeviceKind
- Listener
- Offset

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Global position দেখাও।
2. Mouse ও touch device kind compare করো।
3. Pointer ID screen-এ দেখাও।
================================================================================
*/