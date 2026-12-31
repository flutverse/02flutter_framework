import 'package:flutter/material.dart';

void main() => runApp(const Matrix4PracticeApp());

class Matrix4PracticeApp extends StatelessWidget {
  const Matrix4PracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Matrix4PracticePage(),
    );
  }
}

class Matrix4PracticePage extends StatefulWidget {
  const Matrix4PracticePage({super.key});

  @override
  State<Matrix4PracticePage> createState() => _Matrix4PracticePageState();
}

class _Matrix4PracticePageState extends State<Matrix4PracticePage> {
  double _angle = 0.25;

  @override
  Widget build(BuildContext context) {
    final Matrix4 transform = Matrix4.identity()
      ..translateByDouble(20.0, 10.0, 0.0, 1.0)
      ..rotateZ(_angle)
      ..scaleByDouble(1.1, 1.1, 1.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: const Text('Matrix4 Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform(
              transform: transform,
              alignment: Alignment.center,
              child: Container(
                width: 180,
                height: 100,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  'Matrix4',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 36),
            Text('Rotation: ${_angle.toStringAsFixed(2)} rad'),
            Slider(
              value: _angle,
              min: -1,
              max: 1,
              onChanged: (value) => setState(() => _angle = value),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Matrix4.identity() একটি 4×4 identity matrix তৈরি করে।
2. translate() matrix-এ translation যোগ করে।
3. rotateZ() Z-axis বরাবর rotation যোগ করে।
4. scale() X/Y/Z axis-এ scale apply করে।
5. Transform-এর transform parameter-এ Matrix4 দেওয়া হয়।
6. alignment: Alignment.center child-এর center-কে transform pivot হিসেবে ব্যবহার করে।
7. Slider rotation angle পরিবর্তন করে; setState() নতুন matrix rebuild করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATRIX4
================================================================================

📌 Matrix4 কী?
   - 4×4 transformation matrix class।
   - vector_math library-এর Matrix4 implementation।
   - Flutter Transform, vector transform ও graphics calculations-এ ব্যবহার হয়।

📌 4×4 matrix:
   - 16টি double value ধারণ করে।
   - Translation, rotation, scale, skew ও perspective transform represent করতে পারে।
   - Storage column-major order-এ থাকে।
   - Matrix multiplication-এর order result পরিবর্তন করে।

📌 Important operations:
   1. Identity: no transform।
   2. Translation: position shift।
   3. Rotation: axis অনুযায়ী rotate।
   4. Scale: size factor change।
   5. Skew: shape shear।
   6. Perspective: depth/perspective effect।
   7. Invert: inverse matrix।
   8. Transpose: row/column swap।

📌 Important:
   - Matrix4 নিজে Widget নয়।
   - Transform widget-এর transform property-তে ব্যবহার হয়।
   - Flutter UI-তে translation values সাধারণত logical pixel unit-এ কাজ করে।
   - Matrix operation chain-এর order carefully পরীক্ষা করো।

📌 শেখার লক্ষ্য:
   - Identity matrix তৈরি করা।
   - Translation/rotation/scale apply করা।
   - Matrix multiplication order বোঝা।
   - Transform widget-এ Matrix4 ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MATRIX4
================================================================================

📌 Common constructors:

1. Matrix4.identity()
   - Identity matrix তৈরি করে।

2. Matrix4.zero()
   - সব entry zero দিয়ে matrix তৈরি করে।

3. Matrix4.copy(Matrix4 other)
   - Existing matrix-এর copy তৈরি করে।

4. Matrix4.fromList(List<double> values)
   - 16টি value থেকে matrix তৈরি করে।

5. Matrix4.fromFloat64List(Float64List list)
   - Float64List থেকে matrix তৈরি করে।

6. Matrix4.translationValues(double x, double y, double z)
   - Translation matrix তৈরি করে।

7. Matrix4.diagonal3Values(double x, double y, double z)
   - Diagonal scale matrix তৈরি করে।

8. Matrix4.rotationX(double radians)
   - X-axis rotation matrix।

9. Matrix4.rotationY(double radians)
   - Y-axis rotation matrix।

10. Matrix4.rotationZ(double radians)
    - Z-axis rotation matrix।

📌 Matrix4 properties:

1. storage → Float64List
   - 16টি matrix value column-major order-এ রাখে।

2. translation → Vector3
   - Translation component।

3. right / up / forward → Vector3
   - Matrix basis vectors।

4. determinant → double
   - Matrix determinant।

5. isIdentity → bool
   - Identity matrix কি না।

6. isZero → bool
   - Zero matrix কি না।

================================================================================
🇧🇩 4.1 MATRIX4 – IMPORTANT MUTATION METHODS
================================================================================

1. setIdentity() → void
   - Current matrix identity করে।

2. setZero() → void
   - সব entry zero করে।

3. setFrom(Matrix4 other) → void
   - অন্য matrix-এর value copy করে।

4. setEntry(int row, int col, double value) → void
   - নির্দিষ্ট matrix entry set করে।

5. entry(int row, int col) → double
   - নির্দিষ্ট entry read করে।

6. translateByDouble(double tx, double ty, double tz, double tw) → void
   - Matrix-এ translation operation যোগ করে।

7. translate(dynamic x, [double y = 0.0, double z = 0.0]) → void (deprecated)
   - Vector3, Vector4 অথবা x/y/z value দিয়ে translate করে; নতুন code-এ translateByDouble বা
     typed vector methods ব্যবহার করো।

8. rotateX(double radians) → void
   - X-axis rotation যোগ করে।

9. rotateY(double radians) → void
   - Y-axis rotation যোগ করে।

10. rotateZ(double radians) → void
    - Z-axis rotation যোগ করে।

11. scaleByDouble(double sx, double sy, double sz, double sw) → void
    - প্রতিটি axis/homogeneous component অনুযায়ী scale operation যোগ করে।

12. scale(dynamic x, [double? y, double? z]) → void (deprecated)
    - Vector3, Vector4 অথবা x/y/z value দিয়ে scale করে; নতুন code-এ typed scale methods ব্যবহার করো।

13. multiply(Matrix4 arg) → void
    - Current matrix-এর সঙ্গে অন্য matrix multiply করে।

14. transpose() → void
    - Matrix transpose করে।

15. invert() → double
    - Current matrix inverse করে; return value determinant।
    - Singular matrix-এর determinant zero; invert operation-এর আগে invertibility যাচাই করো।

16. determinant() → double
    - Matrix determinant ফেরত দেয়।

17. isIdentity() → bool
    - Matrix identity কি না পরীক্ষা করে।

18. isZero() → bool
    - Matrix-এর সব entry zero কি না পরীক্ষা করে।

19. getTranslation() → Vector3
    - Homogeneous matrix থেকে translation vector ফেরত দেয়।

20. clone() → Matrix4
    - Matrix-এর copy ফেরত দেয়।

21. copyInto(Matrix4 arg) → Matrix4
    - Current matrix-এর value arg-এ copy করে arg ফেরত দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - Matrix4 দিয়ে child paint transform করে।

2. Vector3
   - 3D vector representation।

3. Quaternion
   - 3D rotation representation।

4. Float64List
   - Matrix storage data type।

5. MatrixUtils
   - Flutter matrix utility methods।

6. Offset
   - 2D translation coordinate।

7. Alignment
   - Transform pivot alignment।

8. RenderTransform
   - Transform widget-এর RenderObject implementation।

9. TransformLayer
   - Compositing transform layer।

10. ImageFilter.matrix
    - ImageFilter-এ Float64List matrix ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Identity

final matrix = Matrix4.identity();

📌 B. Translation

final matrix = Matrix4.translationValues(30, 20, 0);

📌 C. Rotation

final matrix = Matrix4.rotationZ(0.5);

📌 D. Scale

final matrix = Matrix4.diagonal3Values(1.5, 0.8, 1.0);

📌 E. Chain operations

final matrix = Matrix4.identity()
  ..translate(30.0, 20.0, 0.0)
  ..rotateZ(0.4)
  ..scale(1.2, 1.2, 1.0);

📌 F. Perspective

final matrix = Matrix4.identity()
  ..setEntry(3, 2, 0.001)
  ..rotateX(0.4);

📌 G. Inverse

final inverse = Matrix4.copy(matrix);
final determinant = inverse.invert();

📌 H. Matrix order
   - translate → rotate → scale এবং scale → rotate → translate compare করো।
   - একই values different order-এ different result দেয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Matrix4
- Vector3
- Quaternion
- Float64List
- MatrixUtils
- Transform
- RenderTransform
- TransformLayer
- Offset
- Alignment
- ImageFilter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create an identity matrix.
2. Translate a widget by x/y values.
3. Rotate around X, Y and Z axes.
4. Scale each axis independently.
5. Chain translate, rotate and scale operations.
6. Change the operation order and compare.
7. Create a perspective transform with setEntry().
8. Read/write values using getEntry() and setEntry().
9. Clone and invert a matrix.
10. Explain why a singular matrix cannot be inverted.

================================================================================
*/
