// File: 01.Draggable.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Draggable Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Draggable<String>(
          data: 'item',
          feedback: Material(
            color: Colors.transparent,
            child: Chip(label: const Text('Dragging')),
          ),
          childWhenDragging: const Icon(Icons.hourglass_empty),
          child: const Chip(label: Text('Drag me')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
একটি Chip-কে Draggable<String> দিয়ে drag করা যায়। Drag চলাকালে feedback widget
pointer-এর সঙ্গে চলে এবং মূল জায়গায় childWhenDragging দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- data: DragTarget-এ পাঠানোর payload।
- feedback: drag চলাকালে pointer-এর সঙ্গে দেখানো widget।
- childWhenDragging: drag চলাকালে source position-এ দেখানো widget।
- child: স্বাভাবিক অবস্থায় দেখানো widget।
- Material: feedback Chip-এর Material ink/elevation rendering context।

================================================================================
🇧🇩 3. LEARNING TOPIC – DRAGGABLE
================================================================================
Draggable<T> একটি drag source widget। এটি generic type T-এর data বহন করে এবং
compatible DragTarget<T>-এ drop করা যায়। এটি নিজে drop acceptance পরিচালনা করে না;
সেটি DragTarget-এর দায়িত্ব।

গুরুত্বপূর্ণ:
- feedback widget drag চলাকালে overlay-তে দেখানো হয়।
- maxSimultaneousDrags দিয়ে একই সময়ে কতটি drag অনুমোদিত হবে নিয়ন্ত্রণ করা যায়।
- axis দিয়ে drag-কে horizontal বা vertical সীমাবদ্ধ করা যায়।
- drag complete, cancel ও end callback-এর অর্থ আলাদা।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Draggable<T>({
  Key? key,
  required T data,
  required Widget child,
  required Widget feedback,
  Widget? childWhenDragging,
  Axis? axis,
  Offset feedbackOffset = Offset.zero,
  DragAnchorStrategy dragAnchorStrategy = childDragAnchorStrategy,
  int? maxSimultaneousDrags,
  bool ignoringFeedbackSemantics = true,
  bool ignoringFeedbackPointer = true,
  bool rootOverlay = false,
  HitTestBehavior hitTestBehavior = HitTestBehavior.deferToChild,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  VoidCallback? onDragStarted,
  DragUpdateCallback? onDragUpdate,
  DraggableCanceledCallback? onDraggableCanceled,
  VoidCallback? onDragCompleted,
  DragEndCallback? onDragEnd,
})

- data: DragTarget<T>-এ পাঠানো generic payload।
- child: source-এর স্বাভাবিক widget।
- feedback: drag-এর সময় pointer-এর সঙ্গে চলা widget।
- childWhenDragging: source-এর বিকল্প widget।
- axis: drag direction সীমাবদ্ধ করে।
- feedbackOffset: feedback-এর অবস্থান offset।
- dragAnchorStrategy: feedback কোথা থেকে anchor হবে তা নির্ধারণ করে।
- maxSimultaneousDrags: concurrent drag-এর সর্বোচ্চ সংখ্যা।
- rootOverlay: feedback root overlay-তে দেখাবে কি না।
- onDragStarted/onDragUpdate/onDragCompleted/onDraggableCanceled/onDragEnd: drag lifecycle callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DragTarget<T>: matching payload গ্রহণ করে।
- LongPressDraggable<T>: long press-এর পর drag শুরু করে।
- DragTargetDetails<T>: accepted data ও drop offset।
- DragAnchorStrategy: feedback anchor strategy।
- DraggableDetails: drag end-এর তথ্য।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. axis: Axis.horizontal ও Axis.vertical পরীক্ষা করুন।
2. feedbackOffset পরিবর্তন করে feedback position পর্যবেক্ষণ করুন।
3. onDragEnd থেকে velocity ও offset দেখুন।
4. maxSimultaneousDrags শূন্য করে drag বন্ধ করুন।
5. Draggable<String> ও DragTarget<String> যুক্ত করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Draggable<T>
- LongPressDraggable<T>
- DragTarget<T>
- DragTargetDetails<T>
- DraggableDetails
- DragAnchorStrategy
- DragStartBehavior

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Chip-কে DragTarget-এ drop করে payload দেখান।
2. Horizontal-only draggable তৈরি করুন।
3. Drag cancel ও complete callback আলাদা করে দেখান।
4. একাধিক draggable item ও matching target তৈরি করুন।
================================================================================
*/
