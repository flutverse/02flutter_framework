import 'package:material_ui/material_ui.dart';

void main() => runApp(const DragTargetLessonApp());

class DragTargetLessonApp extends StatelessWidget {
  const DragTargetLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: DragTargetLessonPage(),
      );
}

class DragTargetLessonPage extends StatefulWidget {
  const DragTargetLessonPage({super.key});

  @override
  State<DragTargetLessonPage> createState() => _DragTargetLessonPageState();
}

class _DragTargetLessonPageState extends State<DragTargetLessonPage> {
  String _received = 'Drop an item here';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('DragTarget')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Draggable<String>(
                data: 'Flutter item',
                feedback: Material(
                  color: Colors.transparent,
                  child: Chip(
                    backgroundColor: Colors.teal.shade100,
                    label: const Text('Flutter item'),
                  ),
                ),
                child: const Chip(label: Text('Drag this item')),
              ),
              const SizedBox(height: 24),
              DragTarget<String>(
                onAcceptWithDetails: (details) {
                  setState(() => _received = details.data);
                },
                builder: (context, candidates, rejected) => Container(
                  width: 260,
                  height: 140,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: candidates.isNotEmpty
                        ? Colors.teal.shade200
                        : Colors.teal.shade50,
                    border: Border.all(color: Colors.teal),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    candidates.isNotEmpty ? 'Release to drop' : _received,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে DragTarget widget-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- DragTarget<T> Draggable<T> বা LongPressDraggable<T> থেকে আসা matching data গ্রহণের স্থান। Builder candidate/rejected draggable-এর তথ্য পায় এবং drop acceptance callback payload প্রক্রিয়া করে।
- Example-এর state ও callback পর্যবেক্ষণ করে interaction-এর ফলাফল বুঝুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – DRAGTARGET
================================================================================
DragTarget<T> Draggable<T> বা LongPressDraggable<T> থেকে আসা matching data গ্রহণের স্থান। Builder candidate/rejected draggable-এর তথ্য পায় এবং drop acceptance callback payload প্রক্রিয়া করে।

গুরুত্বপূর্ণ:
- Generic type T source ও target-এর payload type সামঞ্জস্য রাখে।
- Dismissible ব্যবহারে প্রতিটি item-এর stable unique Key দিতে হবে।
- DropdownButton-এর selected value items-এর value-এর সঙ্গে মিলতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DragTarget<T>({
  Key? key,
  required DragTargetBuilder<T> builder,
  DragTargetWillAccept<T>? onWillAccept,
  DragTargetAccept<T>? onAccept,
  DragTargetLeave<T>? onLeave,
  DragTargetMove<T>? onMove,
  DragTargetWillAcceptWithDetails<T>? onWillAcceptWithDetails,
  DragTargetAcceptWithDetails<T>? onAcceptWithDetails,
})

প্রধান parameter:
- builder: context, candidateData এবং rejectedData দিয়ে target UI build করে।
- onWillAcceptWithDetails: details.data যাচাই করে drop গ্রহণযোগ্য কি না জানায়।
- onAcceptWithDetails: গ্রহণ করা payload ও offset-সহ callback।
- onLeave: draggable target ছেড়ে গেলে callback।
- onMove: target-এর উপর draggable নড়লে callback।
- onWillAccept/onAccept: legacy callback; নতুন code-এ details-সহ variant ব্যবহার করুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Draggable<T>: drag source।
- LongPressDraggable<T>: long-press drag source।
- DragTargetDetails<T>: data ও offset ধারণ করে।
- DragTargetBuilder<T>: target-এর builder callback type।
- DragTargetMoveDetails<T>: move event-এর তথ্য।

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
- DragTarget
- Draggable<T>: drag source।
- LongPressDraggable<T>: long-press drag source।
- DragTargetDetails<T>: data ও offset ধারণ করে।
- DragTargetBuilder<T>: target-এর builder callback type।
- DragTargetMoveDetails<T>: move event-এর তথ্য।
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
