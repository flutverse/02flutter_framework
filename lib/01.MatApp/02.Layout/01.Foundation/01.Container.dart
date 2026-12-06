import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContainerExample(),
    ),
  );
}

class ContainerExample extends StatelessWidget {
  const ContainerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Container Widget')),
      body: Center(
        child: Container(
          width: 200, // Container width
          height: 150, // Container height
          padding: const EdgeInsets.all(16), // Inner spacing
          margin: const EdgeInsets.all(10), // Outer spacing
          alignment: Alignment.center, // Align child
          decoration: BoxDecoration(
            color: Colors.teal, // Background color
            borderRadius: BorderRadius.circular(16), // Rounded corners
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(3, 4),
              ),
            ],
          ),
          child: const Text(
            'Hello Container!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
