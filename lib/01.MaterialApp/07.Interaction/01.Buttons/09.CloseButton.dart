import 'package:material_ui/material_ui.dart';

void main() => runApp(const CloseButtonLessonApp());

class CloseButtonLessonApp extends StatelessWidget {
  const CloseButtonLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const CloseButtonHomePage(),
      );
}

class CloseButtonHomePage extends StatelessWidget {
  const CloseButtonHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('CloseButton')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const CloseButtonDetailsPage(),
              ),
            ),
            child: const Text('Open closable page'),
          ),
        ),
      );
}

class CloseButtonDetailsPage extends StatelessWidget {
  const CloseButtonDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: const CloseButton(),
          title: const Text('Closable page'),
        ),
        body: const Center(child: Text('CloseButton returns to the previous page.')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Home page থেকে closable page push হয়। AppBar-এর CloseButton default behavior-এ
current route close করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CloseButton X icon দেখায়।
2. onPressed null হলে default Navigator.maybePop behavior চলে।
3. এটি dialog/fullscreen surface বা dismissible page-এর close affordance হিসেবে
   ব্যবহার করা যায়।
4. Navigator.push() closable route তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CLOSEBUTTON
================================================================================
CloseButton হলো Material close icon button। BackButton-এর arrow icon-এর বদলে
X icon দেখায়। সাধারণত modal বা temporary page/surface বন্ধ করতে ব্যবহৃত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CloseButton({
  Key? key,
  Color? color,
  ButtonStyle? style,
  VoidCallback? onPressed,
})

- color: icon-এর color; Material 3-এ style-এর iconColor প্রাধান্য পেতে পারে।
- style: IconButton-এর ButtonStyle; icon button-এর visual/state style।
- onPressed: custom close callback; null হলে Navigator.maybePop(context) চলে।
- key: widget identity key।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- BackButton: back arrow button।
- Navigator.maybePop(): current route close attempt।
- showDialog(): modal dialog।
- showModalBottomSheet(): modal bottom sheet।
- AppBar.leading: close button placement।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Dialog-এর title row-এ CloseButton ব্যবহার করো।
- custom onPressed দিয়ে state update করো।
- BackButton ও CloseButton visual difference compare করো।
- PopScope-এর সঙ্গে close behavior পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- CloseButton
- BackButton
- Navigator
- NavigatorState
- AppBar
- PopScope

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Closable route তৈরি করো।
2. CloseButton দিয়ে route dismiss করো।
3. Dialog-এর AppBar-এ CloseButton ব্যবহার করো।
4. custom close callback তৈরি করো।
================================================================================
*/