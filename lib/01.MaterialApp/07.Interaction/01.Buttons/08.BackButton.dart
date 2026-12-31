import 'package:material_ui/material_ui.dart';

void main() => runApp(const BackButtonLessonApp());

class BackButtonLessonApp extends StatelessWidget {
  const BackButtonLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const BackButtonHomePage(),
      );
}

class BackButtonHomePage extends StatelessWidget {
  const BackButtonHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('BackButton')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const BackButtonDetailsPage(),
              ),
            ),
            child: const Text('Open details page'),
          ),
        ),
      );
}

class BackButtonDetailsPage extends StatelessWidget {
  const BackButtonDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: const BackButton(),
          title: const Text('Details'),
        ),
        body: const Center(child: Text('Use the BackButton to return.')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Home page থেকে Details route push হয়। Details page-এর BackButton default
behavior-এ Navigator.maybePop() করে previous route-এ ফেরে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. BackButton back arrow icon দেখায়।
2. onPressed না দিলে nearest Navigator-এর maybePop behavior ব্যবহার করে।
3. Navigator.push() details route তৈরি করে।
4. BackButton current route pop করার চেষ্টা করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BACKBUTTON
================================================================================
BackButton navigation history-তে আগের route-এ ফেরার Material button। এটি
AppBar.leading-এ সাধারণত ব্যবহৃত হয়। Navigator pop সম্ভব না হলে default
maybePop behavior route policy সম্মান করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
BackButton({
  Key? key,
  Color? color,
  ButtonStyle? style,
  VoidCallback? onPressed,
})

- color: icon-এর color; Material 3-এ style-এর iconColor প্রাধান্য পেতে পারে।
- style: IconButton-এর ButtonStyle; icon button-এর visual/state style।
- onPressed: custom back callback; null হলে Navigator.maybePop(context) চলে।
- key: widget identity key।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CloseButton: close icon variant।
- Navigator.maybePop(): route policy সম্মান করে pop।
- Navigator.canPop(): pop সম্ভব কি না।
- AppBar.leading: leading navigation slot।
- PopScope: pop behavior control।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- custom onPressed দিয়ে Navigator.maybePop(context) call করো।
- root route-এ BackButton behavior পরীক্ষা করো।
- PopScope-এর সঙ্গে BackButton test করো।
- CupertinoNavigationBarBackButton-এর সঙ্গে compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- BackButton
- Navigator
- NavigatorState
- AppBar
- PopScope
- CloseButton

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Details route open করো।
2. BackButton দিয়ে আগের page-এ ফেরো।
3. custom onPressed callback যোগ করো।
4. PopScope-এর সঙ্গে behavior পরীক্ষা করো।
================================================================================
*/