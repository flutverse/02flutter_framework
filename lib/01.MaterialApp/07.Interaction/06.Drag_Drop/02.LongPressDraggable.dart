import 'package:flutter/material.dart';

void main() => runApp(const LongPressDraggableLessonApp());

class LongPressDraggableLessonApp extends StatelessWidget {
  const LongPressDraggableLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: LongPressDraggableLessonPage(),
      );
}

class LongPressDraggableLessonPage extends StatelessWidget {
  const LongPressDraggableLessonPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('LongPressDraggable')),
        body: Center(
          child: LongPressDraggable<String>(
            data: 'Long-pressed item',
            delay: const Duration(milliseconds: 300),
            feedback: Material(
              color: Colors.transparent,
              child: Chip(
                backgroundColor: Colors.teal.shade100,
                label: const Text('Dragging'),
              ),
            ),
            childWhenDragging: const Icon(Icons.hourglass_empty, size: 40),
            child: const Chip(label: Text('Long-press and drag me')),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
LongPressDraggable ব্যবহার করে item-টি কিছুক্ষণ press করে ধরে রাখার পর drag
করা যায়। Feedback drag pointer-এর সঙ্গে চলে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. data drag payload।
2. delay long-press activation delay।
3. feedback drag চলাকালে দেখানো widget।
4. childWhenDragging original location-এ দেখানো widget।
5. child normal অবস্থার widget।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LONGPRESSDRAGGABLE
================================================================================
LongPressDraggable<T> হলো Draggable<T>-এর long-press activation variant।
Touch interface-এ accidental drag কমাতে এবং context-sensitive drag operation-এ
এটি ব্যবহার করা হয়। Mouse drag সাধারণত long press ছাড়াই শুরু হতে পারে না—device
behavior ও recognizer configuration অনুযায়ী পরীক্ষা করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
LongPressDraggable<T>({
  required T data,
  required Widget child,
  required Widget feedback,
  Widget? childWhenDragging,
  Axis? axis,
  Offset feedbackOffset = Offset.zero,
  DragAnchorStrategy dragAnchorStrategy = childDragAnchorStrategy,
  int? maxSimultaneousDrags,
  Duration delay = kLongPressTimeout,
  VoidCallback? onDragStarted,
  DragUpdateCallback? onDragUpdate,
  DraggableCanceledCallback? onDraggableCanceled,
  VoidCallback? onDragCompleted,
  VoidCallback? onDragEnd,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Draggable<T>: immediate drag recognizer।
- DragTarget<T>: compatible payload receive করে।
- DragTargetDetails<T>: accepted data details।
- DragAnchorStrategy: feedback anchor position।
- LongPressGestureRecognizer: long-press gesture recognition।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- delay পরিবর্তন করে activation compare করো।
- axis: Axis.horizontal দিয়ে horizontal drag limit করো।
- onDragStarted/onDragEnd callback log করো।
- DragTarget<String> দিয়ে payload receive করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- LongPressDraggable<T>
- Draggable<T>
- DragTarget<T>
- DragTargetDetails<T>
- DragAnchorStrategy
- LongPressGestureRecognizer

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Long-press করে Chip drag করো।
2. delay 500 milliseconds করো।
3. DragTarget-এ data drop করো।
4. onDragEnd callback-এ velocity ও offset দেখাও।
================================================================================
*/