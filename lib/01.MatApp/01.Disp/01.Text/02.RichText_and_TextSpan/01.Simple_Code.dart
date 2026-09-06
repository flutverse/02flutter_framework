import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleRichTextApp());
}

class SimpleRichTextApp extends StatelessWidget {
  const SimpleRichTextApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          // Text.rich is the convenient Material wrapper around RichText
          child: Text.rich(
            TextSpan(
              text: 'Don\'t have an account? ',
              style: const TextStyle(fontSize: 18, color: Colors.black),
              children: const [
                TextSpan(
                  text: 'Sign Up',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
