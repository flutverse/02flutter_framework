// File: 05.CupertinoTextThemeData.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const TextThemeApp());

class TextThemeApp extends StatelessWidget {
  const TextThemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        primaryColor: CupertinoColors.systemTeal,
        textTheme: CupertinoTextThemeData(
          primaryColor: CupertinoColors.systemTeal,
          textStyle: TextStyle(fontSize: 17),
          navTitleTextStyle: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
          ),
          actionTextStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: TextThemePage(),
    );
  }
}

class TextThemePage extends StatelessWidget {
  const TextThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = CupertinoTheme.of(context).textTheme;
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Text Theme'),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Navigation title style',
                    style: textTheme.navTitleTextStyle),
                const SizedBox(height: 12),
                Text(
                  'General text style from CupertinoTextThemeData.',
                  style: textTheme.textStyle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                CupertinoButton(
                  onPressed: () => showCupertinoDialog<void>(
                    context: context,
                    builder: (dialogContext) => CupertinoAlertDialog(
                      title: const Text('Text theme'),
                      content: const Text('Action text uses its configured style.'),
                      actions: [
                        CupertinoDialogAction(
                          onPressed: () => Navigator.pop(dialogContext),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                  child: Text('Action style', style: textTheme.actionTextStyle),
                ),
              ],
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
CupertinoTextThemeData দিয়ে সাধারণ text, navigation title এবং action text-এর
style configure করা হয়েছে। Page-এ তিনটি style-ই ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp-এর theme property-তে CupertinoThemeData দেওয়া হয়েছে।
2. textTheme property-তে CupertinoTextThemeData configure করা হয়েছে।
3. textStyle সাধারণ Cupertino text-এর style।
4. navTitleTextStyle navigation bar title-এর style।
5. actionTextStyle action label-এর style।
6. CupertinoTheme.of(context).textTheme থেকে text theme পাওয়া যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTEXTTHEMEDATA
================================================================================
CupertinoTextThemeData হলো Cupertino typography-এর configuration class।
এটি বিভিন্ন Cupertino component-এর জন্য আলাদা TextStyle সরবরাহ করে।
Theme data-তে এটি configure করলে descendant Cupertino widget-গুলো সেই style
ব্যবহার করতে পারে। প্রয়োজনে কোনো Text widget-এ style সরাসরি override করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- primaryColor: Color; derived interactive text styles-এর primary color; default systemBlue।
- textStyle: সাধারণ text-এর style।
- actionTextStyle: action label-এর style।
- actionSmallTextStyle: ছোট interactive text-এর style।
- tabLabelTextStyle: tab label-এর style।
- navTitleTextStyle: navigation bar title-এর style।
- navLargeTitleTextStyle: large navigation title-এর style।
- navActionTextStyle: navigation bar-এর interactive action text-এর style।
- pickerTextStyle: picker-এর text style।
- dateTimePickerTextStyle: date/time picker-এর text style।
- textStyle ও অন্যান্য style parameter TextStyle? type-এর।
- copyWith({...}) → CupertinoTextThemeData: নির্দিষ্ট style override করে copy তৈরি করে।
- resolveFrom(BuildContext context) → CupertinoTextThemeData: dynamic colors resolve করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoThemeData.textTheme: CupertinoTextThemeData নেয়।
- CupertinoTheme.of(context): active Cupertino theme দেয়।
- TextStyle: typography configure করে।
- DefaultTextStyle: descendant text-এর default style সরবরাহ করে।
- CupertinoNavigationBar: navTitleTextStyle ব্যবহার করতে পারে।
- CupertinoSliverNavigationBar: large title typography ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- navLargeTitleTextStyle-এর font size পরিবর্তন করুন।
- tabLabelTextStyle দিয়ে tab label configure করুন।
- Text widget-এ explicit style দিলে theme style override হয়—পরীক্ষা করুন।
- font size, weight, letter spacing ও color পরিবর্তন করে দেখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTextThemeData
- CupertinoThemeData
- CupertinoTheme
- TextStyle
- DefaultTextStyle
- CupertinoNavigationBar
- CupertinoSliverNavigationBar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. navTitleTextStyle ও navLargeTitleTextStyle তুলনা করুন।
2. tabLabelTextStyle configure করুন।
3. textStyle-এর font size এবং weight পরিবর্তন করুন।
4. একটি Text widget-এ theme style override করে ফলাফল লিখুন।
================================================================================
*/