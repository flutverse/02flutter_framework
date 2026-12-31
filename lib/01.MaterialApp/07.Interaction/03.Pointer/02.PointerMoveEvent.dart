import 'package:material_ui/material_ui.dart';

void main() => runApp(const PointerMoveLessonApp());

class PointerMoveLessonApp extends StatelessWidget {
  const PointerMoveLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PointerMoveLessonPage(),
      );
}

class PointerMoveLessonPage extends StatefulWidget {
  const PointerMoveLessonPage({super.key});

  @override
  State<PointerMoveLessonPage> createState() => _PointerMoveLessonPageState();
}

class _PointerMoveLessonPageState extends State<PointerMoveLessonPage> {
  Offset _position = Offset.zero;
  Offset _delta = Offset.zero;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PointerMoveEvent')),
        body: Center(
          child: Listener(
            onPointerMove: (event) {
              setState(() {
                _position = event.localPosition;
                _delta = event.delta;
              });
            },
            child: Container(
              width: 300,
              height: 220,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Position: $_position\nDelta: $_delta',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Pointer surface-এর উপর move করলে PointerMoveEvent-এর local position ও delta
দেখানো হয়। Pointer আগে down হতে হবে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. onPointerMove pointer contact অবস্থায় move হলে call হয়।
2. localPosition current local coordinate।
3. delta আগের event থেকে movement offset।
4. setState latest movement UI-তে দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – POINTERMOVEEVENT
================================================================================
PointerMoveEvent low-level pointer movement event। এটি touch drag, mouse move
বা stylus movement track করতে পারে। High-frequency event-এ expensive rebuild
এড়িয়ে চলা উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Listener.onPointerMove → PointerMoveEventListener?
PointerMoveEvent:
- delta → Offset: previous event থেকে movement।
- localDelta → Offset: local coordinate movement।
- position → Offset: global position।
- localPosition → Offset: local position।
- pointer → int: pointer identifier।
- kind → PointerDeviceKind: device type।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PointerEvent: common pointer data।
- PointerDownEvent: contact begins।
- PointerUpEvent: contact ends।
- PointerSignalEvent: scroll/other pointer signal।
- Listener: raw pointer listener।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- delta accumulate করে drawing canvas তৈরি করো।
- localDelta ও delta compare করো।
- MouseRegion hover event-এর সঙ্গে তুলনা করো।
- Event throttle করে performance improve করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PointerMoveEvent
- PointerEvent
- Offset
- Listener
- PointerDeviceKind

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Pointer trail draw করো।
2. Delta magnitude calculate করো।
3. Global ও local coordinate compare করো।
================================================================================
*/