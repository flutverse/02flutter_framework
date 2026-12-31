import 'package:material_ui/material_ui.dart';

void main() => runApp(const ScrollControllerLessonApp());

class ScrollControllerLessonApp extends StatelessWidget {
  const ScrollControllerLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: ScrollControllerLessonPage(),
      );
}

class ScrollControllerLessonPage extends StatefulWidget {
  const ScrollControllerLessonPage({super.key});

  @override
  State<ScrollControllerLessonPage> createState() =>
      _ScrollControllerLessonPageState();
}

class _ScrollControllerLessonPageState extends State<ScrollControllerLessonPage> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('ScrollController')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                spacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () => _controller.animateTo(
                      0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    ),
                    child: const Text('Top'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (!_controller.hasClients) return;
                      _controller.animateTo(
                        _controller.position.maxScrollExtent,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    },
                    child: const Text('Bottom'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _controller,
                itemCount: 30,
                itemBuilder: (context, index) => ListTile(
                  title: Text('Item ${index + 1}'),
                ),
              ),
            ),
          ],
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে ScrollController API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- ScrollController scrollable widget-এর ScrollPosition নিয়ন্ত্রণ ও পর্যবেক্ষণ করে। এটি scroll offset পড়া, jumpTo/animateTo এবং attached position access করতে ব্যবহৃত হয়।
- UI state পরিবর্তন ও scroll/progress callback পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – SCROLLCONTROLLER
================================================================================
ScrollController scrollable widget-এর ScrollPosition নিয়ন্ত্রণ ও পর্যবেক্ষণ করে। এটি scroll offset পড়া, jumpTo/animateTo এবং attached position access করতে ব্যবহৃত হয়।

গুরুত্বপূর্ণ:
- Determinate progress-এর value সাধারণত 0.0 থেকে 1.0-এর মধ্যে রাখুন।
- ScrollController ব্যবহার করলে owning State-এর dispose() method-এ dispose করুন।
- NotificationListener notification bubbling থামাতে true return করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ScrollController({
  double initialScrollOffset = 0.0,
  bool keepScrollOffset = true,
  String? debugLabel,
  void Function(ScrollPosition position)? onAttach,
  void Function(ScrollPosition position)? onDetach,
})

প্রধান parameter ও member:
- initialScrollOffset: প্রথম scroll offset।
- keepScrollOffset: PageStorage-তে scroll offset সংরক্ষণ করবে কি না।
- debugLabel: debugging label।
- offset: single attached position-এর pixels; একাধিক position থাকলে ব্যবহার করা যাবে না।
- position/positions: attached ScrollPosition access।
- hasClients: অন্তত একটি ScrollPosition attach হয়েছে কি না।
- jumpTo(double value): তাৎক্ষণিক scroll।
- animateTo(double offset, {required Duration duration, required Curve curve}): animated scroll Future।
- addListener/removeListener: scroll change observe।
- dispose(): controller resource release।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ScrollPosition: একটি scrollable-এর position state।
- ScrollMetrics: extent ও viewport metrics।
- Scrollbar: scroll position visualise করে।
- ScrollNotification: scroll event notification।
- PageStorageKey: scroll offset restoration-এর জন্য key।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Null ও নির্দিষ্ট value দিয়ে indeterminate/determinate behavior তুলনা করুন।
2. ছোট ও বড় content-এ scroll/refresh behavior পরীক্ষা করুন।
3. Accessibility semantics label/value যোগ করুন।
4. Controller/listener lifecycle সঠিকভাবে manage করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- ScrollController
- Scrollable
- ScrollMetrics
- NotificationListener
- ScrollController
- ProgressIndicator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এ progress/scroll state দৃশ্যমান করুন।
2. boundary value ও empty-content case পরীক্ষা করুন।
3. প্রয়োজনীয় callback বা controller যুক্ত করুন।
4. একটি বাস্তব loading/refresh/scroll use case তৈরি করুন।
================================================================================
*/
