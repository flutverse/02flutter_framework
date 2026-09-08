// File: 03.CupertinoSliverRefreshControl.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('CupertinoSliverRefreshControl Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 620,
          child: CustomScrollView(
            slivers: <Widget>[
              CupertinoSliverRefreshControl(
                // 🏷️ onRefresh: pull-to-refresh callback
                // 🔹 Default: required
                // 📋 All Options: [Future<void> Function()?, Future<void> Function()?]
                onRefresh: () async {
                  await Future<void>.delayed(const Duration(milliseconds: 700));
                },
                // 🏷️ refreshIndicatorExtent: refresh indicator height
                // 🔹 Default: 60.0
                // 📋 All Options: [double]
                refreshIndicatorExtent: 60,
                // 🏷️ refreshTriggerPullDistance: pull distance threshold
                // 🔹 Default: 100.0
                // 📋 All Options: [double]
                refreshTriggerPullDistance: 100,
                // 🏷️ builder: refresh indicator widget
                // 🔹 Default: _buildRefreshIndicator()
                // 📋 All Options: [RefreshControlIndicatorBuilder]
                builder:
                    (
                      context,
                      refreshState,
                      pulledExtent,
                      refreshTriggerPullDistance,
                      viewportExtent,
                    ) {
                      return const Padding(
                        padding: EdgeInsets.all(10),
                        child: CupertinoActivityIndicator(),
                      );
                    },
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemTeal.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Refresh item ${index + 1}'),
                  ),
                  childCount: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSliverRefreshControl)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CustomScrollView ➔ CupertinoSliverRefreshControl

📌 CupertinoSliverRefreshControl-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের pull-to-refresh behavior দিয়ে list refresh করতে সাহায্য করে।

2. প্যারামিটার ম্যাপিং:
   - onRefresh refresh callback, refreshIndicatorExtent indicator height, refreshTriggerPullDistance trigger threshold, এবং builder indicator design নির্ধারণ করে।
================================================================================
*/
