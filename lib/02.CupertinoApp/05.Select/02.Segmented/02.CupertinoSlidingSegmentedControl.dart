// File: 02.CupertinoSlidingSegmentedControl.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const SlidingSegmentedApp());
class SlidingSegmentedApp extends StatelessWidget {
  const SlidingSegmentedApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SlidingSegmentedPage());
}
class SlidingSegmentedPage extends StatefulWidget {
  const SlidingSegmentedPage({super.key});
  @override
  State<SlidingSegmentedPage> createState() => _SlidingSegmentedPageState();
}
class _SlidingSegmentedPageState extends State<SlidingSegmentedPage> {
  int _selected = 1;
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Sliding Segmented Control')),
    child: SafeArea(child: Center(child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CupertinoSlidingSegmentedControl<int>(
          children: const {0: Text('News'), 1: Text('Trending'), 2: Text('Saved')},
          groupValue: _selected,
          onValueChanged: (value) {
            if (value != null) setState(() => _selected = value);
          },
          backgroundColor: CupertinoColors.tertiarySystemFill,
          thumbColor: CupertinoColors.systemTeal,
          padding: const EdgeInsets.all(3),
        ),
        const SizedBox(height: 20),
        Text('Selected: ${['News', 'Trending', 'Saved'][_selected]}'),
      ]),
    ))),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoSlidingSegmentedControl দিয়ে News, Trending ও Saved option নির্বাচন
করা হয়েছে। নির্বাচিত segment-এর thumb slide করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. children Map প্রতিটি key-এর label নির্ধারণ করে।
2. groupValue selected key ধরে রাখে।
3. onValueChanged nullable key দেয়; null হলে state update হয় না।
4. thumbColor selected thumb-এর color।
5. backgroundColor পুরো segmented control-এর background।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSLIDINGSEGMENTEDCONTROL
================================================================================
CupertinoSlidingSegmentedControl হলো sliding selection indicator-সহ
iOS-style segmented control। এটি controlled widget এবং groupValue-এর মাধ্যমে
বর্তমান selection পায়। isMomentary true হলে selection momentary interaction
behavior পায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- children: Map<T, Widget>; segment map, required।
- groupValue: T?; selected key।
- onValueChanged: ValueChanged<T?>?; selection callback।
- backgroundColor: Color; control background।
- thumbColor: Color; selected thumb color।
- padding: EdgeInsetsGeometry; internal padding।
- proportionalWidth: bool; segment width proportional হবে কি না।
- disabledChildren: Set<T>; disabled segment keys।
- isMomentary: bool; momentary selection behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoSegmentedControl: fixed joined segment alternative।
- ValueChanged<T?>: nullable selected key callback।
- Map<T, Widget>: segment definitions।
- Set<T>: disabled keys।
- setState(): selection update করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- proportionalWidth true করে segment width পরীক্ষা করুন।
- disabledChildren দিয়ে একটি option disable করুন।
- thumbColor পরিবর্তন করুন।
- isMomentary true করে behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSlidingSegmentedControl
- CupertinoSegmentedControl
- Map
- Set
- ValueChanged
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি segment-এর label পরিবর্তন করুন।
2. selection অনুযায়ী আলাদা page content দেখান।
3. একটি segment disable করুন।
4. proportionalWidth true ও false তুলনা করুন।
================================================================================
*/