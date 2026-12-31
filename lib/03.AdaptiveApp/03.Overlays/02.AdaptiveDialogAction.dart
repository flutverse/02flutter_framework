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
        appBar: AppBar(title: const Text('Adaptive Dialog Actions')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              showAdaptiveDialog<String>(
                context: context,
                builder: (context) {
                  return AlertDialog.adaptive(
                    title: const Text('Continue?'),
                    content: const Text('Choose your next action.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop('Later');
                        },
                        child: const Text('Later'),
                      ),
                      FilledButton(
                        onPressed: () {
                          Navigator.of(context).pop('Continue');
                        },
                        child: const Text('Continue'),
                      ),
                    ],
                  );
                },
              ).then((result) {
                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Selected: $result')));
                }
              });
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

এই উদাহরণে AlertDialog.adaptive-এর actions property ব্যবহার করে
দুটি action button দেখানো হয়েছে।

মূল বিষয়:
- actions হলো Widget-এর একটি List।
- TextButton এবং FilledButton dialog action হিসেবে ব্যবহার করা হয়েছে।
- Navigator.pop() dialog বন্ধ করে এবং result পাঠায়।
- showAdaptiveDialog dialog প্রদর্শন করে।
- Dialog result গ্রহণ করে SnackBar দেখানো হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. Import

import 'package:material_ui/material_ui.dart';

Material এবং adaptive dialog সম্পর্কিত API ব্যবহারের জন্য।

2. main()

void main() {
  runApp(const MyApp());
}

Application-এর entry point।

3. MaterialApp

Application-এর Material environment তৈরি করে।

4. ElevatedButton

Dialog খোলার জন্য একটি button।

5. showAdaptiveDialog<String>()

showAdaptiveDialog<String>(
  context: context,
  builder: (context) {
    return AlertDialog.adaptive(...);
  },
);

এটি একটি adaptive dialog route প্রদর্শন করে।

Generic type String নির্ধারণ করেছে যে dialog থেকে String result
পাঠানো যেতে পারে।

6. AlertDialog.adaptive

Dialog-এর title, content এবং actions নির্ধারণ করে।

7. actions

actions: [
  TextButton(...),
  FilledButton(...),
]

Dialog-এর action buttons-এর তালিকা।

8. TextButton

onPressed callback-এর মাধ্যমে Later নির্বাচন করলে:

Navigator.of(context).pop('Later');

Dialog বন্ধ হয় এবং 'Later' result পাঠায়।

9. FilledButton

Continue নির্বাচন করলে:

Navigator.of(context).pop('Continue');

Dialog বন্ধ হয় এবং 'Continue' result পাঠায়।

10. then()

showAdaptiveDialog একটি Future<String?> return করে।

Dialog বন্ধ হওয়ার পর result গ্রহণ করা হয়।

11. context.mounted

Context এখনো widget tree-তে mounted আছে কি না যাচাই করে।

12. ScaffoldMessenger

Dialog থেকে পাওয়া result SnackBar-এর মাধ্যমে দেখায়।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

📌 Adaptive Dialog Actions কী?

Flutter-এ AdaptiveDialogAction নামে কোনো standard Widget বা
constructor নেই।

Adaptive dialog-এর action বলতে dialog-এর actions property-তে
প্রদান করা button বা অন্য Widget-গুলোকে বোঝায়।

উদাহরণ:

AlertDialog.adaptive(
  actions: [
    TextButton(
      onPressed: () {},
      child: const Text('Cancel'),
    ),
    FilledButton(
      onPressed: () {},
      child: const Text('Confirm'),
    ),
  ],
)

📌 Actions Property

actions:
  Type: List<Widget>

Dialog-এর action area-তে এক বা একাধিক Widget প্রদান করে।

সাধারণত ব্যবহার হয়:
- Confirm
- Cancel
- Delete
- Save
- Continue
- Close

📌 TextButton

TextButton হলো low-emphasis Material button।

সাধারণত:
- Cancel
- Later
- Skip
- Close

এর মতো action-এ ব্যবহার করা হয়।

📌 FilledButton

FilledButton হলো filled background-সহ prominent Material button।

সাধারণত:
- Confirm
- Submit
- Continue
- Save

এর মতো গুরুত্বপূর্ণ action-এ ব্যবহার করা হয়।

📌 CupertinoDialogAction

CupertinoDialogAction হলো iOS-style dialog-এর action button।

এটি CupertinoAlertDialog-এর actions list-এ ব্যবহৃত হয়।

এটি AlertDialog.adaptive-এর actions list-এর জন্য আলাদা
automatic adaptive replacement নয়।

📌 Adaptive Dialog বনাম Adaptive Action

AlertDialog.adaptive:
- Dialog presentation তৈরি করে।
- Platform অনুযায়ী dialog appearance পরিবর্তন করতে পারে।

actions:
- Dialog-এর action Widget-গুলোর তালিকা।
- নিজে কোনো Widget বা class নয়।

TextButton / FilledButton:
- Material button Widget।

CupertinoDialogAction:
- Cupertino dialog-এর action Widget।

📌 Dialog Result

Navigator.pop(result) ব্যবহার করে dialog থেকে result পাঠানো যায়।

উদাহরণ:

Navigator.of(context).pop(true);

Navigator.of(context).pop('Confirmed');

Navigator.of(context).pop();

Result-এর type dialog-এর generic type অনুযায়ী নির্ধারিত হয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. AlertDialog.adaptive

উদ্দেশ্য:
Platform-adaptive alert dialog তৈরি করা।

গুরুত্বপূর্ণ parameters:

- title: Widget?
- content: Widget?
- actions: List<Widget>
- icon: Widget?
- titlePadding: EdgeInsetsGeometry?
- contentPadding: EdgeInsetsGeometry?
- actionsPadding: EdgeInsetsGeometry?
- actionsAlignment: MainAxisAlignment?
- actionsOverflowAlignment: OverflowBarAlignment?
- actionsOverflowDirection: VerticalDirection?
- actionsOverflowButtonSpacing: double?
- buttonPadding: EdgeInsetsGeometry?
- backgroundColor: Color?
- elevation: double?
- insetPadding: EdgeInsets?
- shape: ShapeBorder?
- scrollable: bool

B. TextButton

উদ্দেশ্য:
Low-emphasis Material action button তৈরি করা।

গুরুত্বপূর্ণ parameters:

- onPressed: VoidCallback?
- onLongPress: VoidCallback?
- onHover: ValueChanged<bool>?
- onFocusChange: ValueChanged<bool>?
- style: ButtonStyle?
- focusNode: FocusNode?
- autofocus: bool?
- clipBehavior: Clip
- statesController: WidgetStatesController?
- child: Widget?

C. FilledButton

উদ্দেশ্য:
Prominent filled Material action button তৈরি করা।

গুরুত্বপূর্ণ parameters:

- onPressed: VoidCallback?
- onLongPress: VoidCallback?
- onHover: ValueChanged<bool>?
- onFocusChange: ValueChanged<bool>?
- style: ButtonStyle?
- focusNode: FocusNode?
- autofocus: bool?
- clipBehavior: Clip
- statesController: WidgetStatesController?
- child: Widget?

D. Navigator.pop<T>

উদ্দেশ্য:
বর্তমান route বন্ধ করে আগের route-এ ফিরে যাওয়া।

গুরুত্বপূর্ণ parameter:

- result: T?

উদাহরণ:

Navigator.of(context).pop('Success');

================================================================================
05. RELATED API REFERENCE
================================================================================

A. CupertinoDialogAction

উদ্দেশ্য:
Cupertino-style dialog action button তৈরি করা।

গুরুত্বপূর্ণ parameters:

- onPressed: VoidCallback
- isDefaultAction: bool
- isDestructiveAction: bool
- textStyle: TextStyle?
- child: Widget?
- textScaleFactor: double? (deprecated API হলে ব্যবহার এড়িয়ে চলুন)

B. CupertinoAlertDialog

উদ্দেশ্য:
iOS-style alert dialog তৈরি করা।

গুরুত্বপূর্ণ properties:

- title
- content
- actions
- scrollController
- actionScrollController
- insetAnimationDuration
- insetAnimationCurve

C. showAdaptiveDialog<T>

উদ্দেশ্য:
Platform-adaptive dialog route প্রদর্শন করা।

গুরুত্বপূর্ণ parameters:

- context
- builder
- barrierDismissible
- barrierColor
- useRootNavigator
- routeSettings
- anchorPoint
- traversalEdgeBehavior
- requestFocus
- animationStyle

Return:
Future<T?>

D. Navigator

গুরুত্বপূর্ণ methods:

- Navigator.of(context)
- Navigator.of(context).pop()
- Navigator.of(context).canPop()
- Navigator.of(context).maybePop()

E. ScaffoldMessenger

গুরুত্বপূর্ণ methods:

- ScaffoldMessenger.of(context)
- showSnackBar()
- hideCurrentSnackBar()
- clearSnackBars()

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Multiple Actions

AlertDialog.adaptive(
  title: const Text('Choose Action'),
  actions: [
    TextButton(
      onPressed: () {},
      child: const Text('Cancel'),
    ),
    TextButton(
      onPressed: () {},
      child: const Text('Skip'),
    ),
    FilledButton(
      onPressed: () {},
      child: const Text('Continue'),
    ),
  ],
)

একটি dialog-এ একাধিক action button ব্যবহার করা যায়।

📌 B. Destructive Action

Delete-এর মতো destructive action-এর ক্ষেত্রে
CupertinoDialogAction ব্যবহার করা যায়:

CupertinoDialogAction(
  isDestructiveAction: true,
  onPressed: () {},
  child: const Text('Delete'),
)

📌 C. Default Action

CupertinoDialogAction(
  isDefaultAction: true,
  onPressed: () {},
  child: const Text('Confirm'),
)

isDefaultAction action-টিকে Cupertino dialog-এ default action
হিসেবে চিহ্নিত করে।

📌 D. Disabled Action

TextButton(
  onPressed: null,
  child: const Text('Disabled'),
)

onPressed null হলে button disabled থাকে।

📌 E. Button Style

TextButton(
  style: TextButton.styleFrom(
    foregroundColor: Colors.teal,
  ),
  onPressed: () {},
  child: const Text('Cancel'),
)

📌 F. Dialog Result

Navigator.of(context).pop(true);

Dialog থেকে bool result পাঠানো যায়।

📌 G. Important Difference

- actions: Dialog-এর action Widget list।
- onPressed: Button press callback।
- Navigator.pop(): Dialog বন্ধ এবং result পাঠানো।
- CupertinoDialogAction: Cupertino action Widget।
- TextButton: Material text button।
- FilledButton: Material filled button।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. AlertDialog
   Material alert dialog।

2. AlertDialog.adaptive
   Platform-adaptive alert dialog।

3. CupertinoAlertDialog
   Cupertino alert dialog।

4. CupertinoDialogAction
   Cupertino dialog action button।

5. TextButton
   Material text button।

6. FilledButton
   Material filled button।

7. ElevatedButton
   Elevated Material button।

8. Navigator
   Route navigation পরিচালনা করে।

9. ScaffoldMessenger
   SnackBar এবং Material notification পরিচালনা করে।

10. showAdaptiveDialog
    Adaptive dialog route প্রদর্শন করে।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Dialog-এ তিনটি action button যোগ করুন।

2. TextButton দিয়ে Cancel action তৈরি করুন।

3. FilledButton দিয়ে Confirm action তৈরি করুন।

4. Navigator.pop(true) ব্যবহার করে bool result পাঠান।

5. Dialog result অনুযায়ী SnackBar দেখান।

6. একটি Delete confirmation dialog তৈরি করুন।

7. CupertinoDialogAction-এর isDestructiveAction পরীক্ষা করুন।

8. একটি disabled button তৈরি করুন।

9. TextButton.styleFrom() দিয়ে button style পরিবর্তন করুন।

10. showAdaptiveDialog এবং AlertDialog.adaptive একসঙ্গে
    ব্যবহার করে একটি সম্পূর্ণ confirmation flow তৈরি করুন।

================================================================================
*/
