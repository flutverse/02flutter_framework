import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DraggableScrollableSheetPracticeApp());

class DraggableScrollableSheetPracticeApp extends StatelessWidget {
  const DraggableScrollableSheetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DraggableScrollableSheetPage(),
    );
  }
}

class DraggableScrollableSheetPage extends StatefulWidget {
  const DraggableScrollableSheetPage({super.key});

  @override
  State<DraggableScrollableSheetPage> createState() =>
      _DraggableScrollableSheetPageState();
}

class _DraggableScrollableSheetPageState
    extends State<DraggableScrollableSheetPage> {
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  @override
  void dispose() {
    _sheetController.dispose();
    super.dispose();
  }

  void _expandSheet() {
    if (!_sheetController.isAttached) return;

    _sheetController.animateTo(
      0.9,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DraggableScrollableSheet Practice')),
      body: Stack(
        children: [
          Container(
            color: Colors.teal.shade50,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(16),
            child: const Text('Drag the sheet up or down'),
          ),
          Positioned(
            top: 56,
            left: 16,
            child: ElevatedButton(
              onPressed: _expandSheet,
              child: const Text('Expand sheet'),
            ),
          ),
          DraggableScrollableSheet(
            controller: _sheetController,
            initialChildSize: 0.3,
            minChildSize: 0.15,
            maxChildSize: 0.9,
            snap: true,
            snapSizes: const [0.3, 0.6],
            snapAnimationDuration: const Duration(milliseconds: 250),
            shouldCloseOnMinExtent: false,
            builder: (context, scrollController) {
              return Material(
                elevation: 8,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                clipBehavior: Clip.antiAlias,
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: 30,
                  itemBuilder: (context, index) => ListTile(
                    leading: const Icon(Icons.drag_handle),
                    title: Text('Sheet item ${index + 1}'),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. DraggableScrollableSheetPage একটি StatefulWidget।
2. DraggableScrollableController sheet-এর current size ও animation control করে।
3. initialChildSize: 0.3 parent height-এর 30% দিয়ে শুরু করে।
4. minChildSize ও maxChildSize sheet-এর minimum/maximum height fraction নির্ধারণ করে।
5. snap: true user drag release করলে snap point-এ settle করে।
6. snapSizes: [0.3, 0.6] অতিরিক্ত snap points নির্ধারণ করে; min/max নিজে থেকেই অন্তর্ভুক্ত।
7. builder callback একটি ScrollController দেয়; সেটি ListView-তে ব্যবহার করা হয়েছে।
8. Expand button controller.animateTo() দিয়ে sheet বড় করে।
9. dispose() method-এ DraggableScrollableController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DRAGGABLESCROLLABLESHEET
================================================================================

📌 DraggableScrollableSheet-এর কাজ:
   - একটি scrollable sheet তৈরি করে, যা vertical drag-এ প্রথমে resize হয়।
   - min/max size-এ পৌঁছানোর পর একই gesture inner scrollable-এর content scroll করে।
   - Bottom sheet, map detail panel, filter panel ও expandable content-এর জন্য উপযোগী।

📌 Widget type:
   - DraggableScrollableSheet একটি StatefulWidget।
   - builder callback-এ ScrollController সরবরাহ করে; সেই controller inner scrollable-এ
     ব্যবহার করতে হবে।

📌 Size values:
   - initialChildSize, minChildSize ও maxChildSize parent height-এর fraction।
   - Range 0.0 থেকে 1.0।
   - minChildSize <= initialChildSize <= maxChildSize হতে হবে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. initialChildSize default 0.5।
   2. minChildSize default 0.25।
   3. maxChildSize default 1.0।
   4. expand default true; sheet parent-এর available space fill করে।
   5. snap default false।
   6. snapSizes default null।
   7. snapAnimationDuration default null; null হলে velocity অনুযায়ী snap duration হয়।
   8. controller default null।
   9. shouldCloseOnMinExtent default true।
   10. builder required।
   11. Inner scrollable-এ builder-এর ScrollController ব্যবহার না করলে sheet resize
       gesture কাজ করবে না।
   12. snap শুধুমাত্র user drag release-এর ক্ষেত্রে প্রযোজ্য; controller.animateTo()
       ও jumpTo() snap points উপেক্ষা করে।

📌 Snap behavior:
   - snap true হলে minChildSize ও maxChildSize implicit snap points।
   - snapSizes দিয়ে মাঝখানের অতিরিক্ত snap points নির্ধারণ করা যায়।
   - snapSizes increasing order-এ এবং min/max range-এর মধ্যে থাকতে হবে।
   - Programmatic animateTo/jumpTo snapSizes অনুসরণ করে না।

📌 shouldCloseOnMinExtent:
   - Minimum size-এ drag/fling করলে parent sheet close করা উচিত কি না—এমন notification
     পাঠায়।
   - এটি নিজে sheet dismiss করে না; parent widget notification handle করে।

📌 শেখার লক্ষ্য:
   - Sheet resize ও inner scrolling-এর coordination বোঝা।
   - Snap points configure করা।
   - DraggableScrollableController দিয়ে programmatic control করা।
   - Nested sheet ও parent notification behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DRAGGABLESCROLLABLESHEET
================================================================================

DraggableScrollableSheet({
  Key? key,
  double initialChildSize = 0.5,
  double minChildSize = 0.25,
  double maxChildSize = 1.0,
  bool expand = true,
  bool snap = false,
  List<double>? snapSizes,
  Duration? snapAnimationDuration,
  DraggableScrollableController? controller,
  bool shouldCloseOnMinExtent = true,
  required ScrollableWidgetBuilder builder,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. initialChildSize → double
   - Default 0.5।
   - Parent height-এর fraction হিসেবে initial sheet size।

3. minChildSize → double
   - Default 0.25।
   - Parent height-এর fraction হিসেবে minimum size।

4. maxChildSize → double
   - Default 1.0।
   - Parent height-এর fraction হিসেবে maximum size।

5. expand → bool
   - Default true।
   - Parent-এর available space fill করবে কি না।

6. snap → bool
   - Default false।
   - User drag release করলে snap point-এ settle করবে কি না।

7. snapSizes → List<double>?
   - Default null।
   - Additional snap point-এর sorted fraction list।
   - minChildSize ও maxChildSize implicit snap point।

8. snapAnimationDuration → Duration?
   - Default null।
   - Snap animation-এর duration নির্ধারণ করে।

9. controller → DraggableScrollableController?
   - Default null।
   - Sheet size read ও programmatically change করে।

10. shouldCloseOnMinExtent → bool
    - Default true।
    - Minimum extent-এ পৌঁছালে parent close notification-এ এই value পাঠায়।

11. builder → ScrollableWidgetBuilder
    - Required।
    - BuildContext ও inner ScrollController নিয়ে child scrollable তৈরি করে।

================================================================================
🇧🇩 4.1 SCROLLABLEWIDGETBUILDER – CALLBACK
================================================================================

typedef ScrollableWidgetBuilder =
    Widget Function(
      BuildContext context,
      ScrollController scrollController,
    );

📌 Parameters:

1. context
   - Current builder BuildContext।

2. scrollController
   - Sheet-এর resize ও inner scroll coordinate করার controller।
   - ListView, GridView, SingleChildScrollView বা CustomScrollView-এ দিতে হবে।

================================================================================
🇧🇩 4.2 DRAGGABLESCROLLABLECONTROLLER – PROPERTIES AND METHODS
================================================================================

DraggableScrollableController()

📌 Controller একটি সময়ে একটি DraggableScrollableSheet control করতে পারে। আগের sheet
   dispose হলে controller নতুন sheet-এ reuse করা যায়।

📌 Properties:

1. isAttached → bool
   - Controller কোনো DraggableScrollableSheet-এর সঙ্গে attached কি না।

2. size → double
   - Current sheet size; parent height-এর fraction।
   - Attached না থাকলে read করা যাবে না।

3. pixels → double
   - Current sheet height in logical pixels।
   - Attached না থাকলে read করা যাবে না।

📌 Methods:

1. animateTo(
     double size, {
       required Duration duration,
       required Curve curve,
     }
   ) → Future<void>
   - নির্দিষ্ট fractional size-এ animate করে।
   - snap ও snapSizes programmatic animation-এ প্রয়োগ হয় না।

2. jumpTo(double size) → void
   - Animation ছাড়া নির্দিষ্ট size-এ যায়।
   - snap ও snapSizes উপেক্ষা করে।

3. reset() → void
   - Sheet-কে initialChildSize-এ ফিরিয়ে নেয়।

4. addListener(VoidCallback listener) → void
   - Sheet size change observe করে।

5. removeListener(VoidCallback listener) → void
   - Listener remove করে।

6. sizeToPixels(double size) → double
   - Fractional size-কে logical pixels-এ convert করে।

7. pixelsToSize(double pixels) → double
   - Logical pixels-কে fractional size-এ convert করে।

8. dispose() → void
   - Controller resource release করে।

================================================================================
🇧🇩 4.3 DRAGGABLESCROLLABLENOTIFICATION – PROPERTIES
================================================================================

1. extent → double
   - Current sheet extent fraction।

2. minExtent → double
   - Minimum sheet extent fraction।

3. maxExtent → double
   - Maximum sheet extent fraction।

4. initialExtent → double
   - Initial sheet extent fraction।

5. shouldCloseOnMinExtent → bool
   - Parent close behavior-এর signal।

6. context → BuildContext
   - Notification পাঠানো sheet-এর context।

📌 NotificationListener<DraggableScrollableNotification> দিয়ে sheet size change
   observe করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. DraggableScrollableController
   - Sheet size programmatically control করে।

2. DraggableScrollableNotification
   - Sheet extent change notification পাঠায়।

3. DraggableScrollableActuator
   - Descendant sheet reset করার notification পাঠাতে পারে।
   - DraggableScrollableActuator.reset(context) → bool দিয়ে descendant sheet reset request পাঠায়।

4. ScrollController
   - Builder-provided inner scrollable controller।

5. BottomSheet
   - Material bottom sheet surface তৈরি করে।

6. showModalBottomSheet
   - Modal bottom sheet দেখায়; isScrollControlled true হলে draggable sheet ব্যবহার করা যায়।

7. NotificationListener
   - DraggableScrollableNotification listen করে।

8. ListView / GridView / CustomScrollView
   - Builder callback-এর scrollable child।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic sheet

DraggableScrollableSheet(
  initialChildSize: 0.4,
  minChildSize: 0.2,
  maxChildSize: 0.9,
  builder: (context, controller) {
    return ListView(
      controller: controller,
      children: const [
        ListTile(title: Text('One')),
        ListTile(title: Text('Two')),
      ],
    );
  },
);

📌 B. Snap points

DraggableScrollableSheet(
  initialChildSize: 0.3,
  minChildSize: 0.2,
  maxChildSize: 0.9,
  snap: true,
  snapSizes: const [0.5, 0.7],
  builder: (context, controller) {
    return ListView(
      controller: controller,
      children: const [
        ListTile(title: Text('One')),
        ListTile(title: Text('Two')),
      ],
    );
  },
);

📌 C. Programmatic expansion

if (_sheetController.isAttached) {
  _sheetController.animateTo(
    0.9,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

📌 D. Reset to initial size

if (_sheetController.isAttached) {
  _sheetController.reset();
}

📌 E. Listen to size changes

_sheetController.addListener(() {
  if (_sheetController.isAttached) {
    debugPrint('Sheet size: ${_sheetController.size}');
  }
});

📌 F. Observe extent notifications

NotificationListener<DraggableScrollableNotification>(
  onNotification: (notification) {
    debugPrint('Extent: ${notification.extent}');
    return false;
  },
  child: DraggableScrollableSheet(
    builder: (context, controller) {
      return ListView(
        controller: controller,
        children: const [
          ListTile(title: Text('One')),
        ],
      );
    },
  ),
);

📌 G. Modal bottom sheet integration

showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (context) {
    return DraggableScrollableSheet(
      expand: false,
      builder: (context, controller) {
        return ListView(
          controller: controller,
          children: const [
            ListTile(title: Text('One')),
            ListTile(title: Text('Two')),
          ],
        );
      },
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- DraggableScrollableSheet
- DraggableScrollableController
- DraggableScrollableNotification
- DraggableScrollableActuator
- ScrollableWidgetBuilder
- ScrollController
- NotificationListener
- BottomSheet
- showModalBottomSheet
- ListView
- GridView
- CustomScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a sheet with initialChildSize 0.3.
2. Change minChildSize and maxChildSize.
3. Use the builder-provided ScrollController in ListView.
4. Remove the provided controller and observe the drag/scroll behavior.
5. Enable snap and add multiple snapSizes.
6. Change snapAnimationDuration.
7. Use DraggableScrollableController.animateTo().
8. Use jumpTo() and reset().
9. Listen to DraggableScrollableNotification.
10. Use shouldCloseOnMinExtent in a parent sheet.
11. Integrate DraggableScrollableSheet with showModalBottomSheet.
12. Test mouse drag behavior on desktop and web.

================================================================================
*/
