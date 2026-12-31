import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FramePipelinePracticeApp());

class FramePipelinePracticeApp extends StatelessWidget {
  const FramePipelinePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FramePipelinePage(),
    );
  }
}

class FramePipelinePage extends StatefulWidget {
  const FramePipelinePage({super.key});

  @override
  State<FramePipelinePage> createState() => _FramePipelinePageState();
}

class _FramePipelinePageState extends State<FramePipelinePage> {
  final GlobalKey _boxKey = GlobalKey();
  String _message = 'Waiting for first frame';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;

      final renderObject = _boxKey.currentContext?.findRenderObject();

      if (renderObject is RenderBox) {
        setState(() {
          _message = 'First frame completed: ${renderObject.size}';
        });
      }
    });
  }

  Future<void> _waitForFrame() async {
    await WidgetsBinding.instance.endOfFrame();

    if (!mounted) return;

    setState(() {
      _message = 'endOfFrame completed';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Frame Pipeline Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              key: _boxKey,
              width: 220,
              height: 100,
              color: Colors.teal,
              alignment: Alignment.center,
              child: const Text(
                'Frame content',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            Text(_message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _waitForFrame,
              child: const Text('Wait for frame'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. initState() প্রথম frame-এর আগে execute হয়।
2. addPostFrameCallback() callback register করে; এটি current/next frame শেষে চলে।
3. Callback-এর মধ্যে GlobalKey দিয়ে mounted RenderBox access করা হয়েছে।
4. RenderBox.size layout complete হওয়ার পর available।
5. mounted check State dispose হয়ে গেলে context/setState access বন্ধ করে।
6. endOfFrame Future বর্তমান/পরবর্তী frame-এর post-frame phase complete হওয়া পর্যন্ত wait করে।
7. Post-frame callback নিজে নতুন frame schedule করে না।

================================================================================
🇧🇩 3. LEARNING TOPIC – FRAME CALLBACKS AND FRAME PIPELINE
================================================================================

📌 Frame Pipeline কী?
   - Flutter একটি visual frame তৈরি ও submit করতে build, layout, paint, compositing ও
     rasterization কাজ নির্দিষ্ট order-এ চালায়।
   - বিস্তারিত phase order: 08.Render_Tree/04.Pipeline_Phases.dart।

📌 এই lesson-এর focus:
   - Frame কখন schedule হয়।
   - Frame শুরু/শেষের callback।
   - Post-frame callback দিয়ে layout/paint-এর পর কাজ করা।
   - endOfFrame Future দিয়ে frame completion await করা।

📌 Common use cases:
   1. First frame-এর পরে RenderBox size পড়া।
   2. Initial layout-এর পরে ScrollController jump/animate করা।
   3. Build/layout complete হওয়ার পরে dialog/snackbar দেখানো।
   4. Frame-এর পরে UI-dependent measurement করা।

📌 Important:
   1. addPostFrameCallback একবার চলে; recurring callback নয়।
   2. Callback cancel করার API নেই।
   3. Callback নিজে নতুন frame schedule করে না।
   4. Widget dispose হয়ে গেলে mounted check জরুরি।
   5. build() method-এর ভিতরে প্রতিবার addPostFrameCallback register করলে duplicate callbacks
      তৈরি হতে পারে; initState বা controlled lifecycle ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - addPostFrameCallback() ব্যবহার করা।
   - endOfFrame await করা।
   - Layout completion-এর পরে RenderBox size পড়া।
   - Frame scheduling callback ও post-frame callback আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – WIDGETSBINDING / SCHEDULERBINDING
================================================================================

📌 A. WidgetsBinding.instance

   - Flutter widget framework-এর binding singleton।
   - SchedulerBinding functionality-সহ frame lifecycle manage করে।

📌 B. addPostFrameCallback()

void addPostFrameCallback(
  FrameCallback callback, {
  String debugLabel = 'callback',
})

1. callback → FrameCallback
   - FrameCallback হলো void Function(Duration timeStamp)।
   - Current frame-এর post-frame phase-এ অথবা পরবর্তী frame শেষে execute হয়।

2. debugLabel → String
   - Default 'callback'।
   - Debug tracing label।

📌 C. endOfFrame

Future<void> get endOfFrame

   - Current frame-এর end পর্যন্ত Future wait করে।
   - Scheduler idle থাকলে প্রয়োজন অনুযায়ী frame schedule করতে পারে।

================================================================================
🇧🇩 4.1 SCHEDULERBINDING – FRAME METHODS
================================================================================

1. scheduleFrame() → void
   - Frame request করে।

2. scheduleFrameCallback(
     FrameCallback callback, {
       bool rescheduling = false,
     }
   ) → int
   - Next frame-এর start phase-এ callback schedule করে।
   - Callback id ফেরত দেয়।

3. cancelFrameCallbackWithId(int id) → void
   - scheduleFrameCallback() দিয়ে registered callback cancel করে।

4. addPostFrameCallback(
     FrameCallback callback, {
       String debugLabel = 'callback',
     }
   ) → void
   - Frame-এর end-এ callback schedule করে।
   - Cancel করা যায় না।

================================================================================
🇧🇩 4.2 FRAME CALLBACK TYPES
================================================================================

1. FrameCallback
   - void Function(Duration timeStamp)
   - Frame timestamp সহ callback।

2. TimingsCallback
   - FrameTiming list গ্রহণ করে frame timing notification দেয়।

3. PointerRoute
   - Pointer event routing callback; frame callback নয়।

📌 scheduleFrameCallback ও addPostFrameCallback-এর timing আলাদা:
   - scheduleFrameCallback: frame শুরুতে।
   - addPostFrameCallback: frame শেষে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. WidgetsBinding
   - Widget framework ও frame lifecycle binding।

2. SchedulerBinding
   - Frame scheduling ও callback phases পরিচালনা করে।

3. FrameCallback
   - Frame timestamp callback type।

4. FrameTiming
   - Build/raster timing information।

5. RenderBox
   - Layout size ও geometry access করে।

6. BuildContext
   - Element tree location access করে।

7. GlobalKey
   - Widget/Element/State/RenderObject location access করতে পারে।

8. State.mounted
   - State বর্তমানে tree-তে mounted কি না জানায়।

9. WidgetsBindingObserver
   - App lifecycle/metrics/platform events observe করে; frame callback-এর বিকল্প নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read widget size after layout

WidgetsBinding.instance.addPostFrameCallback((_) {
  final renderObject = key.currentContext?.findRenderObject();

  if (renderObject is RenderBox) {
    debugPrint('Size: ${renderObject.size}');
  }
});

📌 B. Wait for frame completion

await WidgetsBinding.instance.endOfFrame;

📌 C. Schedule at next frame start

SchedulerBinding.instance.scheduleFrameCallback((timeStamp) {
  debugPrint('Frame start: $timeStamp');
});

📌 D. Cancel scheduled frame callback

final callbackId = SchedulerBinding.instance.scheduleFrameCallback((_) {
  debugPrint('Scheduled callback');
});

SchedulerBinding.instance.cancelFrameCallbackWithId(callbackId);

📌 E. Avoid callback duplication
   - Callback initState-এ একবার register করো।
   - build() method-এর ভিতরে uncontrolled callback registration এড়িয়ে চলো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- WidgetsBinding
- SchedulerBinding
- FrameCallback
- TimingsCallback
- FrameTiming
- RenderBox
- BuildContext
- GlobalKey
- State
- WidgetsBindingObserver

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and read RenderBox.size after first frame.
2. Compare initState() and addPostFrameCallback().
3. Use endOfFrame and update a message.
4. Schedule a callback using scheduleFrameCallback().
5. Cancel a scheduled frame callback.
6. Explain why addPostFrameCallback cannot be cancelled.
7. Add mounted checks to asynchronous callbacks.
8. Measure a widget after layout.
9. Compare frame-start and post-frame callback timing.
10. Explain why post-frame callbacks should not be registered on every build.

================================================================================
*/
