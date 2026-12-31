// File: 04.CupertinoColors_System.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const SystemColorsApp());

class SystemColorsApp extends StatelessWidget {
  const SystemColorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
      home: SystemColorsPage(),
    );
  }
}

class SystemColorsPage extends StatelessWidget {
  const SystemColorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const colors = <({String name, Color color})>[
      (name: 'Blue', color: CupertinoColors.systemBlue),
      (name: 'Green', color: CupertinoColors.systemGreen),
      (name: 'Red', color: CupertinoColors.systemRed),
      (name: 'Orange', color: CupertinoColors.systemOrange),
      (name: 'Yellow', color: CupertinoColors.systemYellow),
      (name: 'Purple', color: CupertinoColors.systemPurple),
      (name: 'Pink', color: CupertinoColors.systemPink),
      (name: 'Teal', color: CupertinoColors.systemTeal),
      (name: 'Grey', color: CupertinoColors.systemGrey),
    ];

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('System Colors'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            itemCount: colors.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 16,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final item = colors[index];
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(item.name, textAlign: TextAlign.center),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoColors-এর কয়েকটি system color GridView-তে দেখানো হয়েছে।
প্রতিটি রং-এর পাশে তার নাম রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. colors record list-এ নাম ও Color একসঙ্গে রাখা হয়েছে।
2. GridView.builder প্রয়োজন অনুযায়ী color item তৈরি করে।
3. SliverGridDelegateWithFixedCrossAxisCount তিনটি column নির্ধারণ করে।
4. BoxDecoration-এর color property-তে system color ব্যবহার করা হয়েছে।
5. CupertinoPageScaffold iOS-style page structure দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOCOLORS SYSTEM
================================================================================
CupertinoColors হলো iOS design language-এর predefined color palette।
systemBlue, systemGreen, systemRed, systemTeal-এর মতো color brightness ও
platform appearance অনুযায়ী dynamicভাবে resolve হতে পারে। তাই নির্দিষ্ট
context-এ raw value-এর বদলে resolveFrom(context) ব্যবহার করা উপযোগী হতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
প্রচলিত semantic system colors:
- systemBlue
- systemGreen
- systemIndigo
- systemOrange
- systemPink
- systemPurple
- systemRed
- systemTeal
- systemYellow
- systemBrown
- systemMint
- systemCyan

Gray colors:
- systemGrey
- systemGrey2
- systemGrey3
- systemGrey4
- systemGrey5
- systemGrey6

Background colors:
- systemBackground
- secondarySystemBackground
- tertiarySystemBackground
- systemGroupedBackground
- secondarySystemGroupedBackground
- tertiarySystemGroupedBackground

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoDynamicColor.resolveFrom(context): dynamic color resolve করে।
- CupertinoTheme.brightnessOf(context): বর্তমান Cupertino brightness দেয়।
- Color: Flutter color value type।
- GridView.builder: lazily-built grid layout।
- BoxDecoration: container-এর background, border ও shape নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- systemBackground ও systemGroupedBackground-এর পার্থক্য দেখুন।
- systemGrey থেকে systemGrey6 পর্যন্ত shade তুলনা করুন।
- প্রতিটি color dark appearance-এ পরীক্ষা করুন।
- Text-এর foreground ও background color-এর contrast যাচাই করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoColors
- CupertinoDynamicColor
- CupertinoTheme
- GridView
- SliverGridDelegateWithFixedCrossAxisCount
- BoxDecoration
- Color

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. grid-এ systemMint ও systemCyan যোগ করুন।
2. systemBackground family-এর তিনটি color পাশাপাশি দেখান।
3. grid-এর column সংখ্যা responsiveভাবে পরিবর্তন করুন।
4. dark appearance-এ সব color-এর contrast পরীক্ষা করুন।
================================================================================
*/