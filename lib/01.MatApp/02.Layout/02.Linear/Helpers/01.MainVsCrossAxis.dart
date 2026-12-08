import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.MainVsCrossAxis Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.grey[300],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Divider(height: 10, color: Colors.grey), // Vertical space
            Container(height: 80, width: 80, color: Colors.red),
            Divider(height: 10, color: Colors.grey), // Vertical space
            SizedBox(
              height: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(height: 80, width: 80, color: Colors.deepPurple),
                ],
              ),
            ),
            Divider(height: 10, color: Colors.grey), // Vertical space

            SizedBox(
              height: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 80, width: 80, color: Colors.green),
                ],
              ),
            ),
            Divider(height: 10, color: Colors.grey), // Vertical space
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 LEARNING WIDGET: SizedBox
================================================================================

1. Purpose:
   - Creates a fixed-size box.
   - Can create empty space between widgets.

2. Parameters:
   - width  → Horizontal size
   - height → Vertical size
   - child  → Optional child widget

3. Practical:
   - Row    → SizedBox(width: 20)
   - Column → SizedBox(height: 20)

================================================================================
*/
