import 'package:flutter/material.dart';

void main() => runApp(const LocalHistoryRouteLessonApp());

class LocalHistoryRouteLessonApp extends StatelessWidget {
  const LocalHistoryRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LocalHistoryRoutePage(),
      );
}

class LocalHistoryRoutePage extends StatefulWidget {
  const LocalHistoryRoutePage({super.key});

  @override
  State<LocalHistoryRoutePage> createState() => _LocalHistoryRoutePageState();
}

class _LocalHistoryRoutePageState extends State<LocalHistoryRoutePage> {
  LocalHistoryEntry? _entry;
  bool _panelVisible = false;

  void _showPanel() {
    if (_panelVisible) return;

    final entry = LocalHistoryEntry(
      onRemove: () {
        if (!mounted) return;
        setState(() {
          _panelVisible = false;
          _entry = null;
        });
      },
    );

    ModalRoute.of(context)?.addLocalHistoryEntry(entry);
    setState(() {
      _entry = entry;
      _panelVisible = true;
    });
  }

  @override
  void dispose() {
    _entry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LocalHistoryRoute')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: _panelVisible ? null : _showPanel,
              child: const Text('Show local panel'),
            ),
            if (_panelVisible)
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                color: Colors.teal.shade100,
                child: const Text('Press Back to close this panel first.'),
              ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Show local panel চাপলে current route-এ LocalHistoryEntry যোগ হয়। Back চাপলে
প্রথমে local panel বন্ধ হয়; দ্বিতীয় Back-এ page route pop হতে পারে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. LocalHistoryEntry route-এর ভিতরে local navigation state represent করে।
2. ModalRoute.of(context) current ModalRoute access করে।
3. addLocalHistoryEntry(entry) local history stack-এ entry যোগ করে।
4. Navigator.pop/back local entry remove করলে onRemove callback চলে।
5. entry.remove() entry manually remove করে।
6. dispose() route/page lifecycle শেষ হলে entry release করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LOCALHISTORYROUTE
================================================================================
LocalHistoryRoute হলো Route<T>-এর mixin, যা route-এর ভিতরে local history stack
manage করে। ModalRoute এটি implement করে। Expandable panel, nested local view
বা route না বদলে Back action handle করতে LocalHistoryEntry ব্যবহার করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
LocalHistoryEntry({
  VoidCallback? onRemove,
  bool impliesAppBarDismissal = true,
})

- onRemove: entry remove হলে callback।
- impliesAppBarDismissal: AppBar automatically dismiss affordance দেখাবে কি না।
- remove() → void: entry manually remove করে।

LocalHistoryRoute<T>:
- addLocalHistoryEntry(LocalHistoryEntry entry) → void
- removeLocalHistoryEntry(LocalHistoryEntry entry) → void
- willHandlePopInternally → bool

ModalRoute<T>.addLocalHistoryEntry(entry)
- Current route-এর local history-তে entry যোগ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ModalRoute<T>: LocalHistoryRoute mixin implement করে।
- Navigator.pop(): local history থাকলে route-এর internal state আগে pop করে।
- LocalHistoryEntry: local history item।
- Route<T>: route base class।
- PopScope<T>: route pop policy control।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- একাধিক LocalHistoryEntry যোগ করে LIFO behavior পরীক্ষা করো।
- impliesAppBarDismissal false করে AppBar behavior compare করো।
- entry.remove() দিয়ে programmatically panel বন্ধ করো।
- Bottom sheet-এর back handling-এর সঙ্গে তুলনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- LocalHistoryRoute<T>
- LocalHistoryEntry
- ModalRoute<T>
- Route<T>
- Navigator
- PopScope<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. LocalHistoryEntry দিয়ে expandable panel তৈরি করো।
2. Back চাপলে panel hide করো।
3. একাধিক local history entry stack করো।
4. Local history empty হলে route pop হতে দাও।
================================================================================
*/