import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouteOverlaysLessonApp());

class RouteOverlaysLessonApp extends StatelessWidget {
  const RouteOverlaysLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: RouteOverlaysLessonPage(),
      );
}

class RouteOverlaysLessonPage extends StatefulWidget {
  const RouteOverlaysLessonPage({super.key});

  @override
  State<RouteOverlaysLessonPage> createState() => _RouteOverlaysLessonPageState();
}

class _RouteOverlaysLessonPageState extends State<RouteOverlaysLessonPage> {
  OverlayEntry? _entry;

  void _toggleOverlay() {
    if (_entry != null) {
      _entry!.remove();
      _entry!.dispose();
      _entry = null;
      setState(() {});
      return;
    }

    _entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 120,
        left: 24,
        right: 24,
        child: Material(
          color: Colors.teal.shade100,
          elevation: 8,
          child: ListTile(
            title: const Text('Overlay route layer'),
            trailing: IconButton(
              onPressed: _toggleOverlay,
              icon: const Icon(Icons.close),
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_entry!);
    setState(() {});
  }

  @override
  void dispose() {
    _entry?.remove();
    _entry?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Route and Overlay')),
        body: Center(
          child: ElevatedButton(
            onPressed: _toggleOverlay,
            child: Text(_entry == null ? 'Show overlay' : 'Remove overlay'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই example OverlayEntry দিয়ে floating panel তৈরি করে। Button tap করলে entry
OverlayState-এ insert হয়; close button tap করলে remove ও dispose হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. OverlayEntry.builder overlay-এর visual content তৈরি করে।
2. Overlay.of(context) nearest OverlayState দেয়।
3. OverlayState.insert(entry) entry overlay stack-এ যোগ করে।
4. entry.remove() overlay থেকে entry সরায়।
5. entry.dispose() entry আর ব্যবহার হবে না জানিয়ে resources release করে।
6. State.dispose() app page destroy হলে remaining entry cleanup করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTES AND OVERLAYS
================================================================================
Overlay হলো stack-based widget যা একটির উপর আরেকটি floating entry paint করে।
Navigator route-গুলোও Navigator-এর Overlay-এ route entry হিসেবে উপস্থাপিত হয়।
তবে manually inserted OverlayEntry নিজে Route নয়; এতে Navigator push/pop history
বা route result automatically তৈরি হয় না।

OverlayEntry use case:
- Tooltip বা anchored floating panel
- Custom popup/dropdown
- Temporary in-app notification
- Floating controls

Dialog, modal bottom sheet ও page navigation-এর জন্য সাধারণত Navigator route API
ব্যবহার করো; শুধু floating UI-এর জন্য OverlayEntry উপযোগী।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Overlay.of(
  BuildContext context, {
  bool rootOverlay = false,
  Widget? debugRequiredFor,
}) → OverlayState
- Nearest OverlayState দেয়; rootOverlay true হলে root overlay খোঁজে।
- Ancestor Overlay না থাকলে FlutterError throw করে।

Overlay.maybeOf(
  BuildContext context, {
  bool rootOverlay = false,
}) → OverlayState?
- Overlay না থাকলে null দেয়।

OverlayEntry({
  required WidgetBuilder builder,
  bool opaque = false,
  bool maintainState = false,
  bool canSizeOverlay = false,
})

OverlayEntry properties:
- builder → WidgetBuilder: entry content builder।
- opaque → bool: entry সম্পূর্ণ opaque কি না; true হলে নিচের entry visibility optimization হয়।
- maintainState → bool: নিচের entry ঢেকে গেলেও subtree mounted রাখে।
- canSizeOverlay → bool: entry overlay-এর size নির্ধারণে অংশ নেবে কি না।
- mounted → bool: entry বর্তমানে mounted কি না।

OverlayEntry methods:
1. remove() → void
   - Overlay থেকে entry সরায়; একবারই call করতে হবে।
2. dispose() → void
   - Entry আর ব্যবহার হবে না জানায়; remove-এর পরে call করো।
3. markNeedsBuild() → void
   - Entry builder আবার run করার request দেয়।

OverlayState methods:
1. insert(OverlayEntry entry, {OverlayEntry? below, OverlayEntry? above}) → void
2. insertAll(Iterable<OverlayEntry> entries, {OverlayEntry? below, OverlayEntry? above}) → void
3. rearrange(Iterable<OverlayEntry> newEntries, {OverlayEntry? below}) → void
4. remove(OverlayEntry entry) → void
5. setState(VoidCallback fn) → void

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator: route stack পরিচালনা করে; route content Overlay-এ render হয়।
- OverlayState: overlay entry insert/remove/rearrange করে।
- OverlayPortal: একই inherited-widget environment-এ overlay child দেখাতে সাহায্য করে।
- OverlayPortalController: OverlayPortal show/hide/toggle control করে।
- OverlayEntry: manually managed floating overlay entry।
- CompositedTransformTarget/CompositedTransformFollower: anchor ও overlay position sync করে।
- ModalBarrier: modal interaction block করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- maintainState true/false করে নিচের entry lifecycle compare করো।
- opaque true দিয়ে নিচের entry visibility behavior পরীক্ষা করো।
- Overlay.of(context, rootOverlay: true) ব্যবহার করে root overlay-তে insert করো।
- CompositedTransformFollower দিয়ে target widget-এর সঙ্গে popup align করো।
- OverlayPortal ও OverlayEntry-এর inherited context behavior compare করো।
- remove() ও dispose() lifecycle order ঠিক রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Overlay
- OverlayState
- OverlayEntry
- OverlayPortal
- OverlayPortalController
- Navigator
- ModalBarrier
- CompositedTransformTarget
- CompositedTransformFollower

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Button tap-এ OverlayEntry insert করো।
2. Close button দিয়ে entry remove ও dispose করো।
3. OverlayEntry-কে screen-এর top-right corner-এ position করো।
4. maintainState true করে hidden entry state পরীক্ষা করো।
5. একই UI DialogRoute ও OverlayEntry দিয়ে implement করে পার্থক্য লিখো।
================================================================================
*/
