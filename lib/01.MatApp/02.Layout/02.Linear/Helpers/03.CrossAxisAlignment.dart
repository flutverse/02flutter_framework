import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03. CrossAxisAlignment Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============================================================
            // 01. ROW - CROSS AXIS (VERTICAL)
            // ============================================================

            const Text('01. Row - CrossAxisAlignment.start'),

            Container(
              height: 120,
              color: Colors.grey.shade300,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 90, color: Colors.orange),
                  Container(width: 60, height: 70, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // End
            const Text('02. Row - CrossAxisAlignment.end'),

            Container(
              height: 120,
              color: Colors.grey.shade300,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 90, color: Colors.orange),
                  Container(width: 60, height: 70, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Center
            const Text('03. Row - CrossAxisAlignment.center'),

            Container(
              height: 120,
              color: Colors.grey.shade300,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(width: 60, height: 60, color: Colors.deepPurple),
                  Container(width: 60, height: 90, color: Colors.orange),
                  Container(width: 60, height: 70, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Stretch
            const Text('04. Row - CrossAxisAlignment.stretch'),

            Container(
              height: 120,
              color: Colors.grey.shade300,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 60, color: Colors.deepPurple),
                  Container(width: 60, color: Colors.orange),
                  Container(width: 60, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Baseline
            const Text('05. Row - CrossAxisAlignment.baseline'),

            Container(
              height: 120,
              color: Colors.grey.shade300,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: const [
                  Text('A', style: TextStyle(fontSize: 30)),
                  Text('B', style: TextStyle(fontSize: 60)),
                  Text('C', style: TextStyle(fontSize: 40)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ============================================================
            // 02. COLUMN - CROSS AXIS (HORIZONTAL)
            // ============================================================
            const Text('06. Column - CrossAxisAlignment.start'),

            Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey.shade300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 100, height: 40, color: Colors.orange),
                  Container(width: 80, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // End
            const Text('07. Column - CrossAxisAlignment.end'),

            Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey.shade300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 100, height: 40, color: Colors.orange),
                  Container(width: 80, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Center
            const Text('08. Column - CrossAxisAlignment.center'),

            Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey.shade300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 100, height: 40, color: Colors.orange),
                  Container(width: 80, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Stretch
            const Text('09. Column - CrossAxisAlignment.stretch'),

            Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey.shade300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(height: 40, color: Colors.deepPurple),
                  Container(height: 40, color: Colors.orange),
                  Container(height: 40, color: Colors.green),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 LEARNING WIDGET: CrossAxisAlignment
================================================================================

01. ROW
    Main Axis  = Horizontal
    Cross Axis = Vertical

    start    = Top
    end      = Bottom
    center   = Vertical Center
    stretch  = Full Available Height
    baseline = Align Text Baselines

02. COLUMN
    Main Axis  = Vertical
    Cross Axis = Horizontal

    start    = Left (LTR)
    end      = Right (LTR)
    center   = Horizontal Center
    stretch  = Full Available Width

03. ENUM VALUES

    CrossAxisAlignment.start
    CrossAxisAlignment.end
    CrossAxisAlignment.center
    CrossAxisAlignment.stretch
    CrossAxisAlignment.baseline

04. IMPORTANT

    baseline is useful for text-containing children.
    Row requires textBaseline when using baseline alignment.
    Column does not support CrossAxisAlignment.baseline.

================================================================================
*/

