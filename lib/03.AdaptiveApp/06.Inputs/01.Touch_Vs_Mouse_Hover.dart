import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: const TouchVsMouseHoverPage(),
    );
  }
}

class TouchVsMouseHoverPage extends StatefulWidget {
  const TouchVsMouseHoverPage({super.key});

  @override
  State<TouchVsMouseHoverPage> createState() => _TouchVsMouseHoverPageState();
}

class _TouchVsMouseHoverPageState extends State<TouchVsMouseHoverPage> {
  bool isHovered = false;
  bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Touch vs Mouse Hover'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            setState(() {
              isHovered = true;
            });
          },
          onExit: (_) {
            setState(() {
              isHovered = false;
            });
          },
          child: GestureDetector(
            onTap: () {
              setState(() {
                isTapped = !isTapped;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 240,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isTapped
                    ? Colors.teal.shade300
                    : isHovered
                    ? Colors.teal.shade200
                    : Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.touch_app, size: 40),
                  const SizedBox(height: 12),
                  Text(
                    isTapped ? 'Tapped!' : 'Tap or Hover',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isHovered
                        ? 'Mouse is hovering'
                        : 'Move mouse or touch here',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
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

এই উদাহরণে Touch এবং Mouse Hover interaction দেখানো হয়েছে।

Mouse:
- Card-এর উপর mouse রাখলে color পরিবর্তন হবে।
- Mouse সরিয়ে নিলে আগের color ফিরে আসবে।
- Pointer cursor click নির্দেশ করবে।

Touch / Click:
- Card-এ tap বা click করলে color পরিবর্তন হবে।
- আবার tap করলে আগের state-এ ফিরে আসবে।

ব্যবহৃত প্রধান Widget:
- StatefulWidget
- MouseRegion
- GestureDetector
- AnimatedContainer

================================================================================
02. CODE BREAKDOWN
================================================================================

1. StatefulWidget

   - Interaction-এর কারণে UI state পরিবর্তিত হয়।
   - তাই StatefulWidget ব্যবহার করা হয়েছে।

2. isHovered

   - Mouse pointer বর্তমানে Card-এর উপর আছে কি না সংরক্ষণ করে।

3. isTapped

   - Card tap করা হয়েছে কি না সংরক্ষণ করে।

4. MouseRegion

   - Mouse pointer-এর অবস্থান পর্যবেক্ষণ করে।
   - onEnter দিয়ে pointer প্রবেশ শনাক্ত করে।
   - onExit দিয়ে pointer বের হওয়া শনাক্ত করে।

5. SystemMouseCursors.click

   - Desktop-এ mouse pointer-এর appearance পরিবর্তন করে।
   - Click করা যায় এমন interaction নির্দেশ করে।

6. GestureDetector

   - Tap interaction শনাক্ত করে।
   - onTap callback চালায়।

7. setState()

   - State পরিবর্তনের পর UI rebuild করে।

8. AnimatedContainer

   - Color পরিবর্তনের সময় animation তৈরি করে।
   - duration দিয়ে animation-এর সময় নির্ধারণ করা হয়েছে।

9. BoxDecoration

   - Container-এর background color এবং border radius নির্ধারণ করে।

================================================================================
03. LEARNING TOPIC / TOUCH VS MOUSE HOVER
================================================================================

📌 Touch vs Mouse Hover কী?

এটি বিভিন্ন input device-এর interaction behavior বোঝার একটি
adaptive UI concept।

একই application ব্যবহার করা যায়:
- Touchscreen device
- Mouse
- Trackpad
- অন্যান্য pointer device

তবে সব input device একই ধরনের interaction প্রদান করে না।

📌 1. Touch Interaction

Touchscreen-এ ব্যবহারকারী আঙুল দিয়ে screen স্পর্শ করে।

সাধারণ interaction:
- Tap
- Double tap
- Long press
- Drag
- Swipe

Touch device-এ সাধারণত mouse hover-এর মতো স্থায়ী pointer
position থাকে না।

📌 2. Mouse Hover

Mouse pointer কোনো widget-এর উপর অবস্থান করলে hover ঘটে।

উদাহরণ:
- Button-এর color পরিবর্তন।
- Card highlight করা।
- Tooltip প্রদর্শন।
- Menu item highlight করা।

📌 3. MouseRegion

MouseRegion mouse pointer-এর interaction পর্যবেক্ষণ করে।

গুরুত্বপূর্ণ callbacks:

onEnter:
- Pointer region-এ প্রবেশ করলে চলে।

onExit:
- Pointer region থেকে বের হলে চলে।

onHover:
- Pointer region-এর মধ্যে চলাচল করলে চলে।

cursor:
- Mouse pointer-এর appearance নির্ধারণ করে।

📌 4. GestureDetector

GestureDetector বিভিন্ন gesture শনাক্ত করে।

উদাহরণ:
- onTap
- onDoubleTap
- onLongPress
- onPanUpdate
- onScaleUpdate

এটি touch এবং mouse click-এর মতো pointer-based gesture
interaction পরিচালনা করতে পারে।

📌 5. SystemMouseCursors

Mouse pointer-এর appearance নির্ধারণ করে।

উদাহরণ:
- SystemMouseCursors.basic
- SystemMouseCursors.click
- SystemMouseCursors.text
- SystemMouseCursors.wait
- SystemMouseCursors.grab
- SystemMouseCursors.forbidden

📌 6. Adaptive Interaction

একটি ভালো adaptive application:
- Touch ব্যবহারকারীর জন্য উপযুক্ত touch target রাখে।
- Mouse ব্যবহারকারীর জন্য hover feedback দেয়।
- Keyboard ব্যবহারকারীর জন্য keyboard interaction সমর্থন করে।
- শুধু hover-এর উপর গুরুত্বপূর্ণ functionality নির্ভরশীল রাখে না।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. MouseRegion

   Constructor:
   MouseRegion({
     Key? key,
     MouseCursor cursor = MouseCursor.defer,
     bool opaque = true,
     HitTestBehavior? hitTestBehavior,
     MouseEnterEventListener? onEnter,
     MouseExitEventListener? onExit,
     PointerHoverEventListener? onHover,
     PointerEnterEventListener? onPointerEnter,
     PointerExitEventListener? onPointerExit,
     Widget? child,
   })

   Important Properties:
   - cursor
   - opaque
   - hitTestBehavior
   - onEnter
   - onExit
   - onHover
   - child

2. GestureDetector

   Important Properties:
   - child
   - onTap
   - onTapDown
   - onTapUp
   - onTapCancel
   - onDoubleTap
   - onLongPress
   - onPanUpdate
   - onScaleUpdate
   - behavior

3. SystemMouseCursors

   Important Cursor Values:
   - basic
   - click
   - text
   - wait
   - progress
   - grab
   - grabbing
   - forbidden
   - resizeLeft
   - resizeRight
   - resizeUp
   - resizeDown

4. AnimatedContainer

   Important Properties:
   - duration
   - curve
   - width
   - height
   - padding
   - margin
   - decoration
   - alignment
   - child

5. StatefulWidget

   Important Methods:
   - createState()

6. State

   Important Members:
   - setState()
   - mounted
   - initState()
   - dispose()
   - build()

================================================================================
05. RELATED API REFERENCE
================================================================================

1. InkWell
   - Material Design-এর tap এবং hover feedback প্রদান করে।

2. InkResponse
   - Material interaction feedback তৈরি করে।

3. Listener
   - Low-level pointer events পর্যবেক্ষণ করে।

4. MouseCursor
   - Mouse cursor-এর base type।

5. SystemMouseCursors
   - Built-in mouse cursor collection।

6. PointerEvent
   - Pointer interaction-এর event information প্রদান করে।

7. PointerHoverEvent
   - Pointer hover event-এর তথ্য প্রকাশ করে।

8. Focus
   - Keyboard focus পরিচালনা করে।

9. FocusableActionDetector
   - Focus, keyboard shortcuts এবং hover-related interaction
     একসঙ্গে পরিচালনা করতে সাহায্য করে।

10. AnimatedContainer
    - Property পরিবর্তনের সময় implicit animation তৈরি করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Mouse Hover Practice

   - onEnter দিয়ে background color পরিবর্তন করুন।
   - onExit দিয়ে আগের color ফিরিয়ে আনুন।
   - onHover দিয়ে pointer position পর্যবেক্ষণ করুন।

B. Touch Practice

   - onTap দিয়ে counter তৈরি করুন।
   - onDoubleTap দিয়ে অন্য color দেখান।
   - onLongPress দিয়ে message প্রদর্শন করুন।

C. Mouse Cursor Practice

   - SystemMouseCursors.click ব্যবহার করুন।
   - SystemMouseCursors.text ব্যবহার করুন।
   - SystemMouseCursors.grab ব্যবহার করুন।

D. Animation Practice

   - AnimatedContainer-এর duration পরিবর্তন করুন।
   - Hover অবস্থায় width পরিবর্তন করুন।
   - Border radius পরিবর্তন করুন।

E. Adaptive UI Practice

   - Mobile-এ tap feedback দেখান।
   - Desktop-এ hover feedback দেখান।
   - Keyboard navigation-এর জন্য FocusableActionDetector ব্যবহার করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MouseRegion
- GestureDetector
- Listener
- PointerEvent
- PointerHoverEvent
- MouseCursor
- SystemMouseCursors
- StatefulWidget
- State
- AnimatedContainer
- InkWell
- InkResponse
- Focus
- FocusableActionDetector

================================================================================
08. PRACTICE TASKS
================================================================================

1. Touch এবং Mouse Hover-এর পার্থক্য ব্যাখ্যা করুন।
2. MouseRegion কীভাবে কাজ করে?
3. onEnter এবং onExit-এর পার্থক্য লিখুন।
4. onHover callback ব্যবহার করে pointer position দেখান।
5. GestureDetector দিয়ে tap counter তৈরি করুন।
6. SystemMouseCursors.click ব্যবহার করুন।
7. Hover করলে Card-এর size পরিবর্তন করুন।
8. AnimatedContainer দিয়ে smooth hover animation তৈরি করুন।
9. Touch এবং Desktop interaction একসঙ্গে পরীক্ষা করুন।
10. Hover ছাড়াও ব্যবহার করা যায় এমন একটি adaptive button তৈরি করুন।

================================================================================
*/
