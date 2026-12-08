import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('MainAxisAlignment Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============================================================
            // 01. ROW - HORIZONTAL MAIN AXIS
            // ============================================================

            const Text('01. Row - MainAxisAlignment'),

            // Start
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 15),

            // End
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 15),

            // Center
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 15),

            // Space Between
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 15),

            // Space Around
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 15),

            // Space Evenly
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                Container(width: 60, height: 60, color: Colors.orange),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),

            const SizedBox(height: 30),

            // ============================================================
            // 02. COLUMN - VERTICAL MAIN AXIS
            // ============================================================
            const Text('02. Column - MainAxisAlignment'),

            // Start
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // End
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Center
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Space Between
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Space Around
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Space Evenly
            Container(
              height: 250,
              color: Colors.grey.shade300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(width: 60, height: 40, color: Colors.deepPurple),
                  Container(width: 60, height: 40, color: Colors.orange),
                  Container(width: 60, height: 40, color: Colors.green),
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
🇧🇩 LEARNING WIDGET: MainAxisAlignment
================================================================================

01. ROW
    Main Axis  = Horizontal
    Cross Axis = Vertical

02. COLUMN
    Main Axis  = Vertical
    Cross Axis = Horizontal

03. ALIGNMENT VALUES

    start        = Beginning
    end          = End
    center       = Center
    spaceBetween = Equal space between children
    spaceAround  = Equal space around children
    spaceEvenly  = Equal space everywhere

04. IMPORTANT

    Row:
    Available width controls horizontal distribution.

    Column:
    Container height controls vertical distribution.

================================================================================
*/
