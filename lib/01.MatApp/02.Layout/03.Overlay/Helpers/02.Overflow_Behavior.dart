import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const StackOverflowApp());
}

class StackOverflowApp extends StatelessWidget {
  const StackOverflowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Stack Overflow Practice')),
        body: const Center(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Container(width: 200, height: 150, color: Colors.blue),
              Positioned(
                top: -30,
                right: -30,
                child: Icon(Icons.star, size: 70, color: Colors.orange),
              ),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ Stack ➔ [Container, Positioned, Icon]

📌 Stack Overflow Behavior-এর মূল কাজ ও ভূমিকা:

1. Purpose:
   - Stack-এর boundary-এর বাইরে চলে যাওয়া children কীভাবে
     display হবে তা নিয়ন্ত্রণ করা।
   - অতিরিক্ত অংশ clip বা cut করা।
   - Stack-এর বাইরে child-এর অংশ দৃশ্যমান রাখা।

2. Parameter Mapping:
   - clipBehavior: Overflow অংশ কীভাবে handle হবে তা নির্ধারণ করে।
   - Type: Clip
   - Default: Clip.hardEdge

3. Key Features:
   - Hard Edge Clipping
   - Anti-Alias Clipping
   - Anti-Alias With Save Layer
   - No Clipping

4. Child Relationship:
   - Stack-এর children-এর overflow নিয়ন্ত্রণ করে।
   - Positioned child Stack-এর boundary-এর বাইরে যেতে পারে।
   - clipBehavior নির্ধারণ করে সেই overflow দৃশ্যমান হবে কি না।

5. Important Notes:
   - Clip.hardEdge: Boundary-এর বাইরের অংশ কেটে দেয়।
   - Clip.antiAlias: Smooth edge দিয়ে clipping করে।
   - Clip.antiAliasWithSaveLayer: offscreen save layer ব্যবহার করে;
     এতে rendering cost বাড়তে পারে, তাই প্রয়োজন ছাড়া ব্যবহার করবেন না.
   - Clip.none: Stack নিজে overflow clip করে না।
   - Clip.none Stack-এর নিজস্ব clipping বন্ধ করে; ancestor বা অন্য parent
     widget তবুও overflow clip করতে পারে।
   - Stack child-এর layout geometry Stack-এর bounds ছাড়ালে clip করে;
     shadow বা অন্য paint effect-এর সব overflow এটি clip করে না.

📌 Learning Objectives:
   - Stack overflow বুঝতে পারা।
   - Clip enum-এর values জানা।
   - বিভিন্ন clipping behavior পরীক্ষা করা।
   - Positioned child-এর overflow নিয়ন্ত্রণ করা।

================================================================================
🇧🇩 3. STACK – CLIPBEHAVIOR PROPERTY WITH DEFAULT VALUES
================================================================================

Stack(
  // 1. clipBehavior
  // Type: Clip
  // Default: Clip.hardEdge

  // Values:
  // Clip.none
  // Clip.hardEdge
  // Clip.antiAlias
  // Clip.antiAliasWithSaveLayer

  clipBehavior: Clip.hardEdge,

  children: [
    Container(
      width: 200,
      height: 150,
      color: Colors.blue,
    ),
    Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

================================================================================
🇧🇩 4. CLIP – ALL VALUES WITH EXAMPLES
================================================================================

📌 A. Clip.none

Stack(
  clipBehavior: Clip.none,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

📌 B. Clip.hardEdge

Stack(
  clipBehavior: Clip.hardEdge,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

📌 C. Clip.antiAlias

Stack(
  clipBehavior: Clip.antiAlias,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

📌 D. Clip.antiAliasWithSaveLayer

Stack(
  clipBehavior: Clip.antiAliasWithSaveLayer,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Positioned(
      top: -30,
      right: -30,
      child: Icon(Icons.star, size: 70),
    ),
  ],
);

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Overflow with Positioned

Stack(
  clipBehavior: Clip.none,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Positioned(
      bottom: -20,
      left: 20,
      child: CircleAvatar(
        backgroundColor: Colors.orange,
      ),
    ),
  ],
);

📌 B. Overflow with Transform.translate

Stack(
  clipBehavior: Clip.none,
  children: [
    Container(width: 200, height: 150, color: Colors.blue),
    Transform.translate(
      offset: Offset(30, -30),
      child: Icon(Icons.star, size: 50),
    ),
  ],
);

📌 C. Important Related Classes:
   - Stack
   - Clip
   - Positioned
   - Transform
   - ClipRect
   - ClipRRect
   - ClipPath

📌 D. Practice Tasks:
   1. Test all four Clip values.
   2. Move an Icon outside the Stack boundary.
   3. Use Clip.none to show overflow.
   4. Use Clip.hardEdge to hide overflow.
   5. Create a notification badge outside an Avatar.
   6. Compare Clip.hardEdge and Clip.antiAlias.

================================================================================
*/
