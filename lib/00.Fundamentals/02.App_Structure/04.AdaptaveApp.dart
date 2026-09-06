import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AdaptiveApp());
}

class AdaptiveApp extends StatelessWidget {
  const AdaptiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Choose the app shell for the current platform.
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return CupertinoApp(
        title: 'Adaptive App',
        theme: const CupertinoThemeData(brightness: Brightness.light),
        home: const iOSHomepage(),
      );
    }

    return MaterialApp(
      title: 'Adaptive App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const AndroidHomePage(),
    );
  }
}

class iOSHomepage extends StatelessWidget {
  const iOSHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('iOS Home Page'),
      ),
      child: Center(
        child: CupertinoButton(onPressed: () {}, child: const Text('Press Me')),
      ),
    );
  }
}

class AndroidHomePage extends StatelessWidget {
  const AndroidHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Android Home Page')),
      body: Center(
        child: ElevatedButton(onPressed: () {}, child: const Text('Press Me')),
      ),
    );
  }
}

