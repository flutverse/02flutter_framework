import 'package:material_ui/material_ui.dart';

void main() => runApp(const PointerUpLessonApp());

class PointerUpLessonApp extends StatelessWidget {
  const PointerUpLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PointerUpLessonPage(),
      );
}

class PointerUpLessonPage extends StatefulWidget {
  const PointerUpLessonPage({super.key});

  @override
  State<PointerUpLessonPage> createState() => _PointerUpLessonPageState();
}

class _PointerUpLessonPageState extends State<PointerUpLessonPage> {
  String _message = 'Press and release the pointer';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PointerUpEvent')),
        body: Center(
          child: Listener(
            onPointerDown: (event) {
              setState(() => _message = 'Pointer down');
            },
            onPointerUp: (event) {
              setState(() {
                _message = 'Released pointer ${event.pointer}\n'
                    'At ${event.localPosition}';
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
              child: Text(_message, textAlign: TextAlign.center),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Pointer release করলে PointerUpEvent-এর pointer ID ও local position দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. onPointerDown contact শুরু হলে state update করে।
2. onPointerUp contact শেষ হলে call হয়।
3. event.pointer pointer identifier।
4. event.localPosition release location দেয়।
5. PointerUpEvent একই pointer sequence-এর release event।

================================================================================
🇧🇩 3. LEARNING TOPIC – POINTERUPEVENT
================================================================================
PointerUpEvent pointer contact sequence-এর normal end নির্দেশ করে। এটি
PointerCancelEvent থেকে আলাদা: cancel হলে normal release ঘটেনি বা event
sequence platform/framework দ্বারা বাতিল হয়েছে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Listener.onPointerUp → PointerUpEventListener?
PointerUpEvent:
- pointer → int: pointer identifier।
- position → Offset: global release position।
- localPosition → Offset: local release position।
- kind → PointerDeviceKind: device type।
- buttons → int: button state।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PointerDownEvent: contact begins।
- PointerMoveEvent: contact movement।
- PointerCancelEvent: sequence cancelled।
- PointerEvent: base pointer data।
- Listener: low-level event widget।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Down/Move/Up sequence log করো।
- Pointer ID দিয়ে simultaneous pointers distinguish করো।
- Cancel event-ও handle করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PointerUpEvent
- PointerDownEvent
- PointerMoveEvent
- PointerCancelEvent
- PointerEvent
- Listener

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Pointer down ও up position compare করো।
2. Pointer ID screen-এ দেখাও।
3. PointerCancelEvent handle করো।
================================================================================
*/