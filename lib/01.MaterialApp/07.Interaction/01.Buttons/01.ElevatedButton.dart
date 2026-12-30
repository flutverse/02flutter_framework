// File: 01.ElevatedButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const ElevatedButtonPracticeApp());

class ElevatedButtonPracticeApp extends StatelessWidget {
  const ElevatedButtonPracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('ElevatedButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          child: const Text('Elevated'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ElevatedButton)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ElevatedButton ]

📌 ElevatedButton-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ব্যবহারকারী ইন্টারঅ্যাক্ট করার জন্য একটি বটন প্রদর্শন করা।
   - Material Design অনুযায়ী উন্নত স্টাইল করা বটন।
   - onPressed, onLongPress, এবং other gesture handler সমর্থন করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - onPressed: বটনে ক্লিক বা ট্যaps হলে invoke হয়।
   - onLongPress: লম্বা দমন করলে invoke হয়।
   - child: বটনে প্রদর্শিত কন্টেন্ট (সাধারণত Text)।
   - style: বটন-এর styling (color, shape, elevation)।
   - elevation: shadows depth।
   - minimumSize: বটন-এর সাইজ লিমিট।
   - padding: বটন-এর ইনterno spacings।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Material Design-styled button
   - Interactive pressed state
   - Customizable elevation and shadow
   - Configurable size and padding
   - Different shapes via style

4. Child Relationship:
   - ElevatedButton একটি SingleChildRenderObjectWidget।
   - এর child parameter Optional (Nullable)।
   - সাধারণত Text widget ধরে।

5. State Management:
   - ElevatedButton একটি StatefulWidget।
   - pressed state internally manage করে।
   - rebuild হলে state change capture করে।

6. গুরুত্বপূর্ণ বিষয়:
   - onPressed null হলে button disable হয়।
   - style ব্যবহার করে appearance customise করতে হয়।
   - material state property-aware design।

📌 শেখার লক্ষ্য (Learning Objectives):
   - ElevatedButton Constructor বুঝতে পারা।
   - style property ব্যবহার করে bton styling করা।
   - elevation এবং shadow নিয়ন্ত্রণ করা।
   - onPressed এবং onLongPress handler manage করা।
   - বাস্তব Application-এ ElevatedButton ব্যবহার করতে পারা।

================================================================================
🇧🇩 3. ELEVATEDBUTTON – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

ElevatedButton(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. onPressed
  // Type: VoidCallback?
  // Default: null
  // Required: Yes for enabled button
  // Values: Any VoidCallback function
  onPressed: null,

  // 3. onLongPress
  // Type: VoidCallback?
  // Default: null
  // Values: Any VoidCallback function
  onLongPress: null,

  // 4. onHover
  // Type: ValueChanged<bool>?
  // Default: null
  // Values: callback for hover state
  onHover: null,

  // 5. onFocusChanged
  // Type: ValueChanged<bool>?
  // Default: null
  // Values: callback for focus change
  onFocusChanged: null,

  // 6. child
  // Type: Widget?
  // Default: null
  child: null,

  // 7. style
  // Type: ButtonStyle?
  // Default: null
  // Values: ButtonStyle(...), ElevatedButton.styleFrom(...)
  style: null,

  // 8. tooltip
  // Type: String?
  // Default: null
  tooltip: null,

  // 9. focusNode
  // Type: FocusNode?
  // Default: null
  focusNode: null,

  // 10. autofocus
  // Type: bool
  // Default: false
  // Values: true, false
  autofocus: false,

  // 11. transitionDuration
  // Type: Duration
  // Default: kThemeChangeDuration (200ms)
  // Values: Duration(milliseconds: 200), Duration(milliseconds: 300)
  transitionDuration: kThemeChangeDuration,

  // 12. enableFeedback
  // Type: bool
  // Default: true
  // Values: true, false
  enableFeedback: true,

  // 13. clipBehavior
  // Type: Clip?
  // Default: Clip.antiAliasWithSaveLayer
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.antiAliasWithSaveLayer,
);
*/
/*
================================================================================
🇧🇩 4. BUTTONSTYLE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

ButtonStyle(
  // 1. textStyle
  // Type: TextStyle?
  // Default: null
  textStyle: null,

  // 2. backgroundColor
  // Type: Color?
  // Default: null
  backgroundColor: null,

  // 3. foregroundColor
  // Type: Color?
  // Default: null
  foregroundColor: null,

  // 4. overlayColor
  // Type: Color?
  // Default: null
  overlayColor: null,

  // 5. shadowColor
  // Type: Color?
  // Default: Color(0x802196F3)
  shadowColor: null,

  // 6. elevation
  // Type: double?
  // Default: 2.0
  elevation: 2.0,

  // 7. padding
  // Type: EdgeInsetsGeometry?
  // Default: null
  padding: null,

  // 8. minimumSize
  // Type: Size?
  // Default: null
  minimumSize: null,

  // 9. maximumSize
  // Type: Size?
  // Default: null
  maximumSize: null,

  // 10. side
  // Type: BorderSide?
  // Default: null
  side: null,

  // 11. shape
  // Type: ShapeBorder?
  // Default: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))
  shape: null,

  // 12. mouseCursor
  // Type: MouseCursor?
  // Default: SystemMouseCursors.click
  mouseCursor: SystemMouseCursors.click,

  // 13. visualDensity
  // Type: VisualDensity?
  // Default: VisualDensity.standard
  visualDensity: VisualDensity.standard,

  // 14. tapTargetSize
  // Type: MaterialTapTargetSize?
  // Default: MaterialTapTargetSize.padded
  // Values: MaterialTapTargetSize.padded, MaterialTapTargetSize.shrinkWrap
  tapTargetSize: MaterialTapTargetSize.padded,

  // 15. animationDuration
  // Type: Duration?
  // Default: kThemeChangeDuration
  animationDuration: kThemeChangeDuration,

  // 16. enableFeedback
  // Type: bool?
  // Default: true
  // Values: true, false
  enableFeedback: true,

  // 17. alignment
  // Type: AlignmentGeometry?
  // Default: Alignment.center
  alignment: Alignment.center,
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic ElevatedButton

ElevatedButton(
  onPressed: () {
    print('Button pressed');
  },
  child: const Text('Click Me'),
);

📌 B. ElevatedButton with Custom Style

ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    minimumSize: const Size(88, 36),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  ),
  onPressed: () {},
  child: const Text('Styled Button'),
);

📌 C. ElevatedButton with disabled state

ElevatedButton(
  onPressed: null,
  child: const Text('Disabled'),
);

📌 D. ElevatedButton with icon

ElevatedButton(
  onPressed: () {},
  child: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.send),
      SizedBox(width: 8),
      Text('Send'),
    ],
  ),
);

📌 E. ElevatedButton with tooltip

ElevatedButton(
  tooltip: 'Send email',
  onPressed: () {},
  child: const Text('Send'),
);

📌 F. ElevatedButton with focus

ElevatedButton(
  focusNode: FocusNode(),
  autofocus: true,
  onPressed: () {},
  child: const Text('Focus Me'),
);

📌 G. Important Related Widgets:
   - TextButton
   - OutlinedButton
   - TextButton.styleFrom
   - OutlinedButton.styleFrom
   - IconButton
   - FloatingActionButton

📌 H. Practice Tasks:
   1. Create an ElevatedButton with a blue background and white text.
   2. Customize the button shape with rounded corners.
   3. Add padding and minimumSize to an ElevatedButton.
   4. Create an ElevatedButton with an icon and text.
   5. Use tooltip on an ElevatedButton.
   6. Handle the disabled state of an ElevatedButton.
   7. Create an ElevatedButton with custom elevation and shadow.

================================================================================
*/
