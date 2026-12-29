import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const StackAlignApp());
}

class StackAlignApp extends StatelessWidget {
  const StackAlignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Alignment Practice')),
        body: const Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(width: 250, height: 200, color: Colors.blue),
              Icon(Icons.star, color: Colors.yellow, size: 50),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ Stack ➔ [Container, Icon]

📌 Stack Alignment-এর মূল কাজ ও ভূমিকা:

1. Purpose:
   - Stack-এর children-কে নির্দিষ্ট স্থানে সাজানো।
   - Non-positioned children-এর alignment নিয়ন্ত্রণ করা।
   - Horizontal এবং Vertical positioning নির্ধারণ করা।

2. Parameter Mapping:
   - alignment: Stack-এর non-positioned children-এর অবস্থান নির্ধারণ করে।
   - AlignmentGeometry: Alignment-এর মূল data type।
   - Alignment: x এবং y coordinate ব্যবহার করে অবস্থান নির্ধারণ করে।
   - AlignmentDirectional: TextDirection অনুযায়ী অবস্থান নির্ধারণ করে।

3. Key Features:
   - Top Alignment
   - Center Alignment
   - Bottom Alignment
   - Left and Right Alignment
   - Custom Alignment
   - Directional Alignment

4. Child Relationship:
   - Stack-এর children List<Widget> হিসেবে থাকে।
   - alignment শুধু non-positioned children-এর অবস্থান নির্ধারণ করে।
   - Positioned children নিজস্ব top, right, bottom, left, width ও height
     constraints অনুসরণ করে।

5. Important Notes:
   - Default alignment: AlignmentDirectional.topStart
   - Alignment.center = মাঝখানে।
   - Alignment.topLeft = উপরের বাম পাশে।
   - Alignment.bottomRight = নিচের ডান পাশে।
   - Alignment(0, 0) = Center।
   - Alignment(-1, -1) = Top Left।
   - Alignment(1, 1) = Bottom Right।
   - Alignment coordinates may be outside -1.0 to 1.0; these can place
     children beyond the Stack's corresponding edge.
   - AlignmentDirectional uses Stack.textDirection when provided,
     otherwise it uses the ambient Directionality.

📌 Learning Objectives:
   - Stack alignment বুঝতে পারা।
   - Alignment-এর বিভিন্ন values ব্যবহার করা।
   - Custom Alignment coordinate বুঝতে পারা।
   - Positioned এবং non-positioned children-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 3. STACK ALIGNMENT – ALL VALUES
================================================================================

Stack(
  // 1. alignment
  // Type: AlignmentGeometry
  // Default: AlignmentDirectional.topStart

  // Values:
  // Alignment.topLeft
  // Alignment.topCenter
  // Alignment.topRight
  // Alignment.centerLeft
  // Alignment.center
  // Alignment.centerRight
  // Alignment.bottomLeft
  // Alignment.bottomCenter
  // Alignment.bottomRight

  alignment: Alignment.center,

  children: [
    Container(
      width: 250,
      height: 200,
      color: Colors.blue,
    ),
    Icon(Icons.star),
  ],
);

================================================================================
🇧🇩 4. ALIGNMENT – CUSTOM COORDINATES
================================================================================

Alignment(
  x,
  y,
)

// x-axis: -1.0 = left edge, 0.0 = center, 1.0 = right edge
// y-axis: -1.0 = top edge, 0.0 = center, 1.0 = bottom edge
// Any double is allowed. Values outside -1.0 to 1.0 can place
// the child beyond the corresponding edge.

Stack(
  alignment: Alignment(0.5, -0.5),
  children: [
    Container(
      width: 250,
      height: 200,
      color: Colors.blue,
    ),
    Icon(Icons.star),
  ],
);

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Top Left Alignment

Stack(
  alignment: Alignment.topLeft,
  children: [
    Container(width: 250, height: 200, color: Colors.blue),
    Icon(Icons.star),
  ],
);

📌 B. Center Alignment

Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 250, height: 200, color: Colors.blue),
    Icon(Icons.star),
  ],
);

📌 C. Bottom Right Alignment

Stack(
  alignment: Alignment.bottomRight,
  children: [
    Container(width: 250, height: 200, color: Colors.blue),
    Icon(Icons.star),
  ],
);

📌 D. Directional Alignment

Stack(
  alignment: AlignmentDirectional.topStart,
  children: [
    Container(width: 250, height: 200, color: Colors.blue),
    Icon(Icons.star),
  ],
);

📌 E. Custom Alignment

Stack(
  alignment: Alignment(0.5, -0.5),
  children: [
    Container(width: 250, height: 200, color: Colors.blue),
    Icon(Icons.star),
  ],
);

📌 F. Important Related Classes:
   - Stack
   - Alignment
   - AlignmentGeometry
   - AlignmentDirectional
   - Positioned
   - FractionalOffset

📌 G. Practice Tasks:
   1. Apply all nine standard Alignment values.
   2. Position an Icon at the top right.
   3. Position a Text widget at the bottom center.
   4. Experiment with custom x and y coordinates.
   5. Compare Alignment and AlignmentDirectional.
   6. Compare Positioned and Stack alignment.

================================================================================
*/
