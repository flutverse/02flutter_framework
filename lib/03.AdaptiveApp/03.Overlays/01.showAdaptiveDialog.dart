import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('showAdaptiveDialog')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              showAdaptiveDialog<void>(
                context: context,
                barrierDismissible: true,
                builder: (context) {
                  return AlertDialog.adaptive(
                    title: const Text('Adaptive Dialog'),
                    content: const Text(
                      'This dialog adapts its appearance '
                      'according to the current platform.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Close'),
                      ),
                    ],
                  );
                },
              );
            },
            child: const Text('Show Dialog'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই ফাইলের উপরের উদাহরণে showAdaptiveDialog ব্যবহার করে একটি
platform-adaptive modal dialog দেখানো হয়েছে।

মূল বিষয়:
- showAdaptiveDialog হলো একটি function।
- এটি dialog route তৈরি করে এবং প্রদর্শন করে।
- builder থেকে dialog-এর UI return করতে হয়।
- AlertDialog.adaptive dialog-এর platform-adaptive appearance প্রদান করে।
- Navigator.pop() dialog বন্ধ করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. Import

import 'package:material_ui/material_ui.dart';

Material এবং adaptive dialog API ব্যবহারের জন্য Material library import করা হয়েছে।

2. main()

void main() {
  runApp(const MyApp());
}

Flutter application-এর entry point।
runApp() MyApp widget-কে widget tree-এর root হিসেবে চালু করে।

3. MyApp

class MyApp extends StatelessWidget

এটি application-এর root widget।

4. MaterialApp

MaterialApp(
  home: Scaffold(...),
)

Application-এর Material structure তৈরি করে।

5. ElevatedButton

ElevatedButton(
  onPressed: () { ... },
  child: const Text('Show Dialog'),
)

Button চাপলে onPressed callback চালু হয়।

6. showAdaptiveDialog()

showAdaptiveDialog<void>(
  context: context,
  barrierDismissible: true,
  builder: (context) {
    return AlertDialog.adaptive(...);
  },
);

Dialog route তৈরি করে এবং screen-এর উপর modal dialog দেখায়।

7. context

context: context

যে BuildContext থেকে dialog route খোলা হবে তা নির্ধারণ করে।

8. barrierDismissible

barrierDismissible: true

Dialog-এর বাইরের modal barrier-এ tap করলে dialog বন্ধ হতে পারবে।

false হলে barrier-এ tap করে dialog বন্ধ করা যাবে না।

9. builder

builder: (context) {
  return AlertDialog.adaptive(...);
}

Dialog-এর UI তৈরি করে return করে।

10. AlertDialog.adaptive

AlertDialog.adaptive(
  title: ...,
  content: ...,
  actions: ...,
)

Platform অনুযায়ী adaptive dialog appearance তৈরি করে।

11. Navigator.pop()

Navigator.of(context).pop();

বর্তমান dialog route বন্ধ করে।

================================================================================
03. LEARNING TOPIC / FUNCTION FOCUSED EXPLANATION
================================================================================

📌 showAdaptiveDialog কী?

showAdaptiveDialog হলো Flutter-এর একটি Material library function।
এটি platform অনুযায়ী adaptive modal dialog প্রদর্শনের জন্য ব্যবহৃত হয়।

এটি নিজে Widget নয়।

📌 Dialog কী?

Dialog হলো screen-এর উপর প্রদর্শিত একটি ছোট modal interface।

সাধারণত ব্যবহার হয়:
- Confirmation
- Warning
- Information
- Error message
- User decision
- গুরুত্বপূর্ণ action অনুমোদন

📌 Adaptive Dialog কী?

Adaptive dialog platform অনুযায়ী presentation এবং behavior পরিবর্তন করতে পারে।

সাধারণভাবে:
- Android: Material-style dialog
- iOS: Cupertino-style dialog

তবে actual appearance Flutter-এর adaptive implementation এবং
প্রাসঙ্গিক theme configuration-এর উপর নির্ভর করে।

📌 showAdaptiveDialog বনাম AlertDialog.adaptive

showAdaptiveDialog:
- Function।
- Dialog route খুলে।
- Context এবং route configuration গ্রহণ করে।
- Builder থেকে dialog Widget তৈরি করে।

AlertDialog.adaptive:
- Widget constructor।
- Dialog-এর visual structure তৈরি করে।
- Title, content এবং actions গ্রহণ করে।

দুটিকে একসঙ্গে ব্যবহার করা যায়।

📌 Modal Barrier

Dialog প্রদর্শিত হলে সাধারণত dialog-এর পিছনে একটি modal barrier থাকে।

এর কাজ:
- Background content থেকে interaction আটকানো।
- Dialog-কে foreground-এ রাখা।
- Barrier tap করলে dialog বন্ধ করার সুযোগ দেওয়া।

📌 Dialog Dismissal

Dialog বন্ধ করার জন্য:

Navigator.of(context).pop();

Barrier tap-এর মাধ্যমে বন্ধ করার অনুমতি দিতে:

barrierDismissible: true

Dialog-এর ভিতরে action button ব্যবহার করেও বন্ধ করা যায়।

📌 Important Notes

1. showAdaptiveDialog নিজে dialog content তৈরি করে না।
2. builder অবশ্যই একটি Widget return করবে।
3. Dialog একটি route হিসেবে Navigator-এর মাধ্যমে প্রদর্শিত হয়।
4. Dialog-এর ভিতরের context এবং বাইরের context একই নাও হতে পারে।
5. Dialog বন্ধ করার সময় সঠিক Navigator ব্যবহার করা গুরুত্বপূর্ণ।

================================================================================
04. MAIN API REFERENCE
================================================================================

FUNCTION: showAdaptiveDialog<T>

উদ্দেশ্য:
Platform-adaptive modal dialog route প্রদর্শন করা।

গুরুত্বপূর্ণ parameters:

1. context
   Type: BuildContext
   Dialog route খোলার context।

2. builder
   Type: WidgetBuilder
   Dialog-এর Widget তৈরি করে।

3. barrierDismissible
   Type: bool
   Barrier tap করে dialog বন্ধ করা যাবে কি না।

4. barrierColor
   Type: Color?
   Dialog-এর পিছনের modal barrier-এর color।

5. useRootNavigator
   Type: bool
   Root Navigator ব্যবহার করা হবে কি না।

6. routeSettings
   Type: RouteSettings?
   Dialog route-এর settings।

7. anchorPoint
   Type: Offset?
   Display feature বা sub-screen অনুযায়ী dialog-এর অবস্থান নির্ধারণে সহায়তা করে।

8. traversalEdgeBehavior
   Type: TraversalEdgeBehavior?
   Keyboard focus traversal-এর edge behavior নির্ধারণ করে।

9. requestFocus
   Type: bool?
   Dialog route খোলার সময় focus request করা হবে কি না।

10. animationStyle
    Type: AnimationStyle?
    Dialog route-এর animation configuration।

Return type:
Future<T?>

Generic type:
Dialog থেকে Navigator.pop() দিয়ে যে result পাঠানো হতে পারে
তার type নির্ধারণ করে।

উদাহরণ:

showAdaptiveDialog<bool>(
  context: context,
  builder: (context) {
    return AlertDialog.adaptive(
      title: const Text('Confirm'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(true);
          },
          child: const Text('Yes'),
        ),
      ],
    );
  },
);

এখানে dialog থেকে bool? result পাওয়া যেতে পারে।

================================================================================
05. RELATED API REFERENCE
================================================================================

A. AlertDialog.adaptive

উদ্দেশ্য:
Platform-adaptive alert dialog Widget তৈরি করা।

গুরুত্বপূর্ণ properties:

- title: Dialog-এর heading।
- content: Dialog-এর মূল content।
- actions: Dialog-এর action widgets।
- icon: Dialog-এর উপরের icon।
- titlePadding: Title-এর padding।
- contentPadding: Content-এর padding।
- actionsPadding: Actions-এর padding।
- actionsAlignment: Actions-এর alignment।
- scrollable: Dialog content scrollable হবে কি না।
- backgroundColor: Dialog background color।
- elevation: Dialog elevation।
- insetPadding: Dialog-এর বাইরের spacing।

B. Navigator

উদ্দেশ্য:
Route navigation পরিচালনা করা।

গুরুত্বপূর্ণ method:

Navigator.of(context)
Navigator.of(context).pop()
Navigator.of(context).canPop()
Navigator.of(context).maybePop()

C. BuildContext

উদ্দেশ্য:
Widget tree-এর অবস্থান এবং সংশ্লিষ্ট inherited information access করা।

D. showDialog<T>

উদ্দেশ্য:
Material dialog route প্রদর্শন করা।

E. showCupertinoDialog<T>

উদ্দেশ্য:
Cupertino-style dialog route প্রদর্শন করা।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Dialog result গ্রহণ

showAdaptiveDialog<bool>(
  context: context,
  builder: (context) {
    return AlertDialog.adaptive(
      title: const Text('Confirm Action'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(true);
          },
          child: const Text('Confirm'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(false);
          },
          child: const Text('Cancel'),
        ),
      ],
    );
  },
);

এখানে pop(true) অথবা pop(false) দিয়ে dialog result পাঠানো যায়।

B. Dialog dismiss control

barrierDismissible: false

এটি ব্যবহার করলে বাইরের barrier tap করে dialog বন্ধ করা যাবে না।

C. showDialog বনাম showAdaptiveDialog

showDialog:
- সাধারণ Material dialog route প্রদর্শন করে।
- Material dialog presentation-এর জন্য ব্যবহৃত হয়।

showAdaptiveDialog:
- Platform-adaptive dialog route প্রদর্শন করে।
- Platform অনুযায়ী dialog route presentation নির্বাচন করে।

D. Dialog Widget comparison

- AlertDialog: Material alert dialog।
- AlertDialog.adaptive: Adaptive alert dialog।
- SimpleDialog: একাধিক option দেখানোর dialog।
- Dialog: Custom dialog তৈরি করার base widget।

E. Practical Use Cases

- Delete confirmation
- Logout confirmation
- Save confirmation
- Error information
- Important warning

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. BuildContext
   Widget tree-এর context প্রদান করে।

2. Navigator
   Route navigation পরিচালনা করে।

3. RouteSettings
   Route-এর metadata সংরক্ষণ করে।

4. AlertDialog
   Material alert dialog তৈরি করে।

5. SimpleDialog
   Option-based dialog তৈরি করে।

6. Dialog
   Custom dialog তৈরি করার জন্য ব্যবহৃত হয়।

7. TextButton
   Dialog-এর action button তৈরি করে।

8. CupertinoAlertDialog
   Cupertino-style alert dialog তৈরি করে।

9. showDialog
   Material dialog প্রদর্শন করে।

10. showCupertinoDialog
    Cupertino dialog প্রদর্শন করে।

================================================================================
08. PRACTICE TASKS
================================================================================

1. উপরের example রান করে dialog প্রদর্শন করুন।

2. Dialog title পরিবর্তন করুন।

3. Dialog content পরিবর্তন করুন।

4. barrierDismissible false করে পরীক্ষা করুন।

5. Dialog-এ দুটি action button যোগ করুন।

6. Navigator.pop(true) ব্যবহার করে dialog result পাঠান।

7. showDialog এবং showAdaptiveDialog-এর পার্থক্য পরীক্ষা করুন।

8. AlertDialog.adaptive-এর পরিবর্তে অন্য dialog Widget ব্যবহার করে দেখুন।

9. Dialog-এর backgroundColor এবং insetPadding পরিবর্তন করুন।

10. একটি delete confirmation dialog তৈরি করুন।

================================================================================
*/
