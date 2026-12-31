import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' show Matrix4;

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const Matrix4PracticeApp());

class Matrix4PracticeApp extends StatelessWidget {
  const Matrix4PracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final matrix = Matrix4.identity()
      ..rotateZ(0.2)
      ..scale(1.1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Matrix4 Practice')),
        body: Center(
          child: Transform(
            transform: matrix,
            alignment: Alignment.center,
            child: Container(
              width: 180,
              height: 100,
              color: Colors.deepPurple,
              alignment: Alignment.center,
              child: const Text(
                'Matrix4',
                style: TextStyle(color: Colors.white, fontSize: 20),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Matrix4 হলো vector_math package-এর 4×4 transformation matrix class।
2. Matrix4.identity() identity matrix তৈরি করে।
3. rotateZ(0.2) Z-axis বরাবর radians angle-এ rotation apply করে।
4. scale(1.1) X/Y/Z axes-এ uniform scale apply করে।
5. Transform.transform property Matrix4 গ্রহণ করে।
6. alignment: Alignment.center transformation pivot নির্ধারণ করে।
7. Matrix4 নিজে Widget নয়; Transform, Canvas ও rendering APIs-এ transformation data দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATRIX4
================================================================================

📌 Matrix4 কী?
   - 4×4 floating-point matrix।
   - 2D/3D translation, rotation, scaling, skew ও perspective transformation represent করে।
   - Flutter Transform widget-এর transform property-তে ব্যবহার হয়।
   - এটি Flutter widget class নয়; vector_math package-এর class।

📌 4×4 matrix:
   - মোট 16টি numeric entries।
   - Vector/point transformation এবং homogeneous coordinates support করে।
   - Storage column-major order-এ রাখা হয়।
   - Matrix composition order গুরুত্বপূর্ণ; order বদলালে output বদলায়।

📌 Common transformations:
   1. Translation: position shift।
   2. Rotation: axis অনুযায়ী rotate।
   3. Scale: size multiply।
   4. Skew: shape slant।
   5. Perspective: 3D depth projection।

📌 Important:
   - Matrix4.identity() no-op identity matrix।
   - Matrix4.zero() সব entry zero করে।
   - Matrix4.rotationZ(angle) Z-axis rotation matrix।
   - Transform widget paint transform apply করে; layout size বদলায় না।
   - Matrix multiplication/order অনুযায়ী transformations compose হয়।

📌 শেখার লক্ষ্য:
   - Matrix4 structure বোঝা।
   - Identity/translation/rotation/scale matrix তৈরি করা।
   - Matrix composition order বোঝা।
   - Transform widget-এর সঙ্গে Matrix4 ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MATRIX4
================================================================================

📌 Common constructors:

1. Matrix4.identity()
   - Identity matrix তৈরি করে।

2. Matrix4.zero()
   - Zero matrix তৈরি করে।

3. Matrix4.copy(Matrix4 other)
   - Existing matrix-এর copy তৈরি করে।

4. Matrix4.fromList(List<double> values)
   - 16 values থেকে matrix তৈরি করে।

5. Matrix4.translationValues(double x, double y, double z)
   - Translation matrix তৈরি করে।

6. Matrix4.diagonal3Values(double x, double y, double z)
   - X/Y/Z scale-এর diagonal matrix তৈরি করে।

7. Matrix4.rotationX(double radians)
   - X-axis rotation matrix।

8. Matrix4.rotationY(double radians)
   - Y-axis rotation matrix।

9. Matrix4.rotationZ(double radians)
   - Z-axis rotation matrix।

📌 Constructor values-এর order ও column-major storage documentation অনুযায়ী ব্যবহার করো।

================================================================================
🇧🇩 4.1 MATRIX4 – IMPORTANT PROPERTIES
================================================================================

1. storage → Float64List
   - 16 matrix values-এর underlying storage।

2. row0 → Vector4
   - Matrix-এর first row।

3. row1 → Vector4
   - Matrix-এর second row।

4. row2 → Vector4
   - Matrix-এর third row।

5. row3 → Vector4
   - Matrix-এর fourth row।

6. dimension → int
   - Matrix dimension; Matrix4-এর জন্য 4।

📌 entry(row, column) দিয়ে নির্দিষ্ট matrix element access করা যায়।

================================================================================
🇧🇩 4.2 MATRIX4 – COMMON TRANSFORMATION METHODS
================================================================================

1. setIdentity() → Matrix4
   - Current matrix identity matrix করে।

2. translate(double x, [double y = 0.0, double z = 0.0]) → Matrix4
   - Translation apply করে।

3. rotateX(double radians) → Matrix4
   - X-axis rotation apply করে।

4. rotateY(double radians) → Matrix4
   - Y-axis rotation apply করে।

5. rotateZ(double radians) → Matrix4
   - Z-axis rotation apply করে।

6. scale(double x, [double? y, double? z]) → Matrix4
   - Scale apply করে।

7. setEntry(int row, int column, double value) → void
   - নির্দিষ্ট matrix element set করে।

8. entry(int row, int column) → double
   - নির্দিষ্ট matrix element read করে।

9. transpose() → Matrix4
   - Matrix transpose করে।

10. invert() → double
    - Matrix inverse করে।
    - Return value determinant; singular matrix invert করা যায় না।

11. clone() → Matrix4
    - Matrix copy তৈরি করে।

12. transform3(Vector3 vector) → Vector3
    - Vector3 transform করে।

13. transform4(Vector4 vector) → Vector4
    - Vector4 transform করে।

================================================================================
🇧🇩 4.3 MATRIX4 – COMPOSITION AND ORDER
================================================================================

📌 A. Rotation then scale

final matrix = Matrix4.identity()
  ..rotateZ(0.3)
  ..scale(1.2);

📌 B. Translation and rotation

final matrix = Matrix4.identity()
  ..translate(30.0, 10.0)
  ..rotateZ(0.3);

📌 C. Order matters
   - translate তারপর rotate এবং rotate তারপর translate একই result নাও দিতে পারে।
   - Matrix operations current matrix-এর সঙ্গে compose হয়।
   - Widget alignment/origin pivot transform result-এ প্রভাব ফেলে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - Matrix4 paint transform হিসেবে গ্রহণ করে।

2. Vector3
   - 3D vector।

3. Vector4
   - 4D homogeneous vector।

4. Quaternion
   - 3D rotation representation।

5. Float64List
   - Matrix storage data type।

6. Offset
   - 2D position/vector।

7. AlignmentGeometry
   - Transform pivot alignment।

8. RotatedBox
   - Layout-time quarter-turn rotation।

9. Transform.rotate
   - Rotation matrix helper constructor।

10. Transform.scale
    - Scale matrix helper constructor।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Identity matrix

final matrix = Matrix4.identity();

📌 B. Translation matrix

final matrix = Matrix4.translationValues(40, 20, 0);

📌 C. Rotation matrix

final matrix = Matrix4.rotationZ(0.5);

📌 D. Scale matrix

final matrix = Matrix4.diagonal3Values(1.5, 1.5, 1);

📌 E. Perspective
   - setEntry(3, 2, value) দিয়ে perspective component experiment করো।
   - খুব বড় value দিলে output unstable হতে পারে।

📌 F. Matrix inverse
   - invert() call করার আগে determinant zero নয় নিশ্চিত করো।
   - Original matrix preserve করতে clone() ব্যবহার করো।

📌 G. Transform with matrix

Transform(
  transform: Matrix4.identity()..rotateZ(0.4),
  child: const FlutterLogo(size: 100),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Matrix4
- Vector3
- Vector4
- Quaternion
- Float64List
- Transform
- Transform.rotate
- Transform.scale
- Transform.translate
- Transform.flip
- AlignmentGeometry
- Offset
- RotatedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create an identity matrix.
2. Create translation, rotation and scale matrices.
3. Apply Matrix4 to Transform.transform.
4. Change rotation angle in radians.
5. Compare rotateZ then scale with scale then rotateZ.
6. Change Transform alignment.
7. Read and update a matrix entry.
8. Clone and invert a matrix.
9. Transform a Vector3 point.
10. Build a card with combined translation, rotation and scale.

================================================================================
*/
