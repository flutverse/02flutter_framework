import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: const ContextMenuPage(),
    );
  }
}

class ContextMenuPage extends StatefulWidget {
  const ContextMenuPage({super.key});

  @override
  State<ContextMenuPage> createState() => _ContextMenuPageState();
}

class _ContextMenuPageState extends State<ContextMenuPage> {
  String message = 'Right-click or long-press the box.';

  Future<void> showContextMenu(BuildContext context, Offset position) async {
    final selectedValue = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        MediaQuery.sizeOf(context).width - position.dx,
        MediaQuery.sizeOf(context).height - position.dy,
      ),
      items: const [
        PopupMenuItem<String>(
          value: 'open',
          child: ListTile(
            leading: Icon(Icons.open_in_new),
            title: Text('Open'),
          ),
        ),
        PopupMenuItem<String>(
          value: 'rename',
          child: ListTile(leading: Icon(Icons.edit), title: Text('Rename')),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: ListTile(leading: Icon(Icons.delete), title: Text('Delete')),
        ),
      ],
    );

    if (!mounted || selectedValue == null) return;

    setState(() {
      switch (selectedValue) {
        case 'open':
          message = 'Open action selected.';
          break;
        case 'rename':
          message = 'Rename action selected.';
          break;
        case 'delete':
          message = 'Delete action selected.';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Context Menu - Right Click'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onSecondaryTapUp: (details) {
                showContextMenu(context, details.globalPosition);
              },
              onLongPressStart: (details) {
                showContextMenu(context, details.globalPosition);
              },
              child: Container(
                width: 240,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Right-click or Long-press here',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে:
- Desktop-এ Right-click করলে context menu দেখা যায়।
- Mobile-এ Long-press করলে context menu দেখা যায়।
- Open, Rename এবং Delete নির্বাচন করলে message পরিবর্তিত হয়।
- Menu নির্বাচন না করে বাইরে click করলে কোনো action সম্পন্ন হয় না।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. StatefulWidget

ContextMenuPage একটি StatefulWidget।

কারণ:
- Menu থেকে action নির্বাচন করলে message পরিবর্তন হয়।
- setState() দিয়ে UI update করা হয়।

2. showContextMenu()

এই method context menu প্রদর্শন করে।

Parameters:
- context: বর্তমান BuildContext।
- position: Menu প্রদর্শনের global screen position।

3. showMenu<String>()

showMenu<String>(
  context: context,
  position: ...,
  items: [...],
)

- showMenu() একটি Material popup menu প্রদর্শন করে।
- String দিয়ে menu selection-এর return type নির্ধারণ করা হয়েছে।
- Future<String?> return করে।
- User কোনো item নির্বাচন করলে তার value return হয়।
- Menu dismiss হলে null return হতে পারে।

4. RelativeRect.fromLTRB()

RelativeRect.fromLTRB(
  position.dx,
  position.dy,
  screenWidth - position.dx,
  screenHeight - position.dy,
)

- Menu-এর position নির্ধারণ করে।
- চারটি মান হলো left, top, right এবং bottom।
- Position screen-এর global coordinate থেকে নেওয়া হয়েছে।

5. PopupMenuItem

প্রতিটি menu item-এর জন্য:
- value: নির্বাচিত item শনাক্ত করে।
- child: Menu item-এর UI তৈরি করে।

6. GestureDetector

onSecondaryTapUp:
- সাধারণত mouse-এর right-click gesture শনাক্ত করে।

onLongPressStart:
- Long-press gesture শুরু হলে callback চালায়।
- Mobile-এ context menu খোলার জন্য ব্যবহার করা হয়েছে।

7. TapUpDetails / LongPressStartDetails

details.globalPosition:
- Screen-এর global coordinate প্রদান করে।
- Menu কোথায় প্রদর্শিত হবে তা নির্ধারণে ব্যবহৃত হয়।

8. mounted

if (!mounted || selectedValue == null) return;

- Widget এখনও tree-তে আছে কি না পরীক্ষা করে।
- Widget dispose হয়ে গেলে setState() চালানো থেকে বিরত রাখে।

================================================================================
03. LEARNING TOPIC – CONTEXT MENU RIGHT CLICK
================================================================================

Context Menu কী?

Context Menu হলো এমন একটি popup menu, যেখানে ব্যবহারকারীর বর্তমান
selection বা interaction অনুযায়ী বিভিন্ন action প্রদর্শিত হয়।

উদাহরণ:
- Open
- Rename
- Delete
- Copy
- Paste
- Share

Desktop Interaction:
- Mouse Right-click করে menu খোলা হয়।
- Menu সাধারণত pointer-এর অবস্থানের কাছে প্রদর্শিত হয়।

Mobile Interaction:
- Long-press করে context menu খোলা যায়।
- Touch interface-এ right-click থাকে না।

Context Menu-এর প্রধান তিনটি অংশ:

1. Gesture Detection:
   - ব্যবহারকারী কীভাবে menu খুলবে তা শনাক্ত করে।

2. Menu Presentation:
   - Menu কোথায় এবং কীভাবে প্রদর্শিত হবে তা নির্ধারণ করে।

3. Action Handling:
   - কোন menu item নির্বাচন করা হয়েছে তা অনুযায়ী কাজ করে।

Context Menu Flow:

User Gesture
     ↓
GestureDetector
     ↓
showContextMenu()
     ↓
showMenu()
     ↓
PopupMenuItem
     ↓
Selected Value
     ↓
Action Execution

গুরুত্বপূর্ণ:
- GestureDetector gesture শনাক্ত করে, নিজে context menu তৈরি করে না।
- showMenu() Material popup menu তৈরি করে।
- Context menu-এর action application-এর business logic অনুযায়ী বাস্তবায়ন করতে হয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. GestureDetector

Purpose:
  বিভিন্ন pointer gesture শনাক্ত করে।

প্রাসঙ্গিক Callbacks:
  - onSecondaryTap
  - onSecondaryTapDown
  - onSecondaryTapUp
  - onLongPress
  - onLongPressStart
  - onLongPressEnd
  - onTap
  - onDoubleTap

B. showMenu<T>()

Purpose:
  Material popup menu প্রদর্শন করে।

প্রধান Parameters:
  - context
  - position
  - items
  - initialValue
  - elevation
  - shape
  - color
  - constraints
  - clipBehavior
  - useRootNavigator
  - routeSettings
  - popUpAnimationStyle
  - semanticLabel

Return:
  Future<T?>

C. PopupMenuItem<T>

Purpose:
  Popup menu-এর একটি selectable item তৈরি করে।

প্রধান Properties:
  - value
  - child
  - enabled
  - height
  - padding
  - textStyle
  - mouseCursor

D. PopupMenuEntry<T>

Purpose:
  Popup menu-এর entry-এর base class।

Related Implementations:
  - PopupMenuItem
  - PopupMenuDivider
  - CheckedPopupMenuItem

E. RelativeRect

Purpose:
  একটি rectangle-এর চারপাশের relative distance প্রকাশ করে।

প্রধান Constructors:
  - RelativeRect.fromLTRB()
  - RelativeRect.fromSize()
  - RelativeRect.fromRect()

প্রধান Properties:
  - left
  - top
  - right
  - bottom

================================================================================
05. RELATED API REFERENCE
================================================================================

A. TapUpDetails

Purpose:
  Tap-up gesture-এর তথ্য প্রদান করে।

প্রধান Properties:
  - globalPosition
  - localPosition

B. LongPressStartDetails

Purpose:
  Long-press শুরু হওয়ার তথ্য প্রদান করে।

প্রধান Properties:
  - globalPosition
  - localPosition

C. Offset

Purpose:
  2D coordinate প্রকাশ করে।

প্রধান Properties:
  - dx
  - dy
  - distance
  - direction

D. PopupMenuButton<T>

Purpose:
  Button-এর মাধ্যমে popup menu প্রদর্শন করে।

প্রধান Properties:
  - itemBuilder
  - onSelected
  - onCanceled
  - initialValue
  - tooltip
  - icon
  - child

E. PopupMenuDivider

Purpose:
  Popup menu-এর item-গুলোর মধ্যে divider তৈরি করে।

F. ContextMenuController

Purpose:
  Flutter-এর context menu display এবং hide নিয়ন্ত্রণ করে।

প্রধান Methods:
  - show()
  - remove()

G. ContextMenuRegion

Purpose:
  Context menu প্রদর্শনের জন্য region তৈরি করে।

H. MediaQuery

Purpose:
  Screen size এবং অন্যান্য media information প্রদান করে।

প্রাসঙ্গিক API:
  - MediaQuery.sizeOf(context)

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Right-click Gesture

GestureDetector(
  onSecondaryTapUp: (details) {
    // Open context menu
  },
  child: ...
)

B. Long-press Gesture

GestureDetector(
  onLongPressStart: (details) {
    // Open context menu
  },
  child: ...
)

C. PopupMenuButton

PopupMenuButton<String>(
  onSelected: (value) {
    // Handle selected item
  },
  itemBuilder: (context) => [
    const PopupMenuItem(
      value: 'edit',
      child: Text('Edit'),
    ),
    const PopupMenuItem(
      value: 'delete',
      child: Text('Delete'),
    ),
  ],
)

D. PopupMenuDivider

PopupMenuItem<String>(
  value: 'open',
  child: Text('Open'),
),
const PopupMenuDivider(),
PopupMenuItem<String>(
  value: 'delete',
  child: Text('Delete'),
),

E. Menu Cancellation

showMenu() থেকে null পাওয়া গেলে বুঝতে হবে কোনো menu item নির্বাচন করা হয়নি।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. GestureDetector
2. showMenu()
3. PopupMenuButton
4. PopupMenuItem
5. PopupMenuEntry
6. PopupMenuDivider
7. CheckedPopupMenuItem
8. RelativeRect
9. Offset
10. TapUpDetails
11. LongPressStartDetails
12. ContextMenuController
13. ContextMenuRegion
14. MediaQuery
15. BuildContext

================================================================================
08. PRACTICE TASKS
================================================================================

1. Right-click করে Open action তৈরি করুন।
2. Long-press করে একই menu প্রদর্শন করুন।
3. Rename action-এর জন্য TextField ব্যবহার করুন।
4. Delete action-এর আগে confirmation dialog দেখান।
5. Menu-তে Copy এবং Paste option যুক্ত করুন।
6. PopupMenuDivider দিয়ে menu group তৈরি করুন।
7. PopupMenuButton দিয়ে আলাদা context menu তৈরি করুন।
8. Mouse pointer-এর অবস্থান অনুযায়ী menu প্রদর্শন করুন।
9. Mobile ও Desktop interaction তুলনা করুন।
10. একটি file manager-এর মতো context menu তৈরি করুন।

================================================================================
*/
