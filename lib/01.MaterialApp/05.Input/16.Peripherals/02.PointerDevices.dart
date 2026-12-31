// File: 02.PointerDevices.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const PointerDevicesPracticeApp());

class PointerDevicesPracticeApp extends StatelessWidget {
  const PointerDevicesPracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: PointerDevicesPracticePage());
}

class PointerDevicesPracticePage extends StatefulWidget {
  const PointerDevicesPracticePage({super.key});
  @override
  State<PointerDevicesPracticePage> createState() => _PointerDevicesPracticePageState();
}

class _PointerDevicesPracticePageState extends State<PointerDevicesPracticePage> {
  final Set<int> _activePointers = <int>{};
  String _lastEvent = 'No pointer event';
  String _position = '-';
  String _deviceKind = '-';

  void _handleDown(PointerDownEvent event) {
    setState(() {
      _activePointers.add(event.pointer);
      _lastEvent = 'Pointer down';
      _position = event.localPosition.toString();
      _deviceKind = event.kind.name;
    });
  }

  void _handleMove(PointerMoveEvent event) {
    setState(() {
      _lastEvent = 'Pointer move';
      _position = event.localPosition.toString();
      _deviceKind = event.kind.name;
    });
  }

  void _handleUp(PointerUpEvent event) {
    setState(() {
      _activePointers.remove(event.pointer);
      _lastEvent = 'Pointer up';
      _position = event.localPosition.toString();
      _deviceKind = event.kind.name;
    });
  }

  void _handleCancel(PointerCancelEvent event) {
    setState(() {
      _activePointers.remove(event.pointer);
      _lastEvent = 'Pointer cancelled';
      _position = event.localPosition.toString();
      _deviceKind = event.kind.name;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pointer Devices')),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: _handleDown,
          onPointerMove: _handleMove,
          onPointerUp: _handleUp,
          onPointerCancel: _handleCancel,
          child: Container(
            width: 280,
            height: 160,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              border: Border.all(color: Colors.teal),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Touch, click or drag here'),
          ),
        ),
        const SizedBox(height: 20),
        Text('Last event: $_lastEvent'),
        Text('Device kind: $_deviceKind'),
        Text('Local position: $_position'),
        Text('Active pointers: ${_activePointers.length}'),
      ]),
    )),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Listener দিয়ে touch, mouse ও stylus pointer event observe করা হয়েছে। Pointer
down/move/up/cancel হলে event type, device kind এবং local position update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Listener low-level pointer event callback সরবরাহ করে।
2. HitTestBehavior.opaque পুরো rectangular area-কে hit-test target করে।
3. PointerDownEvent নতুন pointer contact শুরু হলে আসে।
4. PointerMoveEvent pointer চলার সময় আসে।
5. PointerUpEvent contact শেষ হলে আসে।
6. PointerCancelEvent pointer sequence বাতিল হলে আসে।
7. PointerEvent.pointer একটি pointer-এর unique identifier।
8. PointerDeviceKind touch, mouse, stylus ইত্যাদি device type জানায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – POINTER DEVICES
================================================================================
Pointer event হলো touch, mouse, stylus বা trackpad-এর মতো pointing device-এর
low-level interaction data। Listener raw pointer lifecycle observe করে; এটি
GestureDetector-এর মতো tap/drag gesture recognizer নয়। Gesture recognition
প্রয়োজন হলে GestureDetector বা InkWell ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Listener:
- onPointerDown: PointerDownEventListener?; pointer down callback।
- onPointerMove: PointerMoveEventListener?; pointer move callback।
- onPointerUp: PointerUpEventListener?; pointer up callback।
- onPointerCancel: PointerCancelEventListener?; pointer cancel callback।
- onPointerSignal: PointerSignalEventListener?; scroll/other pointer signal।
- behavior: HitTestBehavior; hit-test behavior।
- child: Widget?; listener child।

PointerEvent:
- pointer: int; pointer identifier।
- position: Offset; global position।
- localPosition: Offset; local coordinate position।
- kind: PointerDeviceKind; source device kind।
- buttons: int; pressed button bitmask।
- pressure: double; pressure value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PointerDownEvent: pointer contact start।
- PointerMoveEvent: pointer movement।
- PointerUpEvent: pointer contact end।
- PointerCancelEvent: pointer sequence cancellation।
- PointerDeviceKind: device kind enum।
- GestureDetector: high-level gesture recognition।
- MouseRegion: mouse enter/hover/exit।
- HardwareKeyboard: hardware keyboard state/events।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- event.buttons দিয়ে mouse button detect করুন।
- global position ও local position তুলনা করুন।
- MouseRegion দিয়ে hover state observe করুন।
- multi-touch device-এ একাধিক pointer track করুন।
- PointerSignalEvent দিয়ে mouse wheel scroll observe করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Listener
- PointerEvent
- PointerDownEvent
- PointerMoveEvent
- PointerUpEvent
- PointerCancelEvent
- PointerDeviceKind
- GestureDetector
- MouseRegion

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Pointer down হলে active pointer count বাড়ান।
2. Pointer up/cancel হলে count কমান।
3. Mouse ও touch device kind তুলনা করুন।
4. Mouse wheel-এর PointerScrollEvent detect করুন।
5. Listener ও GestureDetector-এর পার্থক্য ব্যাখ্যা করুন।
================================================================================
*/