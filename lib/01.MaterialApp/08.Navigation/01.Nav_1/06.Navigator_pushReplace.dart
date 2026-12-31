import 'package:material_ui/material_ui.dart';

void main() => runApp(const PushReplacementLessonApp());

class PushReplacementLessonApp extends StatelessWidget {
  const PushReplacementLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PushReplacementHomePage(),
      );
}

class PushReplacementHomePage extends StatelessWidget {
  const PushReplacementHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.pushReplacement')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) =>  Scaffold(
                  appBar: AppBar(title: Text('Replacement page')),
                  body: Center(child: Text('The previous route was replaced.')),
                ),
              ),
            ),
            child: const Text('Replace this route'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Button চাপলে current route-এর জায়গায় নতুন MaterialPageRoute বসে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Navigator.of(context) nearest NavigatorState দেয়।
2. pushReplacement নতুন route push করে current route replace করে।
3. MaterialPageRoute Material-style page transition দেয়।
4. পুরোনো route transition শেষে remove হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.PUSHREPLACEMENT
================================================================================
pushReplacement login/splash page-এর পরে home page দেখানোর মতো flow-এ কাজে লাগে,
যেখানে আগের page-এ Back করলে ফিরে যাওয়া উচিত নয়। এটি push() থেকে আলাদা: push()
পুরোনো route stack-এ রেখে দেয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.pushReplacement<T extends Object?, TO extends Object?>(
  Route<T> newRoute, {TO? result}
) → Future<T?>

- newRoute: নতুন route।
- result: replaced route-এর result।
- return: নতুন route pop হলে তার result Future complete হয়।

Related:
- NavigatorState.pushReplacement()
- NavigatorState.pushReplacementNamed()
- Navigator.push()

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- MaterialPageRoute<T>: Material page route।
- Route<T>: navigation route base class।
- NavigatorState: route stack controller।
- RouteSettings: route name/arguments।
- pushAndRemoveUntil(): multiple previous routes remove করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- push() ও pushReplacement() back stack compare করো।
- result parameter দিয়ে replaced route result pass করো।
- named route-এর জন্য pushReplacementNamed() ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- Route<T>
- MaterialPageRoute<T>
- RouteSettings
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Push ও pushReplacement-এর পার্থক্য পরীক্ষা করো।
2. Login page replace করে dashboard দেখাও।
3. Replacement route থেকে result return করো।
================================================================================
*/