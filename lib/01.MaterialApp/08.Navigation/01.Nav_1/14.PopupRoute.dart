import 'package:material_ui/material_ui.dart';

void main() => runApp(const PopupRouteLessonApp());

class PopupRouteLessonApp extends StatelessWidget {
  const PopupRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PopupRouteLessonPage(),
      );
}

class PopupRouteLessonPage extends StatefulWidget {
  const PopupRouteLessonPage({super.key});

  @override
  State<PopupRouteLessonPage> createState() => _PopupRouteLessonPageState();
}

class _PopupRouteLessonPageState extends State<PopupRouteLessonPage> {
  String _selection = 'Nothing selected';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PopupRoute')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PopupMenuButton<String>(
              tooltip: 'Open popup route',
              onSelected: (value) => setState(() => _selection = value),
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Edit', child: Text('Edit')),
                PopupMenuItem(value: 'Share', child: Text('Share')),
                PopupMenuItem(value: 'Delete', child: Text('Delete')),
              ],
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('Open popup menu'),
              ),
            ),
            const SizedBox(height: 16),
            Text(_selection),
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
PopupMenuButton চাপলে popup menu route open হয়। Option নির্বাচন করলে result
page-এ দেখানো হয়। PopupMenuRoute হলো PopupRoute-এর concrete implementation।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. PopupMenuButton menu trigger করে।
2. itemBuilder PopupMenuEntry list তৈরি করে।
3. PopupMenuItem.value selection result।
4. onSelected নির্বাচিত value দেয়।
5. PopupMenuRoute একটি PopupRoute subclass; এটি Navigator stack-এ overlay route যোগ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – POPUPROUTE
================================================================================
PopupRoute<T> হলো ModalRoute<T>-এর abstract subclass, যা current route-এর উপর
popup overlay দেখায়। PopupMenuRoute ও RawDialogRoute-এর মতো concrete route
এটির উপর ভিত্তি করে। সাধারণ app code-এ PopupRoute সরাসরি instantiate করা হয় না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
PopupRoute<T>:
- abstract class; সরাসরি constructor দিয়ে তৈরি করার জন্য নয়।
- barrierDismissible → bool: barrier tap-এ dismiss হবে কি না।
- barrierColor → Color?: modal barrier color।
- barrierLabel → String?: accessibility label।
- transitionDuration → Duration: transition duration।
- buildPage(context, animation, secondaryAnimation) → Widget।
- buildTransitions(context, animation, secondaryAnimation, child) → Widget।

Public concrete examples:
- RawDialogRoute<T>
- ModalBottomSheetRoute<T>

📌 PopupMenuButton/showMenu internally use a private popup-route implementation;
   PopupMenuRoute<T> is not a public Flutter API class.

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ModalRoute<T>: modal route base।
- PopupMenuButton<T>: popup menu trigger widget।
- PopupMenuItem<T>: menu item।
- showMenu<T>(): popup menu route show করে।
- RawDialogRoute<T>: lower-level dialog route।
- Navigator: route stack manage করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- showMenu() দিয়ে custom popup position নির্ধারণ করো।
- barrierDismissible behavior পরীক্ষা করো।
- PopupRoute ও PageRoute-এর পার্থক্য বোঝো।
- PopupMenuButton ও showMenu compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PopupRoute<T>
- ModalRoute<T>
- RawDialogRoute<T>
- ModalBottomSheetRoute<T>
- PopupMenuButton<T>
- PopupMenuItem<T>
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. PopupMenuButton-এ তিনটি action যোগ করো।
2. Selected value page-এ দেখাও।
3. showMenu() দিয়ে custom position menu তৈরি করো।
4. PopupRoute ও PageRoute compare করো।
================================================================================
*/