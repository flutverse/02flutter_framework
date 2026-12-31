// File: 02.SF_Pro_SystemFonts.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const SystemFontApp());

class SystemFontApp extends StatelessWidget {
  const SystemFontApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: SystemFontPage(),
  );
}

class SystemFontPage extends StatelessWidget {
  const SystemFontPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('System Fonts'),
    ),
    child: SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Platform default font',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const Text(
              'Text with a font-family preference',
              style: TextStyle(
                fontFamily: 'Arial',
                fontFamilyFallback: <String>['Helvetica', 'sans-serif'],
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Cupertino theme typography',
              style: CupertinoTheme.of(context).textTheme.textStyle,
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে তিনভাবে লেখা দেখানো হয়েছে:
1. TextStyle-এর fontFamily না দিলে platform-এর default font ব্যবহৃত হয়।
2. fontFamily ও fontFamilyFallback দিয়ে font preference এবং fallback দেওয়া হয়।
3. CupertinoTheme থেকে textStyle নিয়ে theme typography ব্যবহার করা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoApp:
   - Cupertino application-এর root widget।
   - iOS-style theme ও navigation environment সরবরাহ করে।

2. Text:
   - text প্রদর্শন করে।
   - style property দিয়ে TextStyle গ্রহণ করে।

3. TextStyle.fontFamily:
   - নির্দিষ্ট font family-এর নামের preference দেয়।
   - font family target platform-এ উপলভ্য না হলে সেটি নির্ভরযোগ্যভাবে render
     হবে—এমন নিশ্চয়তা নেই।

4. TextStyle.fontFamilyFallback:
   - preferred family পাওয়া না গেলে চেষ্টা করার জন্য অতিরিক্ত family-এর list।
   - প্রতিটি platform-এ একই font installed থাকবে এমন নিশ্চয়তা নেই।

5. CupertinoTheme.of(context):
   - বর্তমান Cupertino theme থেকে textTheme পাওয়া যায়।
   - textTheme.textStyle সাধারণ Cupertino text-এর style সরবরাহ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SF PRO AND PLATFORM SYSTEM FONTS
================================================================================

📌 SF Pro কী?
SF Pro হলো Apple-এর San Francisco typeface family। Apple platform-এ system
font ব্যবহার করলে OS typography ও rendering-এর উপযুক্ত default নির্বাচন করে।

📌 Flutter-এ system font:
- TextStyle-এ fontFamily না দিলে Flutter target platform-এর default font
  ব্যবহার করে।
- Cupertino UI-তে iOS-এর platform typography স্বাভাবিকভাবে পাওয়া যায়।
- Android, Windows, macOS, Linux ও web-এ font availability আলাদা হতে পারে।
- 'System', '.SF Pro Text' বা অন্য কোনো internal family name সব platform-এ
  portable বা public API হিসেবে ধরে নেওয়া যাবে না।

📌 নির্দিষ্ট font ব্যবহার:
- নির্দিষ্ট font project-এর সঙ্গে নিশ্চিতভাবে সরবরাহ করতে চাইলে font file
  assets/fonts/ এ রাখুন এবং pubspec.yaml-এর fonts section-এ declare করুন।
- fontFamilyFallback কেবল fallback preference; এটি font file bundle করে না।
- Font licensing ও redistribution permission যাচাই করুন।

📌 গুরুত্বপূর্ণ পার্থক্য:
- System font: OS/platform সরবরাহ করে।
- Bundled custom font: application-এর asset হিসেবে সরবরাহ করা হয়।
- fontFamilyFallback: font lookup-এর বিকল্প family list।
- CupertinoTextThemeData: Cupertino widget-গুলোর typography style collection।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTSTYLE FONT PROPERTIES
================================================================================

TextStyle({
  String? fontFamily,
  List<String>? fontFamilyFallback,
  double? fontSize,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
  Color? color,
  double? height,
  double? letterSpacing,
  double? wordSpacing,
  TextDecoration? decoration,
})

প্রধান properties:
- fontFamily: preferred font family-এর নাম।
- fontFamilyFallback: বিকল্প font family-এর list।
- fontSize: logical pixel-এ font size।
- fontWeight: font-এর weight, যেমন FontWeight.w400 বা FontWeight.w600।
- fontStyle: normal অথবা italic।
- color: text color।
- height: font size-এর তুলনায় line height multiplier।
- letterSpacing: অক্ষরের মধ্যবর্তী অতিরিক্ত spacing।
- wordSpacing: শব্দের মধ্যবর্তী অতিরিক্ত spacing।
- decoration: underline, overline বা line-through decoration।

নোট:
উপরের constructor অংশটি শেখার সুবিধার্থে নির্বাচিত parameter-এর তালিকা;
এটি সম্পূর্ণ constructor signature নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Text
   - style: TextStyle গ্রহণ করে।
   - data: প্রদর্শনের String।

2. DefaultTextStyle
   - style: descendant Text widget-এর inherited default style।
   - Text-এর নিজস্ব style দিলে local style প্রাধান্য পায়।

3. CupertinoTextThemeData
   - textStyle: সাধারণ Cupertino text-এর style।
   - navTitleTextStyle: navigation title-এর style।

4. CupertinoTheme
   - CupertinoTheme.of(context): বর্তমান Cupertino theme ফেরত দেয়।

5. pubspec.yaml font declaration
   - fonts: custom font family declare করার section।
   - family: TextStyle.fontFamily-তে ব্যবহৃত family name।
   - fonts: font asset path ও optional weight/style metadata।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. fontFamily বাদ দিয়ে Android ও iOS-এ default font-এর পার্থক্য দেখুন।

B. fontFamilyFallback-এর family order পরিবর্তন করে পরীক্ষা করুন।

C. নিজের licensed font file assets/fonts/ এ যোগ করে pubspec.yaml-এ declare
   করুন; তারপর সেই family TextStyle.fontFamily-তে ব্যবহার করুন।

D. বড় fontSize, বিভিন্ন FontWeight এবং line height দিয়ে readability পরীক্ষা করুন।

E. একই font configuration Android, iOS, Windows ও web-এ পরীক্ষা করে
   platform availability নথিবদ্ধ করুন।

F. শুধু fontFamilyFallback সেট করলে font asset bundle হয় না—এটি আলাদা করে
   পরীক্ষা করে বুঝুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Text: text render করে।
- TextStyle: text-এর visual style নির্ধারণ করে।
- DefaultTextStyle: descendant text-এর inherited default style।
- CupertinoApp: Cupertino application root।
- CupertinoTheme: Cupertino theme সরবরাহ করে।
- CupertinoTextThemeData: Cupertino typography-এর style collection।
- FontWeight: font-এর weight নির্ধারণ করে।
- FontStyle: normal বা italic style নির্ধারণ করে।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. fontFamily বাদ দিয়ে platform default font পর্যবেক্ষণ করুন।
2. fontFamilyFallback-এর order পরিবর্তন করুন।
3. একটি custom font asset declare করে Text widget-এ ব্যবহার করুন।
4. fontSize, fontWeight ও height পরিবর্তন করে readability তুলনা করুন।
5. Android ও iOS-এ একই example run করে font rendering তুলনা করুন।
6. CupertinoTextThemeData.textStyle ব্যবহার করে theme typography প্রয়োগ করুন।
7. আপনার custom font-এর license ও redistribution permission যাচাই করুন।

================================================================================
*/
