import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
        appBar: AppBar(
          title: const Text('Adaptive Action Sheet & Bottom Sheet'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              final result = await showModalBottomSheet<String>(
                context: context,
                isScrollControlled: true,
                isDismissible: true,
                enableDrag: true,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) {
                  return SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            'Choose an Action',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.share),
                          title: const Text('Share'),
                          onTap: () {
                            Navigator.of(context).pop('Share');
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.edit),
                          title: const Text('Edit'),
                          onTap: () {
                            Navigator.of(context).pop('Edit');
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.delete, color: Colors.teal),
                          title: const Text('Delete'),
                          onTap: () {
                            Navigator.of(context).pop('Delete');
                          },
                        ),
                      ],
                    ),
                  );
                },
              );

              if (result != null && context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Selected: $result')));
              }
            },
            child: const Text('Open Bottom Sheet'),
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

এই উদাহরণে showModalBottomSheet ব্যবহার করে একটি Material Bottom Sheet
দেখানো হয়েছে।

এখানে:
- Share, Edit এবং Delete action রয়েছে।
- প্রতিটি action নির্বাচন করলে Bottom Sheet বন্ধ হয়।
- Navigator.pop() নির্বাচিত action-এর result পাঠায়।
- showModalBottomSheet Future-এর মাধ্যমে result গ্রহণ করে।
- SnackBar নির্বাচিত action দেখায়।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. Import

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Material এবং Cupertino UI API ব্যবহারের জন্য।

2. main()

Application-এর entry point।

3. MaterialApp

Material application environment তৈরি করে।

4. ElevatedButton

Bottom Sheet খোলার জন্য ব্যবহার করা হয়েছে।

5. showModalBottomSheet<String>()

showModalBottomSheet<String>(
  context: context,
  builder: (context) {
    return ...;
  },
);

Material modal bottom sheet প্রদর্শন করে।

Generic type String দ্বারা result-এর type নির্ধারণ করা হয়েছে।

6. isScrollControlled

isScrollControlled: true

Bottom Sheet-কে সাধারণ height limitation-এর বাইরে scroll-controlled
layout ব্যবহারের সুযোগ দেয়।

7. isDismissible

isDismissible: true

Barrier tap করে Bottom Sheet বন্ধ করা যাবে।

8. enableDrag

enableDrag: true

Drag gesture দিয়ে Bottom Sheet বন্ধ করার অনুমতি দেয়।

9. backgroundColor

Bottom Sheet-এর background color নির্ধারণ করে।

10. shape

RoundedRectangleBorder ব্যবহার করে উপরের দুই কোণ গোল করা হয়েছে।

11. builder

Bottom Sheet-এর UI তৈরি করে return করে।

12. SafeArea

System UI এবং device safe area বিবেচনা করে content প্রদর্শন করে।

13. Column

mainAxisSize: MainAxisSize.min

Content যতটুকু জায়গা প্রয়োজন ততটুকু height গ্রহণ করে।

14. ListTile

প্রতিটি action-এর icon, title এবং callback নির্ধারণ করে।

15. Navigator.pop()

Navigator.of(context).pop('Share');

Bottom Sheet বন্ধ করে result পাঠায়।

16. showModalBottomSheet result

final result = await showModalBottomSheet<String>(...);

Bottom Sheet বন্ধ হওয়ার পর নির্বাচিত result গ্রহণ করে।

17. context.mounted

Asynchronous operation-এর পর context ব্যবহার করার আগে
widget mounted আছে কি না যাচাই করে।

================================================================================
03. LEARNING TOPIC / FUNCTION FOCUSED EXPLANATION
================================================================================

📌 Bottom Sheet কী?

Bottom Sheet হলো screen-এর নিচের দিক থেকে প্রদর্শিত একটি UI surface।

সাধারণত ব্যবহার হয়:
- Action selection
- Share options
- Filter options
- Additional settings
- Form input
- Short menus

📌 Bottom Sheet-এর ধরন

1. Modal Bottom Sheet

showModalBottomSheet()

- Screen-এর উপর modal surface প্রদর্শন করে।
- সাধারণত background interaction সীমিত করে।
- Dismissible barrier থাকতে পারে।
- Route হিসেবে পরিচালিত হয়।

2. Persistent Bottom Sheet

ScaffoldState.showBottomSheet()

- Scaffold-এর সঙ্গে যুক্ত থাকে।
- Modal barrier তৈরি করে না।
- Background screen-এর সঙ্গে interaction করা যায়।

3. Cupertino Action Sheet

CupertinoActionSheet

- iOS-style action sheet তৈরি করে।
- সাধারণত Cupertino modal popup-এর মাধ্যমে প্রদর্শিত হয়।

📌 Material Bottom Sheet বনাম Cupertino Action Sheet

Material Bottom Sheet:
- showModalBottomSheet() ব্যবহার করে।
- Material design presentation।
- Custom layout এবং বিভিন্ন Widget ব্যবহার করা যায়।

Cupertino Action Sheet:
- CupertinoActionSheet ব্যবহার করে।
- iOS-style action presentation।
- Action এবং cancel button-এর জন্য নির্দিষ্ট structure রয়েছে।

গুরুত্বপূর্ণ:
showModalBottomSheet() নিজে Cupertino Action Sheet-এ
স্বয়ংক্রিয়ভাবে পরিবর্তিত হয় না।

📌 Action Sheet কী?

Action Sheet হলো এমন একটি interface যেখানে ব্যবহারকারী
একাধিক action থেকে একটি নির্বাচন করতে পারে।

যেমন:
- Share
- Edit
- Delete
- Copy
- Cancel

📌 Result Handling

Navigator.pop(context, result) ব্যবহার করে Bottom Sheet থেকে
result পাঠানো যায়।

উদাহরণ:

Navigator.of(context).pop('Share');

এখানে String result পাঠানো হয়েছে।

📌 Drag Behavior

enableDrag:
Bottom Sheet drag করে বন্ধ করার সুবিধা নিয়ন্ত্রণ করে।

showDragHandle:
Bottom Sheet-এর উপরে drag handle দেখায়।

isDismissible:
Modal barrier tap করে বন্ধ করার অনুমতি নিয়ন্ত্রণ করে।

================================================================================
04. MAIN API REFERENCE
================================================================================

FUNCTION: showModalBottomSheet<T>

উদ্দেশ্য:
Material modal bottom sheet প্রদর্শন করা।

গুরুত্বপূর্ণ parameters:

1. context
   Type: BuildContext
   Bottom Sheet খোলার context।

2. builder
   Type: WidgetBuilder
   Bottom Sheet-এর content তৈরি করে।

3. backgroundColor
   Type: Color?
   Background color নির্ধারণ করে।

4. elevation
   Type: double?
   Bottom Sheet-এর elevation নির্ধারণ করে।

5. shape
   Type: ShapeBorder?
   Bottom Sheet-এর shape নির্ধারণ করে।

6. clipBehavior
   Type: Clip?
   Content clipping behavior নির্ধারণ করে।

7. constraints
   Type: BoxConstraints?
   Bottom Sheet-এর layout constraints নির্ধারণ করে।

8. barrierColor
   Type: Color?
   Modal barrier-এর color নির্ধারণ করে।

9. isScrollControlled
   Type: bool
   Scroll-controlled height behavior সক্রিয় করে।

10. useRootNavigator
    Type: bool
    Root Navigator ব্যবহার করবে কি না।

11. isDismissible
    Type: bool
    Barrier tap করে বন্ধ করা যাবে কি না।

12. enableDrag
    Type: bool
    Drag gesture দিয়ে dismiss করা যাবে কি না।

13. showDragHandle
    Type: bool?
    Drag handle দেখাবে কি না।

14. useSafeArea
    Type: bool
    Top, left এবং right safe area ব্যবহার করবে কি না।

15. routeSettings
    Type: RouteSettings?
    Route-এর settings নির্ধারণ করে।

16. transitionAnimationController
    Type: AnimationController?
    Bottom Sheet transition animation controller।

17. anchorPoint
    Type: Offset?
    Display feature-এর ক্ষেত্রে popup position নির্ধারণে সহায়তা করে।

18. requestFocus
    Type: bool?
    Route খোলার সময় focus request করবে কি না।

Return:
Future<T?>

================================================================================
05. RELATED API REFERENCE
================================================================================

A. ScaffoldState.showBottomSheet()

উদ্দেশ্য:
Persistent bottom sheet প্রদর্শন করা।

গুরুত্বপূর্ণ parameters:

- builder
- backgroundColor
- elevation
- shape
- clipBehavior
- constraints
- enableDrag
- showDragHandle
- transitionAnimationController

Return:
PersistentBottomSheetController<T>

B. CupertinoActionSheet

উদ্দেশ্য:
Cupertino-style action sheet তৈরি করা।

গুরুত্বপূর্ণ parameters:

- title
- message
- actions
- cancelButton
- messageScrollController
- actionScrollController

C. showCupertinoModalPopup<T>

উদ্দেশ্য:
Cupertino-style modal popup প্রদর্শন করা।

গুরুত্বপূর্ণ parameters:

- context
- builder
- filter
- barrierColor
- barrierDismissible
- semanticsDismissible
- useRootNavigator
- routeSettings
- anchorPoint

Return:
Future<T?>

D. CupertinoActionSheetAction

উদ্দেশ্য:
Cupertino Action Sheet-এর action button তৈরি করা।

গুরুত্বপূর্ণ parameters:

- onPressed
- isDefaultAction
- isDestructiveAction
- child

E. PersistentBottomSheetController<T>

গুরুত্বপূর্ণ methods:

- close()
- setState()

F. Navigator

গুরুত্বপূর্ণ methods:

- Navigator.of(context)
- Navigator.of(context).pop()
- Navigator.of(context).canPop()
- Navigator.of(context).maybePop()

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Cupertino Action Sheet

showCupertinoModalPopup<void>(
  context: context,
  builder: (context) {
    return CupertinoActionSheet(
      title: const Text('Choose Action'),
      message: const Text('Select an option'),
      actions: [
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Share'),
        ),
        CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Delete'),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        isDefaultAction: true,
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: const Text('Cancel'),
      ),
    );
  },
);

📌 B. Persistent Bottom Sheet

Scaffold(
  body: Builder(
    builder: (context) {
      return Center(
        child: ElevatedButton(
          onPressed: () {
            Scaffold.of(context).showBottomSheet<void>(
              (context) {
                return const SizedBox(
                  height: 150,
                  child: Center(
                    child: Text('Persistent Bottom Sheet'),
                  ),
                );
              },
            );
          },
          child: const Text('Show Persistent Sheet'),
        ),
      );
    },
  ),
);

📌 C. Scroll-controlled Bottom Sheet

showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (context) {
    return SizedBox(
      height: 500,
      child: ListView(
        children: const [
          ListTile(title: Text('Item 1')),
          ListTile(title: Text('Item 2')),
          ListTile(title: Text('Item 3')),
        ],
      ),
    );
  },
);

📌 D. Bottom Sheet Result

Navigator.of(context).pop('Selected');

Future result-এর মাধ্যমে নির্বাচিত data গ্রহণ করা যায়।

📌 E. Important Differences

showModalBottomSheet:
Modal Bottom Sheet।

showBottomSheet:
Persistent Bottom Sheet।

CupertinoActionSheet:
Cupertino action sheet Widget।

showCupertinoModalPopup:
Cupertino modal popup route।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. BottomSheet
   Material bottom sheet Widget।

2. ModalBottomSheetRoute
   Modal bottom sheet route implementation।

3. PersistentBottomSheetController
   Persistent bottom sheet control করে।

4. Scaffold
   Material page structure প্রদান করে।

5. ScaffoldState
   Scaffold-এর state এবং bottom sheet operation পরিচালনা করে।

6. CupertinoActionSheet
   Cupertino action sheet Widget।

7. CupertinoActionSheetAction
   Cupertino action button।

8. CupertinoActionSheetAction
   Action sheet-এর individual action তৈরি করে।

9. SafeArea
   Safe area অনুযায়ী content position করে।

10. DraggableScrollableSheet
    Drag এবং scroll interaction-সহ resizable sheet তৈরি করে।

11. ListTile
    List-based action তৈরি করে।

12. Navigator
    Route navigation পরিচালনা করে।

================================================================================
08. PRACTICE TASKS
================================================================================

1. Bottom Sheet-এ Share, Edit এবং Delete action তৈরি করুন।

2. প্রতিটি action-এর জন্য আলাদা result পাঠান।

3. isDismissible false করে পরীক্ষা করুন।

4. enableDrag false করে পরীক্ষা করুন।

5. showDragHandle true ব্যবহার করুন।

6. isScrollControlled true এবং false তুলনা করুন।

7. একটি Persistent Bottom Sheet তৈরি করুন।

8. CupertinoActionSheet তৈরি করুন।

9. CupertinoActionSheet-এ Cancel button যোগ করুন।

10. Bottom Sheet result গ্রহণ করে SnackBar দেখান।

11. Bottom Sheet-এ একটি form তৈরি করুন।

12. একটি scrollable Bottom Sheet তৈরি করুন।

================================================================================
*/
