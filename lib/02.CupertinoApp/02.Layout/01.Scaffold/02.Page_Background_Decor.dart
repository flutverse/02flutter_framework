// File: 02.Page_Background_Decor.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        home: CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text('Page Background Decor'),
          ),
          child: SafeArea(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFB2DFDB), Color(0xFFE0F2F1)],
                ),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(CupertinoIcons.paintbrush_fill, size: 52),
                      SizedBox(height: 12),
                      Text(
                        'Gradient page background',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoPageScaffold-এর child-এর মধ্যে DecoratedBox ব্যবহার করে
gradient background তৈরি করা হয়েছে। Scaffold-এর backgroundColor এবং child-এর
decoration আলাদা বিষয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp হলো Cupertino application-এর root।
2. CupertinoPageScaffold page structure ও navigation bar দেয়।
3. SafeArea system UI-এর নিচে content নিরাপদে রাখে।
4. DecoratedBox তার child-এর পেছনে BoxDecoration আঁকে।
5. LinearGradient এক দিক থেকে অন্য দিকে রঙের পরিবর্তন তৈরি করে।
6. Center ও Padding content-এর অবস্থান এবং চারপাশের spacing নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – PAGE BACKGROUND DECORATION
================================================================================
CupertinoPageScaffold-এর backgroundColor পুরো page-এর সাধারণ background রং
নির্ধারণ করে। আরও জটিল decoration যেমন gradient, image বা border দিতে হলে
child-এর মধ্যে DecoratedBox বা Container ব্যবহার করা যায়।
DecoratedBox একটি child গ্রহণ করে এবং decoration child-এর পেছনে আঁকে।
BoxDecoration হলো decoration configuration object, Widget নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
DecoratedBox:
- decoration: Decoration; কীভাবে decoration আঁকা হবে তা নির্ধারণ করে।
- position: DecorationPosition; child-এর background নাকি foreground-এ আঁকা হবে।
  Default: DecorationPosition.background।
- child: Widget?; decorated content।

BoxDecoration-এর প্রাসঙ্গিক properties:
- color: একক background color।
- gradient: Gradient; gradient background।
- image: DecorationImage?; background image।
- border: Border?; border।
- borderRadius: BorderRadiusGeometry?; corner rounding।
- boxShadow: List<BoxShadow>?; shadow।

LinearGradient:
- begin ও end: gradient-এর শুরু ও শেষের alignment।
- colors: gradient-এ ব্যবহৃত রংগুলোর তালিকা।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Decoration: decoration-এর abstract base type।
- BoxDecoration: box-এর visual decoration।
- LinearGradient: সরলরৈখিক gradient।
- RadialGradient: কেন্দ্র থেকে ছড়ানো gradient।
- DecorationImage: decoration-এর background image।
- ClipRRect: child-কে rounded rectangle আকারে clip করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- LinearGradient-এর colors, begin ও end পরিবর্তন করুন।
- LinearGradient-এর বদলে RadialGradient ব্যবহার করুন।
- BoxDecoration-এ borderRadius ও boxShadow যোগ করুন।
- background image ব্যবহার করলে image asset/network loading ও contrast বিবেচনা করুন।
- বড় page-এর ক্ষেত্রে decoration যেন content readability নষ্ট না করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPageScaffold
- DecoratedBox
- BoxDecoration
- Decoration
- LinearGradient
- RadialGradient
- DecorationImage
- ClipRRect

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Gradient-এর রং teal-এর বিভিন্ন shade দিয়ে পরিবর্তন করুন।
2. begin ও end পরিবর্তন করে gradient direction দেখুন।
3. BoxDecoration-এ borderRadius এবং shadow যোগ করুন।
4. RadialGradient দিয়ে একই page background তৈরি করুন।
5. decoration-এর উপর লেখা স্পষ্ট থাকে এমন color contrast নির্বাচন করুন।
================================================================================
*/