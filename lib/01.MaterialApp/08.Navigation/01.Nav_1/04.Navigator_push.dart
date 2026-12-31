import 'package:material_ui/material_ui.dart';

void main() => runApp(const NavigatorPushLessonApp());

class NavigatorPushLessonApp extends StatelessWidget {
  const NavigatorPushLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const NavigatorPushHomePage(),
      );
}

class NavigatorPushHomePage extends StatefulWidget {
  const NavigatorPushHomePage({super.key});

  @override
  State<NavigatorPushHomePage> createState() => _NavigatorPushHomePageState();
}

class _NavigatorPushHomePageState extends State<NavigatorPushHomePage> {
  String _message = 'No result received';

  Future<void> _pushDetails() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (_) => const NavigatorPushDetailsPage(),
      ),
    );

    if (!mounted || result == null) return;
    setState(() => _message = result);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.push')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_message),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _pushDetails,
                child: const Text('Push details route'),
              ),
            ],
          ),
        ),
      );
}

class NavigatorPushDetailsPage extends StatelessWidget {
  const NavigatorPushDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Pushed Route')),
        body: Center(
          child: FilledButton.tonal(
            onPressed: () => Navigator.pop(context, 'Returned from details'),
            child: const Text('Pop with result'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Navigator.push<String>() একটি MaterialPageRoute<String> stack-এ যোগ করে।
Details page Navigator.pop(context, result) দিয়ে String ফেরত পাঠায়; push-এর
Future সেই result receive করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Navigator.push<T>(context, route) nearest Navigator-এ route push করে।
2. MaterialPageRoute<String> route result-এর generic type নির্ধারণ করে।
3. push() Future<String?> ফেরত দেয়; route pop না হওয়া পর্যন্ত Future complete হয় না।
4. Navigator.pop(context, 'Returned from details') route close করে result দেয়।
5. result null হতে পারে, যেমন কোনো result ছাড়া route pop হলে।
6. mounted check asynchronous Future completion-এর পরে State নিরাপদ রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.PUSH
================================================================================
Navigator.push হলো imperative navigation-এর প্রধান API। এটি current Navigator-এর
route stack-এর top-এ নতুন Route যোগ করে এবং নতুন route-এর result-এর জন্য Future
ফেরত দেয়। Route<T> ও pop-এর result type T একই রাখা উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.push<T extends Object?>(
  BuildContext context,
  Route<T> route,
) → Future<T?>

- context: BuildContext; কোন nearest Navigator ব্যবহার হবে তা নির্ধারণ করে।
- route: Route<T>; push করা route object।
- return: Future<T?>; pushed route pop হলে result দেয়।

NavigatorState.push<T extends Object?>(Route<T> route) → Future<T?>
- নির্দিষ্ট NavigatorState-এর stack-এ route push করে।

MaterialPageRoute<T>({
  RouteSettings? settings,
  required WidgetBuilder builder,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
  bool barrierDismissible = false,
})
- builder: destination page তৈরি করে।
- settings: route metadata।
- maintainState: inactive route state ধরে রাখে।
- fullscreenDialog: fullscreen-dialog style route configure করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.pop<T>(context, [result]): current route pop করে।
- Navigator.of(context): nearest NavigatorState দেয়।
- NavigatorState.push<T>(route): instance-level push।
- Route<T>: route base class।
- MaterialPageRoute<T>: Material page transition route।
- RouteSettings: route name ও arguments।
- Future<T?>: asynchronous route result।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- Details page থেকে bool, int বা custom model result ফেরত পাঠান।
- pushNamed-এর সঙ্গে push-এর পার্থক্য পরীক্ষা করুন।
- pushReplacement দিয়ে current route replace করুন।
- route cancel/pop হলে null result handle করুন।
- Root ও nested Navigator-এ কোন context ব্যবহার হচ্ছে তা পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Navigator
- NavigatorState
- Route<T>
- MaterialPageRoute<T>
- RouteSettings
- BuildContext
- Future<T?>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Details route-এ একটি form খুলুন।
2. Submit করলে form value pop result হিসেবে ফেরত দিন।
3. Home page-এ Future result await করে দেখান।
4. Null result এবং successful result আলাদাভাবে handle করুন।
================================================================================
*/
