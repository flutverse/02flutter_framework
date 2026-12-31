// File: 03.CupertinoListTile.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoTileApp());

class CupertinoTileApp extends StatelessWidget {
  const CupertinoTileApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: CupertinoTilePage(),
  );
}

class CupertinoTilePage extends StatelessWidget {
  const CupertinoTilePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Cupertino List Tile'),
    ),
    child: SafeArea(
      child: ListView(
        children: [
          CupertinoListSection.insetGrouped(
            header: const Text('ACCOUNT'),
            children: [
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.person_circle_fill),
                title: const Text('Flutter Learner'),
                subtitle: const Text('Account profile'),
                additionalInfo: const Text('Active'),
                trailing: const CupertinoListTileChevron(),
                onTap: () {
                  showCupertinoDialog<void>(
                    context: context,
                    builder: (context) => CupertinoAlertDialog(
                      title: const Text('Profile'),
                      content: const Text('Profile row tapped.'),
                      actions: [
                        CupertinoDialogAction(
                          isDefaultAction: true,
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const CupertinoListTile(
                leading: Icon(CupertinoIcons.lock_fill),
                title: Text('Privacy'),
                trailing: CupertinoListTileChevron(),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

CupertinoListTile দিয়ে iOS-style একটি list row তৈরি করা হয়েছে। এতে leading
icon, title, subtitle, additionalInfo এবং trailing chevron দেখানো হয়েছে।
প্রথম row-তে onTap callback দিয়ে Cupertino dialog খোলা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoListTile:
   - Cupertino-style list row তৈরি করে।
   - title আবশ্যিক; অন্য content slot ঐচ্ছিক।

2. leading:
   - row-এর শুরুতে icon বা অন্য widget দেখায়।

3. title ও subtitle:
   - title প্রধান তথ্য দেখায়।
   - subtitle title-এর নিচে অতিরিক্ত তথ্য দেখায়।

4. additionalInfo:
   - row-এর trailing অংশের আগে supplementary information দেখায়।

5. trailing:
   - row-এর শেষে chevron বা অন্য widget দেখায়।

6. onTap:
   - row tap করলে callback চালায়।
   - callback null হলে row tap interaction সক্রিয় থাকে না।

7. showCupertinoDialog:
   - Cupertino-style dialog প্রদর্শন করে।
   - Navigator.of(context).pop() dialog বন্ধ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOLISTTILE
================================================================================

📌 মূল কাজ:
CupertinoListTile হলো iOS-style list row widget। Settings, account এবং
preferences screen-এ navigation বা action row তৈরি করতে ব্যবহার হয়।

📌 Content arrangement:
- leading: leading icon/avatar।
- title: প্রধান label; required।
- subtitle: অতিরিক্ত description।
- additionalInfo: trailing-এর আগে supplementary value।
- trailing: chevron, switch বা অন্য trailing widget।

📌 Interaction:
onTap callback দিয়ে row tap action নির্ধারণ করা যায়। callback-এর মধ্যে
navigation, dialog বা অন্য action চালানো যায়।

📌 Visual state:
backgroundColor স্বাভাবিক অবস্থার row background এবং backgroundColorActivated
activated/tap state-এর background নিয়ন্ত্রণ করতে পারে।

📌 গুরুত্বপূর্ণ:
CupertinoListTile নিজে route push করে না। Navigation প্রয়োজন হলে onTap-এর
মধ্যে Navigator বা Router API ব্যবহার করতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOLISTTILE
================================================================================

CupertinoListTile({
  Key? key,
  Widget? leading,
  required Widget title,
  Widget? subtitle,
  Widget? additionalInfo,
  Widget? trailing,
  VoidCallback? onTap,
  Color? backgroundColor,
  Color? backgroundColorActivated,
  EdgeInsetsGeometry padding = ...,
  double leadingSize = ...,
  double leadingToTitle = ...,
})

প্রধান parameters:
- leading: row-এর শুরুতে widget।
- title: প্রধান content; required।
- subtitle: title-এর নিচের অতিরিক্ত content।
- additionalInfo: trailing-এর আগে supplementary content।
- trailing: row-এর শেষের widget।
- onTap: tap callback।
- backgroundColor: normal state background।
- backgroundColorActivated: activated state background।
- padding: row-এর ভিতরের padding।
- leadingSize: leading widget-এর layout size।
- leadingToTitle: leading ও title-এর মধ্যবর্তী spacing।

নোট:
Padding ও spacing-এর default value Flutter SDK version অনুযায়ী পরিবর্তিত
হতে পারে। সম্পূর্ণ signature আপনার installed SDK-এর API reference-এ যাচাই করুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoListTileChevron
   - navigation-style row-এর trailing chevron indicator।

2. CupertinoListSection
   - related CupertinoListTile row-গুলোকে section-এ group করে।

3. CupertinoListSection.insetGrouped
   - inset grouped presentation তৈরি করে।

4. CupertinoButton
   - child ও onPressed দিয়ে Cupertino-style button তৈরি করে।

5. Navigator
   - push/pop দিয়ে route navigation নিয়ন্ত্রণ করে।

6. showCupertinoDialog
   - Cupertino-style dialog প্রদর্শন করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. leading বাদ দিয়ে একটি plain text row তৈরি করুন।

B. subtitle ও additionalInfo আলাদা আলাদা পরিবর্তন করে layout দেখুন।

C. trailing-এ CupertinoListTileChevron এবং CupertinoSwitch ব্যবহার করে
   presentation তুলনা করুন।

D. onTap callback দিয়ে dialog এবং নতুন route খোলার উদাহরণ তৈরি করুন।

E. backgroundColor ও backgroundColorActivated পরিবর্তন করে tap feedback দেখুন।

F. দীর্ঘ title ও subtitle দিয়ে ছোট screen-এ layout পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoListTile: Cupertino-style list row।
- CupertinoListTileChevron: navigation chevron।
- CupertinoListSection: grouped list section।
- CupertinoSwitch: Cupertino-style switch।
- CupertinoButton: Cupertino-style button।
- CupertinoAlertDialog: Cupertino dialog।
- Navigator: route navigation।
- ListView: scrollable list।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. leading icon, title ও subtitle দিয়ে একটি profile row তৈরি করুন।
2. additionalInfo-তে account status দেখান।
3. trailing-এ chevron যোগ করুন।
4. onTap দিয়ে CupertinoAlertDialog খুলুন।
5. onTap দিয়ে আলাদা page-এ navigate করুন।
6. backgroundColorActivated পরিবর্তন করে tap feedback দেখুন।
7. দীর্ঘ title ও subtitle দিয়ে responsive behavior পরীক্ষা করুন।

================================================================================
*/
