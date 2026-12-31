import 'package:flutter/material.dart';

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
Draggable<String> থেকে payload drag করে DragTarget<String>-এ drop করলে target
accepted data দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Draggable.data payload define করে।
2. DragTarget<String> একই generic type accept করে।
3. onAcceptWithDetails accepted payload ও drag details দেয়।
4. candidates hover করা compatible draggable list।
5. rejected rejected candidate list।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DRAGTARGET
================================================================================
DragTarget<T> compatible Draggable<T> payload গ্রহণ করার drop area। এটি drag
hover, acceptance decision এবং drop result handle করে। Draggable ও DragTarget-এর
generic type compatible হতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DragTarget<T>({
  Key? key,
  required DragTargetBuilder<T> builder,
  DragTargetWillAcceptWithDetails<T>? onWillAcceptWithDetails,
  DragTargetAcceptWithDetails<T>? onAcceptWithDetails,
  DragTargetLeave<T>? onLeave,
  DragTargetMove<T>? onMove,
})

- builder: candidates ও rejected list দিয়ে target UI build করে।
- onWillAcceptWithDetails: payload accept হবে কি না।
- onAcceptWithDetails: accepted payload callback।
- onLeave: draggable target ছেড়ে গেলে।
- onMove: target-এর উপর drag move হলে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Draggable<T>: drag source।
- LongPressDraggable<T>: long-press drag source।
- DragTargetDetails<T>: accepted data ও offset।
- DraggableDetails: drag end details।
- DragTargetData: generic payload concept।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- onWillAcceptWithDetails দিয়ে validation করো।
- Multiple data types-এর জন্য sealed class payload ব্যবহার করো।
- rejected list অনুযায়ী target color বদলাও।
- DragTargetMoveDetails position ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- DragTarget<T>
- Draggable<T>
- LongPressDraggable<T>
- DragTargetDetails<T>
- DraggableDetails
- Offset

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি String item target-এ drop করো।
2. শুধু নির্দিষ্ট string accept করো।
3. candidates ও rejected UI আলাদা করো।
4. একাধিক DragTarget তৈরি করো।
================================================================================
*/