// File: 02.iOS_Swipe_Back_Gesture.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const SwipeBackApp());
class SwipeBackApp extends StatelessWidget {
  const SwipeBackApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SwipeHomePage());
}
class SwipeHomePage extends StatelessWidget {
  const SwipeHomePage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Swipe Back')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (context) => const SwipeDetailsPage(),
          ),
        ),
        child: const Text('Open second page'),
      ),
    )),
  );
}
class SwipeDetailsPage extends StatelessWidget {
  const SwipeDetailsPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Second Page')),
    child: const Center(
      child: Text('Swipe from the left edge to go back.'),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPageRoute দিয়ে দ্বিতীয় page push করা হয়েছে। iOS-style route transition
ও supported platform-এ left-edge swipe back gesture পরীক্ষা করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp Cupertino navigation environment সরবরাহ করে।
2. Navigator.push route stack-এ নতুন page যোগ করে।
3. CupertinoPageRoute iOS page transition ব্যবহার করে।
4. Details page route stack-এর উপরে থাকে।
5. Back swipe বা back button route pop করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – IOS SWIPE BACK GESTURE
================================================================================
CupertinoPageRoute-এর interactive back gesture iOS navigation-এর পরিচিত
behavior। Gesture সাধারণত route stack-এ আগের page থাকলে এবং route transition
সমর্থন করলে কাজ করে। এটি নিজে GestureDetector দিয়ে implement করতে হয় না।
Custom pop handling থাকলে gesture behavior প্রভাবিত হতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- CupertinoPageRoute(builder:): Cupertino page route তৈরি করে।
- Navigator.push(): নতুন route push করে।
- Navigator.pop(): current route pop করে।
- CupertinoPageRoute.title: back button title hint।
- CupertinoPageRoute.fullscreenDialog: fullscreen dialog presentation।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoApp: Cupertino navigation defaults।
- CupertinoPageScaffold: page layout।
- Navigator: route stack management।
- PopScope: route pop attempt observe/control করে।
- Route: navigation stack-এর একটি entry।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- Details page থেকে system back ও edge swipe পরীক্ষা করুন।
- PopScope যোগ করে pop behavior observe করুন।
- nested Navigator-এ gesture পরীক্ষা করুন।
- fullscreenDialog route-এর gesture behavior তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPageRoute
- CupertinoApp
- CupertinoPageScaffold
- Navigator
- PopScope
- Route
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তৃতীয় page যোগ করুন।
2. back button title configure করুন।
3. PopScope দিয়ে pop attempt detect করুন।
4. nested navigation-এর behavior পরীক্ষা করুন।
================================================================================
*/