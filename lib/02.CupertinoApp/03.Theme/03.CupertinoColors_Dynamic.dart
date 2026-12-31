// File: 03.CupertinoColors_Dynamic.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const DynamicColorApp());

class DynamicColorApp extends StatelessWidget {
  const DynamicColorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const panelColor = CupertinoDynamicColor.withBrightness(
      color: Color(0xFFE5F4F1),
      darkColor: Color(0xFF18332F),
    );

    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
      home: DynamicColorPage(panelColor: panelColor),
    );
  }
}

class DynamicColorPage extends StatelessWidget {
  const DynamicColorPage({super.key, required this.panelColor});

  final CupertinoDynamicColor panelColor;

  @override
  Widget build(BuildContext context) {
    final resolved = panelColor.resolveFrom(context);
    final brightness = CupertinoTheme.brightnessOf(context);
    final foreground = brightness == Brightness.dark
        ? CupertinoColors.white
        : CupertinoColors.black;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Dynamic Color'),
      ),
      child: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: resolved,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'This panel adapts to light and dark appearance.',
              style: TextStyle(color: foreground, fontSize: 17),
              textAlign: TextAlign.center,
            ),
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
CupertinoDynamicColor.withBrightness() দিয়ে light ও dark appearance-এর জন্য
দুটি color নির্ধারণ করা হয়েছে। resolveFrom(context) বর্তমান appearance অনুযায়ী
সঠিক color resolve করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoDynamicColor হলো brightness-aware Color।
2. color light appearance-এর color নির্ধারণ করে।
3. darkColor dark appearance-এর color নির্ধারণ করে।
4. resolveFrom(context) বর্তমান Cupertino theme অনুযায়ী color resolve করে।
5. CupertinoTheme.brightnessOf(context) বর্তমান Cupertino brightness দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINODYNAMICCOLOR
================================================================================
CupertinoDynamicColor এমন color যা light/dark appearance বা accessibility
contrast অনুযায়ী ভিন্ন resolved color দিতে পারে। Dynamic color সরাসরি paint
করার আগে প্রয়োজন হলে BuildContext দিয়ে resolve করতে হয়। CupertinoColors-এর
অনেক system color-ও dynamic color হিসেবে কাজ করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- CupertinoDynamicColor.withBrightness(color:, darkColor:): light ও dark-এর
  জন্য color pair তৈরি করে।
- resolveFrom(BuildContext): context অনুযায়ী concrete Color দেয়।
- color: light appearance-এর color।
- darkColor: dark appearance-এর color।
- CupertinoDynamicColor.withBrightnessAndContrast(...): brightness ও contrast
  অনুযায়ী color variant নির্ধারণের constructor।
- CupertinoDynamicColor.withBrightnessAndContrast এর light/high এবং dark/high
  variant-ও accessibility contrast-এর জন্য ব্যবহার করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoColors: predefined Cupertino system colors।
- CupertinoTheme.brightnessOf(context): Cupertino brightness।
- MediaQuery.platformBrightnessOf(context): platform brightness।
- Brightness: light ও dark enum values।
- Color: Flutter-এর color type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- color ও darkColor-এর contrast স্পষ্টভাবে আলাদা করুন।
- CupertinoColors.systemBackground resolve করে দেখুন।
- একই dynamic color text, border ও decoration-এ প্রয়োগ করুন।
- light/dark এবং increased contrast setting-এ পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoDynamicColor
- CupertinoColors
- CupertinoTheme
- CupertinoApp
- BuildContext
- MediaQuery
- Brightness

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. panelColor-এর দুটি color পরিবর্তন করুন।
2. একটি dynamic border color তৈরি করুন।
3. systemTeal-এর resolved value print করে দেখুন।
4. light ও dark appearance-এ panel-এর contrast যাচাই করুন।
================================================================================
*/