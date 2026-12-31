import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const NotchedShapePracticeApp());

class NotchedShapePracticeApp extends StatelessWidget {
  const NotchedShapePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('NotchedShape Practice')),
        body: const Center(
          child: Text('The BottomAppBar has a notch for the FAB.'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: const SizedBox(
            height: 56,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.home),
                Icon(Icons.search),
                SizedBox(width: 48),
                Icon(Icons.favorite),
                Icon(Icons.person),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Scaffold-এর floatingActionButton একটি FAB তৈরি করে।
2. FloatingActionButtonLocation.centerDocked FAB-কে BottomAppBar-এর মাঝখানে বসায়।
3. BottomAppBar.shape একটি NotchedShape গ্রহণ করে।
4. CircularNotchedRectangle FAB-এর চারপাশে circular notch তৈরি করে।
5. notchMargin FAB ও notch-এর মাঝে gap নির্ধারণ করে।
6. BottomAppBar-এর child Row navigation icons দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – NOTCHEDSHAPE
================================================================================

📌 NotchedShape কী?
   - একটি abstract class, যা host rectangle-এর outline-এ guest widget-এর জন্য notch তৈরি করে।
   - এটি ShapeBorder নয়; এটি একটি আলাদা shape-generation API।
   - BottomAppBar-এর মতো widget notch shape ব্যবহার করতে পারে।

📌 Host ও Guest:
   - host: যে বড় shape-এর মধ্যে notch তৈরি হবে; যেমন BottomAppBar।
   - guest: যে ছোট shape-এর জন্য notch তৈরি হবে; যেমন FloatingActionButton।
   - guest null হলে notch তৈরি করার মতো guest shape থাকে না।

📌 Common implementations:
   1. CircularNotchedRectangle
      - Circular guest-এর জন্য circular notch তৈরি করে।

   2. AutomaticNotchedShape
      - Host ShapeBorder ও guest ShapeBorder থেকে notch geometry তৈরি করে।

📌 শেখার লক্ষ্য:
   - NotchedShape ও ShapeBorder-এর পার্থক্য বোঝা।
   - host/guest geometry বোঝা।
   - BottomAppBar-এর সঙ্গে CircularNotchedRectangle ব্যবহার করা।
   - Custom NotchedShape তৈরি করার API বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – NOTCHEDSHAPE
================================================================================

📌 Abstract constructor:

const NotchedShape()

   - Abstract const constructor।
   - Subclass-কে const constructor support করতে সক্ষম করে।

📌 Abstract method:

Path getOuterPath(Rect host, Rect? guest)

1. host → Rect
   - Host shape-এর rectangular bounds।

2. guest → Rect?
   - Notch তৈরি করার guest bounds।
   - null হলে guest/notch অনুপস্থিত।

3. Return → Path
   - Host-এর outer outline এবং guest-এর notch-সহ Path।

================================================================================
🇧🇩 4.1 CIRCULARNOTCHEDRECTANGLE – RELATED IMPLEMENTATION
================================================================================

📌 Constructor:

const CircularNotchedRectangle({
  bool inverted = false,
})

1. inverted → bool
   - Default false।
   - false: host rectangle-এর top edge-এ notch তৈরি হয়।
   - true: host rectangle-এর bottom edge-এ notch তৈরি হয়।

📌 Method:
   - getOuterPath(Rect host, Rect? guest) → Path
   - Circular guest-এর জন্য host rectangle-এর notch path তৈরি করে।

================================================================================
🇧🇩 4.2 AUTOMATICNOTCHEDSHAPE – RELATED IMPLEMENTATION
================================================================================

📌 Constructor:

AutomaticNotchedShape(
  ShapeBorder host,
  [ShapeBorder? guest],
)

1. host → ShapeBorder
   - Required host outline।

2. guest → ShapeBorder?
   - Optional guest outline।

📌 Method:
   - getOuterPath(Rect hostRect, Rect? guestRect) → Path
   - Host ও guest shape-এর geometry ব্যবহার করে notch path তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BottomAppBar
   - shape property-তে NotchedShape ব্যবহার করে।

2. CircularNotchedRectangle
   - Circular FAB-এর জন্য notch তৈরি করে।

3. AutomaticNotchedShape
   - ShapeBorder-based host/guest notch তৈরি করে।

4. FloatingActionButton
   - BottomAppBar-এর notch-এ বসানো যায়।

5. FloatingActionButtonLocation
   - FAB-এর অবস্থান নির্ধারণ করে।

6. ShapeBorder
   - Host/guest-এর outline geometry describe করে; NotchedShape-এর সঙ্গে এক নয়।

7. Path
   - Notched outline-এর geometry ধারণ করে।

8. Rect
   - Host ও guest bounds describe করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circular notch

BottomAppBar(
  shape: const CircularNotchedRectangle(),
  child: const SizedBox(height: 56),
);

📌 B. Change notch margin

BottomAppBar(
  shape: const CircularNotchedRectangle(),
  notchMargin: 12,
  child: const SizedBox(height: 56),
);

📌 C. Inverted notch

const CircularNotchedRectangle(
  inverted: true,
);

📌 D. Automatic notch

AutomaticNotchedShape(
  const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  ),
  const CircleBorder(),
);

📌 E. Custom NotchedShape
   - NotchedShape subclass তৈরি করো।
   - getOuterPath(host, guest) implement করো।
   - Path দিয়ে host boundary এবং guest notch describe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- NotchedShape
- CircularNotchedRectangle
- AutomaticNotchedShape
- BottomAppBar
- FloatingActionButton
- FloatingActionButtonLocation
- ShapeBorder
- RoundedRectangleBorder
- CircleBorder
- Path
- Rect

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the FAB notch.
2. Change FloatingActionButtonLocation.
3. Change BottomAppBar.notchMargin.
4. Compare CircularNotchedRectangle with no notch.
5. Test CircularNotchedRectangle.inverted.
6. Create an AutomaticNotchedShape with RoundedRectangleBorder host and CircleBorder guest.
7. Read getOuterPath() parameters and return type.
8. Create a custom NotchedShape subclass.
9. Use a different guest shape.
10. Build a custom bottom navigation bar with a centered floating action button.

================================================================================
*/
