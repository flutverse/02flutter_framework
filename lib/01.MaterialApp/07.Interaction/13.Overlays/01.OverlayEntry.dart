import 'package:material_ui/material_ui.dart';

void main() => runApp(const OverlayEntryLessonApp());

class OverlayEntryLessonApp extends StatelessWidget {
  const OverlayEntryLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: OverlayEntryLessonPage(),
      );
}

class OverlayEntryLessonPage extends StatefulWidget {
  const OverlayEntryLessonPage({super.key});

  @override
  State<OverlayEntryLessonPage> createState() => _OverlayEntryLessonPageState();
}

class _OverlayEntryLessonPageState extends State<OverlayEntryLessonPage> {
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
          elevation: 8,
          borderRadius: BorderRadius.circular(12),
          color: Colors.teal.shade100,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Expanded(child: Text('This content is in an OverlayEntry.')),
                IconButton(
                  onPressed: _toggleOverlay,
                  icon: const Icon(Icons.close),
                  tooltip: 'Close overlay',
                ),
              ],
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
        appBar: AppBar(title: const Text('OverlayEntry')),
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
Button চাপলে OverlayEntry insert হয়। আবার button বা overlay close icon চাপলে
entry remove ও dispose হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Overlay.of(context) nearest OverlayState দেয়।
2. OverlayEntry builder overlay content তৈরি করে।
3. OverlayState.insert(entry) entry overlay-তে যোগ করে।
4. entry.remove() overlay থেকে entry সরায়।
5. entry.dispose() entry resources release করে।
6. State.dispose() active entry cleanup করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – OVERLAYENTRY
================================================================================
OverlayEntry হলো Overlay-এর ভিতরে একটি independently managed visual entry।
Tooltip, popup, floating panel বা custom anchored UI-তে এটি ব্যবহার করা যায়।
Entry remove করার পরে dispose করাও জরুরি।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
OverlayEntry({
  required WidgetBuilder builder,
  bool opaque = false,
  bool maintainState = false,
  bool canSizeOverlay = false,
})

- builder: overlay widget builder।
- opaque: entry পুরো screen ঢেকে রাখে কি না।
- maintainState: covered entry-এর state maintain করবে কি না।
- canSizeOverlay: entry overlay-এর size নির্ধারণে অংশ নিতে পারবে কি না।
- markNeedsBuild() → void: entry rebuild request।
- remove() → void: overlay থেকে remove।
- dispose() → void: resource release।
- mounted → bool: entry mounted কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Overlay: entries-এর stack।
- OverlayState: insert/insertAll/rearrange/removeAll।
- OverlayPortal: declarative overlay alternative।
- CompositedTransformTarget/Follower: anchored overlay positioning।
- Positioned: Stack/Overlay positioning।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- opaque ও maintainState behavior compare করো।
- OverlayPortal-এর সঙ্গে তুলনা করো।
- CompositedTransformFollower দিয়ে target-এর সঙ্গে menu anchor করো।
- Route change হলে overlay cleanup নিশ্চিত করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- OverlayEntry
- Overlay
- OverlayState
- OverlayPortal
- CompositedTransformTarget
- CompositedTransformFollower
- Positioned

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. OverlayEntry insert করো।
2. Close button দিয়ে remove করো।
3. State dispose-এ cleanup করো।
4. Target widget-এর পাশে anchored popup তৈরি করো।
================================================================================
*/