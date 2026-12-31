// File: 04.CupertinoListTile_notched.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const NotchedTileApp());

class NotchedTileApp extends StatelessWidget {
  const NotchedTileApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: NotchedTilePage(),
  );
}

class NotchedTilePage extends StatelessWidget {
  const NotchedTilePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Notched List Tile'),
    ),
    child: SafeArea(
      child: ListView(
        children: [
          CupertinoListSection.insetGrouped(
            header: const Text('NOTES'),
            children: [
              CupertinoListTile.notched(
                leading: const Icon(
                  CupertinoIcons.folder_fill,
                  color: CupertinoColors.systemTeal,
                ),
                title: const Text('Project Notes'),
                subtitle: const Text('Ideas and saved references'),
                trailing: const CupertinoListTileChevron(),
                onTap: () {
                  showCupertinoDialog<void>(
                    context: context,
                    builder: (context) => CupertinoAlertDialog(
                      title: const Text('Project Notes'),
                      content: const Text('Notched list tile selected.'),
                      actions: [
                        CupertinoDialogAction(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const CupertinoListTile.notched(
                leading: Icon(
                  CupertinoIcons.archivebox_fill,
                  color: CupertinoColors.systemOrange,
                ),
                title: Text('Archived Notes'),
                subtitle: Text('Previously saved items'),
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

CupertinoListTile.notched constructor দিয়ে notched leading presentation-এর
দুটি row তৈরি করা হয়েছে। প্রথম row-তে onTap callback দিয়ে Cupertino dialog
খোলা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoListTile.notched:
   - CupertinoListTile-এর notched visual variant।
   - leading content-এর চারপাশে notched presentation তৈরি করে।

2. leading:
   - icon বা অন্য widget row-এর শুরুতে দেখায়।

3. title ও subtitle:
   - title প্রধান তথ্য দেখায়।
   - subtitle অতিরিক্ত description দেখায়।

4. trailing:
   - row-এর শেষে chevron বা অন্য widget দেখায়।

5. onTap:
   - row tap হলে callback চালায়।
   - callback null হলে row tap action দেওয়া থাকে না।

6. CupertinoListSection.insetGrouped:
   - related row-গুলোকে inset grouped section-এ সাজায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOLISTTILE.NOTCHED
================================================================================

📌 মূল কাজ:
CupertinoListTile.notched হলো CupertinoListTile-এর একটি named constructor,
যা বিশেষ notched leading visual treatment-সহ list row তৈরি করে।

📌 কখন ব্যবহার করবেন:
- Notes বা folder-এর মতো leading icon-সহ list row।
- iOS-style grouped list-এ visual distinction দরকার হলে।
- standard CupertinoListTile-এর পরিবর্তে notched appearance চাইলে।

📌 Content:
- leading: icon/avatar বা অন্য leading widget।
- title: আবশ্যিক প্রধান content।
- subtitle: ঐচ্ছিক supporting text।
- additionalInfo: ঐচ্ছিক supplementary information।
- trailing: ঐচ্ছিক trailing widget।
- onTap: ঐচ্ছিক interaction callback।

📌 গুরুত্বপূর্ণ:
notched constructor row-এর visual presentation বদলায়; এটি নিজে navigation
বা dialog চালায় না। Action-এর জন্য onTap callback ব্যবহার করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOLISTTILE.NOTCHED
================================================================================

Named constructor:
CupertinoListTile.notched({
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
- subtitle: title-এর নিচের supporting content।
- additionalInfo: trailing-এর আগে supplementary content।
- trailing: row-এর শেষে widget।
- onTap: tap callback।
- backgroundColor: normal state background।
- backgroundColorActivated: activated state background।
- padding: row-এর internal padding।
- leadingSize: leading widget-এর layout size।
- leadingToTitle: leading ও title-এর মাঝের spacing।

নোট:
Named constructor-এর parameter ও default value আপনার Flutter SDK version-এর
API documentation দিয়ে যাচাই করুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoListTile
   - standard Cupertino list row constructor।

2. CupertinoListTile.notched
   - notched leading appearance-সহ list row constructor।

3. CupertinoListTileChevron
   - navigation row-এর trailing chevron।

4. CupertinoListSection.insetGrouped
   - inset grouped list section তৈরি করে।

5. CupertinoAlertDialog
   - Cupertino-style alert dialog।

6. Navigator
   - dialog বা route pop/push করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. একই content standard CupertinoListTile এবং notched constructor-এ ব্যবহার
   করে visual difference তুলনা করুন।

B. leading icon ও color পরিবর্তন করুন।

C. subtitle এবং additionalInfo যোগ করে content hierarchy পরীক্ষা করুন।

D. trailing-এ chevron ও অন্য widget ব্যবহার করে দেখুন।

E. onTap callback দিয়ে dialog বা route navigation যোগ করুন।

F. দীর্ঘ title ও subtitle দিয়ে narrow screen-এ layout পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoListTile: standard Cupertino list row।
- CupertinoListTile.notched: notched list row।
- CupertinoListTileChevron: navigation chevron।
- CupertinoListSection: grouped list section।
- CupertinoAlertDialog: Cupertino alert dialog।
- CupertinoPageScaffold: Cupertino page layout।
- ListView: scrollable list।
- Navigator: route navigation।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. দুটি CupertinoListTile.notched row তৈরি করুন।
2. leading icon, title ও subtitle পরিবর্তন করুন।
3. additionalInfo এবং trailing যোগ করুন।
4. standard ও notched constructor-এর appearance তুলনা করুন।
5. onTap দিয়ে CupertinoAlertDialog খুলুন।
6. backgroundColor ও backgroundColorActivated পরিবর্তন করুন।
7. ছোট screen-এ long text-এর layout পরীক্ষা করুন।

================================================================================
*/
