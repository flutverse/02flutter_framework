import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData(colorSchemeSeed: Colors.teal), home: const ContextMenuExample());
  }
}

class ContextMenuExample extends StatelessWidget {
  const ContextMenuExample({super.key});

  void showMaterialContextMenu(
    BuildContext context,
    Offset globalPosition,
  ) async {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(globalPosition, globalPosition),
      Offset.zero & overlay.size,
    );

    final String? selectedAction = await showMenu<String>(
      context: context,
      position: position,
      items: const [
        PopupMenuItem<String>(
          value: 'copy',
          child: ListTile(leading: Icon(Icons.copy), title: Text('Copy')),
        ),
        PopupMenuItem<String>(
          value: 'share',
          child: ListTile(leading: Icon(Icons.share), title: Text('Share')),
        ),
      ],
    );

    if (selectedAction != null && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$selectedAction selected')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final TargetPlatform platform = Theme.of(context).platform;

    if (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS) {
      return Scaffold(
        appBar: AppBar(title: const Text('Cupertino Context Menu')),
        body: Center(
          child: CupertinoContextMenu(
            actions: [
              CupertinoContextMenuAction(
                trailingIcon: CupertinoIcons.doc_on_doc,
                child: const Text('Copy'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              CupertinoContextMenuAction(
                trailingIcon: CupertinoIcons.share,
                child: const Text('Share'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
            child: Container(
              width: 220,
              height: 120,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey5,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text('Touch and hold'),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Material Context Menu')),
      body: Center(
        child: Builder(
          builder: (context) {
            return GestureDetector(
              onLongPressStart: (details) {
                showMaterialContextMenu(context, details.globalPosition);
              },
              child: Container(
                width: 220,
                height: 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Text('Long-press for menu'),
              ),
            );
          },
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে platform অনুযায়ী দুটি Context Menu দেখানো হয়েছে।

Material platform:
  - GestureDetector
  - onLongPressStart
  - showMenu()
  - PopupMenuItem

Cupertino platform:
  - CupertinoContextMenu
  - CupertinoContextMenuAction

================================================================================
02. CODE BREAKDOWN
================================================================================

1. TargetPlatform

   Theme.of(context).platform ব্যবহার করে বর্তমান platform জানা যায়।

2. GestureDetector

   onLongPressStart callback ব্যবহার করে long-press interaction শনাক্ত করা হয়।

3. details.globalPosition

   ব্যবহারকারীর long-press করার global screen position পাওয়া যায়।

4. Overlay

   Popup menu প্রদর্শনের জন্য overlay-এর RenderBox পাওয়া হয়।

5. RelativeRect

   Global position-কে overlay-এর relative position হিসেবে প্রকাশ করে।

6. showMenu()

   নির্দিষ্ট position-এ Material popup menu প্রদর্শন করে।

7. PopupMenuItem

   Menu-এর প্রতিটি selectable item তৈরি করে।

8. CupertinoContextMenu

   iOS-style context menu প্রদর্শন করে।

9. CupertinoContextMenuAction

   Cupertino context menu-এর প্রতিটি action তৈরি করে।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

Context Menu কী?

Context Menu হলো এমন একটি menu, যা নির্দিষ্ট UI element-এর
উপর user interaction করলে সংশ্লিষ্ট action প্রদর্শন করে।

উদাহরণ:
  - Copy
  - Share
  - Delete
  - Edit
  - Select

প্রধান বৈশিষ্ট্য:

1. Context-sensitive actions
   নির্দিষ্ট content বা element-এর জন্য প্রয়োজনীয় action দেখায়।

2. User interaction
   Long press, right-click অথবা platform-specific gesture দিয়ে
   context menu খোলা যায়।

3. Platform behavior
   Material ও Cupertino platform-এ menu-এর visual behavior আলাদা।

4. Menu positioning
   Material popup menu নির্দিষ্ট screen position-এ দেখানো যায়।

5. Action handling
   Menu item নির্বাচন করলে সংশ্লিষ্ট callback চালানো যায়।

গুরুত্বপূর্ণ পার্থক্য:

- showMenu() একটি Material function।
- PopupMenuItem একটি Material widget।
- CupertinoContextMenu একটি Cupertino widget।
- CupertinoContextMenuAction একটি Cupertino widget।
- Flutter-এর built-in AdaptiveContextMenu নামে কোনো widget নেই।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. showMenu<T>()

Material popup menu প্রদর্শনের function।

গুরুত্বপূর্ণ parameters:

- context:
  Menu প্রদর্শনের BuildContext।

- position:
  Menu কোথায় প্রদর্শিত হবে তা নির্ধারণ করে।

- items:
  PopupMenuEntry<T> item-এর list।

- initialValue:
  শুরুতে নির্বাচিত value।

- elevation:
  Menu-এর shadow elevation।

- shadowColor:
  Menu shadow-এর color।

- surfaceTintColor:
  Menu surface tint।

- backgroundColor:
  Menu background color।

- constraints:
  Menu-এর size constraints।

- clipBehavior:
  Menu content clipping behavior।

- useRootNavigator:
  Root Navigator ব্যবহার করবে কি না।

- routeSettings:
  Popup route-এর settings।

- popUpAnimationStyle:
  Menu animation configuration।

- requestFocus:
  Menu প্রদর্শনের সময় focus request করবে কি না।

Return:
  Future<T?> 

B. PopupMenuItem<T>

Material popup menu-এর selectable item।

গুরুত্বপূর্ণ properties:

- value
- child
- enabled
- height
- padding
- textStyle
- labelTextStyle
- mouseCursor

C. PopupMenuEntry<T>

Popup menu-এর entry-এর base class।

Related widgets:

- PopupMenuItem
- PopupMenuDivider
- PopupMenuButton

D. CupertinoContextMenu

iOS-style context menu widget।

গুরুত্বপূর্ণ parameters:

- child:
  Context menu-এর মূল widget।

- actions:
  Menu action-এর list।

- previewBuilder:
  Preview widget তৈরি করার callback।

- enableHapticFeedback:
  Haptic feedback চালু করবে কি না।

E. CupertinoContextMenuAction

Cupertino context menu-এর action widget।

গুরুত্বপূর্ণ parameters:

- child
- onPressed
- isDefaultAction
- isDestructiveAction
- trailingIcon
- displayArrow

================================================================================
05. RELATED API REFERENCE
================================================================================

A. GestureDetector

Gesture শনাক্ত করার widget।

গুরুত্বপূর্ণ callbacks:

- onLongPress
- onLongPressStart
- onLongPressEnd
- onTap
- onDoubleTap
- onSecondaryTap

B. BuildContext

Widget tree-এর বর্তমান অবস্থান নির্দেশ করে।

C. RenderBox

Render object-এর size ও coordinate সম্পর্কিত তথ্য দেয়।

গুরুত্বপূর্ণ properties/methods:

- size
- localToGlobal()
- globalToLocal()

D. Offset

দুটি coordinate value প্রকাশ করে:

- dx
- dy

E. RelativeRect

চারপাশের edge থেকে relative position প্রকাশ করে।

F. Overlay

Popup ও floating UI প্রদর্শনের জন্য ব্যবহৃত হয়।

G. TargetPlatform

Flutter-এর platform enum।

গুরুত্বপূর্ণ values:

- android
- iOS
- linux
- macOS
- windows
- fuchsia

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. showMenu() বনাম PopupMenuButton

   showMenu():
   নিজে function call করে menu প্রদর্শন করতে হয়।

   PopupMenuButton:
   Menu button widget-এর মাধ্যমে popup menu প্রদর্শন করে।

2. Material বনাম Cupertino

   Material:
   showMenu(), PopupMenuItem।

   Cupertino:
   CupertinoContextMenu, CupertinoContextMenuAction।

3. Context Menu বনাম Dropdown Menu

   Context Menu:
   নির্দিষ্ট content-এর সঙ্গে সম্পর্কিত action দেখায়।

   Dropdown Menu:
   সাধারণত কোনো button বা control থেকে option দেখায়।

4. Desktop interaction

   Desktop application-এ right-click context menu তৈরি করতে
   onSecondaryTapDown ব্যবহার করা যায়।

5. Accessibility

   Context menu-এর action স্পষ্টভাবে নামকরণ করুন।
   প্রয়োজনীয় keyboard ও accessibility interaction বিবেচনা করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Material:
  - showMenu()
  - PopupMenuButton
  - PopupMenuItem
  - PopupMenuDivider
  - PopupMenuEntry

Cupertino:
  - CupertinoContextMenu
  - CupertinoContextMenuAction

Interaction:
  - GestureDetector
  - InkWell

Positioning:
  - BuildContext
  - RenderBox
  - Offset
  - RelativeRect
  - Overlay

Platform:
  - TargetPlatform
  - ThemeData
  - Theme.of()

================================================================================
08. PRACTICE TASKS
================================================================================

1. Long-press করলে Copy ও Share menu দেখান।

2. নতুন Delete action যোগ করুন।

3. Menu থেকে নির্বাচিত action SnackBar-এ দেখান।

4. CupertinoContextMenu-তে তিনটি action যোগ করুন।

5. Material context menu-এর backgroundColor পরিবর্তন করুন।

6. Desktop-এ right-click করলে context menu দেখান।

7. Context menu-এর position পরিবর্তন করে পরীক্ষা করুন।

8. Material ও Cupertino context menu-এর আচরণ তুলনা করুন।

================================================================================
*/
