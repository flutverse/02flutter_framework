import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PaddingPracticeApp());

class PaddingPracticeApp extends StatelessWidget {
  const PaddingPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Padding Practice')),
        body: Center(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 12),
            child: const Text('Padding'),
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center Padding widget-টিকে available space-এর কেন্দ্রে রাখে।
4. Padding-এর padding property-তে EdgeInsetsDirectional.fromSTEB দেওয়া হয়েছে।
5. start ও end-এ 24 logical pixels এবং top ও bottom-এ 12 logical pixels space
   তৈরি হয়।
6. child হিসেবে Text দেওয়া হয়েছে; Padding child-কে ওই space-এর ভেতরে রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PADDING
================================================================================

📌 Padding-এর কাজ:
   - Padding একটি single-child layout widget।
   - Child-এর চারপাশে ভিতরের spacing তৈরি করে।
   - Parent-এর constraints অনুযায়ী padding যোগ করে child-এর জন্য অবশিষ্ট
     জায়গা নির্ধারণ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Padding একটি StatelessWidget।
   2. padding এবং child দুটিই required parameter।
   3. padding-এর type EdgeInsetsGeometry।
   4. EdgeInsets physical left/right side নির্ধারণ করে।
   5. EdgeInsetsDirectional direction-aware start/end side নির্ধারণ করে।
   6. Padding নিজে color বা decoration আঁকে না; background প্রয়োজন হলে
      Container বা DecoratedBox ব্যবহার করা যায়।

📌 Padding ও Margin:
   - Padding child-এর চারপাশে space তৈরি করে।
   - Margin হলো কোনো decorated box-এর বাইরের spacing; Flutter-এ Margin নামে
     আলাদা Widget নেই।
   - Container.margin ও Padding একই জিনিস নয়; তাদের layout position আলাদা।

📌 শেখার লক্ষ্য:
   - Padding widget ব্যবহার করা।
   - EdgeInsets ও EdgeInsetsDirectional-এর পার্থক্য বোঝা।
   - Nested Padding এবং parent constraints পর্যবেক্ষণ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PADDING
================================================================================

Padding({
  Key? key,
  required EdgeInsetsGeometry padding,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. padding
   - Type: EdgeInsetsGeometry
   - Required: Yes
   - Child-এর চারপাশে কতটুকু space থাকবে তা নির্ধারণ করে।

3. child
   - Type: Widget
   - Required: Yes
   - যে widget-কে padding-এর মধ্যে রাখা হবে।

================================================================================
🇧🇩 4.1 EDGEINSETS – RELEVANT CONSTRUCTORS
================================================================================

// Equal spacing
const EdgeInsets.all(16);

// Horizontal and vertical spacing
const EdgeInsets.symmetric(horizontal: 16, vertical: 8);

// Individual physical sides
const EdgeInsets.only(left: 12, top: 8, right: 12, bottom: 16);

// Four explicit physical sides
const EdgeInsets.fromLTRB(12, 8, 12, 16);

// Direction-aware spacing
const EdgeInsetsDirectional.only(start: 16, end: 8, top: 12);

// Direction-aware four sides
const EdgeInsetsDirectional.fromSTEB(16, 8, 12, 8);

// No spacing
EdgeInsets.zero;

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. EdgeInsets
   - Physical left, top, right এবং bottom spacing নির্ধারণ করে।

2. EdgeInsetsDirectional
   - TextDirection অনুযায়ী start এবং end spacing নির্ধারণ করে।

3. EdgeInsetsGeometry
   - Padding-এর padding property-এর base type।

4. Container
   - Padding, margin, decoration এবং sizing একসঙ্গে প্রয়োগ করতে পারে।

5. Align / Center
   - Child-এর অবস্থান নির্ধারণ করে; Padding-এর সঙ্গে ব্যবহার করা যায়।

6. SizedBox
   - নির্দিষ্ট width/height বা fixed gap তৈরি করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Equal padding

Padding(
  padding: const EdgeInsets.all(20),
  child: const Text('Equal padding'),
);

📌 B. Horizontal and vertical padding

Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 12,
  ),
  child: const Text('Symmetric padding'),
);

📌 C. Individual side padding

Padding(
  padding: const EdgeInsets.only(
    left: 20,
    top: 10,
    right: 30,
    bottom: 16,
  ),
  child: const Text('Only padding'),
);

📌 D. Direction-aware padding

Padding(
  padding: const EdgeInsetsDirectional.only(
    start: 20,
    end: 12,
  ),
  child: const Text('Directional padding'),
);

📌 E. Nested Padding

Padding(
  padding: const EdgeInsets.all(16),
  child: Padding(
    padding: const EdgeInsets.all(8),
    child: Container(
      color: Colors.teal.shade100,
      child: const Text('Nested padding'),
    ),
  ),
);

📌 F. Padding with background decoration

Container(
  color: Colors.teal.shade100,
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Padded content'),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Padding
- EdgeInsets
- EdgeInsetsDirectional
- EdgeInsetsGeometry
- Container
- Align
- Center
- SizedBox
- DecoratedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add equal padding around a Text widget.
2. Use EdgeInsets.symmetric() for horizontal and vertical spacing.
3. Use EdgeInsets.only() to set different values on each side.
4. Compare EdgeInsets with EdgeInsetsDirectional.
5. Create nested Padding widgets and observe the total spacing.
6. Add Padding inside a colored Container.
7. Compare Padding with Container.margin.
8. Test the layout in both left-to-right and right-to-left Directionality.

================================================================================
*/
