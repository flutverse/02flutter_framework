// File: 02.CupertinoListSection_inset.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const InsetListApp());

class InsetListApp extends StatelessWidget {
  const InsetListApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: InsetListPage(),
  );
}

class InsetListPage extends StatelessWidget {
  const InsetListPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Preferences'),
    ),
    child: SafeArea(
      child: ListView(
        children: [
          CupertinoListSection.insetGrouped(
            header: const Text('PREFERENCES'),
            footer: const Text('Choose how the app behaves.'),
            hasLeading: false,
            backgroundColor: CupertinoColors.systemGroupedBackground,
            children: const [
              CupertinoListTile(
                title: Text('Notifications'),
                trailing: CupertinoListTileChevron(),
              ),
              CupertinoListTile(
                title: Text('Appearance'),
                trailing: CupertinoListTileChevron(),
              ),
            ],
          ),
          CupertinoListSection.insetGrouped(
            header: const Text('SUPPORT'),
            children: const [
              CupertinoListTile(
                title: Text('Help and Support'),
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

CupertinoListSection.insetGrouped constructor দিয়ে inset এবং rounded grouped
list section তৈরি করা হয়েছে। একাধিক section ListView-এর মধ্যে রাখা হয়েছে,
যাতে content বেশি হলে page scroll করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoApp:
   - Cupertino application-এর root widget।

2. CupertinoPageScaffold:
   - navigation bar ও page content-এর iOS-style layout দেয়।

3. ListView:
   - section-গুলোকে vertical scrollable content হিসেবে সাজায়।

4. CupertinoListSection.insetGrouped:
   - inset grouped presentation-এ list row সাজায়।
   - header ও footer section-এর context দেয়।
   - children-এ CupertinoListTile-এর মতো row widget নেয়।

5. hasLeading:
   - row-তে leading widget থাকার বিষয়টি divider alignment-এ প্রভাব ফেলে।
   - leading না থাকলে false দিয়ে পরীক্ষা করা যায়।

6. backgroundColor:
   - section-এর surrounding grouped background নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INSET GROUPED LIST SECTION
================================================================================

📌 মূল কাজ:
CupertinoListSection.insetGrouped iOS-এর inset grouped list appearance তৈরি
করে। এটি standard CupertinoListSection-এর তুলনায় পাশে inset এবং rounded
grouped presentation দেয়।

📌 কোথায় ব্যবহার হয়:
- Settings-এর category group।
- Preferences ও account options।
- ছোট ছোট সম্পর্কিত navigation row-এর group।

📌 Layout:
- একাধিক section থাকলে ListView-এর মতো scrollable parent ব্যবহার করুন।
- section-এর children হলো row widget; page-level scrolling section-এর দায়িত্ব নয়।
- screen width অনুযায়ী inset ও available width পরিবর্তিত হতে পারে।

📌 গুরুত্বপূর্ণ পার্থক্য:
- CupertinoListSection(...): standard section style।
- CupertinoListSection.insetGrouped(...): inset grouped style।
দুটি constructor-এর visual presentation আলাদা; প্রয়োজন অনুযায়ী নির্বাচন করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOLISTSECTION.INSETGROUPED
================================================================================

Constructor:
CupertinoListSection.insetGrouped({
  Key? key,
  Widget? header,
  Widget? footer,
  required List<Widget> children,
  Color? backgroundColor,
  Color? separatorColor,
  bool hasLeading = true,
  double additionalDividerMargin = 0.0,
  double dividerMargin = 20.0,
})

প্রধান parameters:
- header: section-এর heading widget।
- footer: section-এর নিচের supporting widget।
- children: section-এর row widget list; required।
- backgroundColor: section background।
- separatorColor: row divider-এর color।
- hasLeading: divider-এর leading alignment সংক্রান্ত setting।
- additionalDividerMargin: divider-এর অতিরিক্ত margin।
- dividerMargin: divider-এর horizontal margin।

নোট:
Flutter SDK version অনুযায়ী constructor signature ও default value যাচাই করুন।
যে parameter আপনার SDK-তে উপলভ্য নয়, সেটি ব্যবহার করবেন না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoListSection
   - standard grouped list section constructor।
   - insetGrouped: inset grouped section constructor।

2. CupertinoListTile
   - leading: row-এর leading widget।
   - title: প্রধান row content।
   - subtitle: অতিরিক্ত description।
   - additionalInfo: trailing-এর আগে অতিরিক্ত তথ্য।
   - trailing: row-এর trailing widget।
   - onTap: row tap callback।

3. CupertinoListTileChevron
   - navigation row-এর chevron indicator।

4. ListView
   - children: scrollable widget list।
   - builder: lazily তৈরি list child-এর constructor।

5. CupertinoPageScaffold
   - navigationBar: page navigation bar।
   - child: page content।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. একই children দিয়ে standard ও insetGrouped section পাশাপাশি/আলাদা page-এ
   তুলনা করুন।

B. header ও footer-এর text পরিবর্তন করে section hierarchy পর্যবেক্ষণ করুন।

C. hasLeading true এবং false করে divider alignment তুলনা করুন।

D. separatorColor ও dividerMargin পরিবর্তন করে divider presentation দেখুন।

E. একাধিক insetGrouped section যোগ করে scroll behavior পরীক্ষা করুন।

F. CupertinoListTile-এর onTap callback দিয়ে row navigation বা action যোগ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoListSection: standard ও inset grouped section।
- CupertinoListTile: Cupertino list row।
- CupertinoListTileChevron: navigation chevron।
- CupertinoPageScaffold: Cupertino page layout।
- CupertinoNavigationBar: navigation bar।
- ListView: scrollable list layout।
- SafeArea: system intrusions থেকে content রক্ষা করে।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Preferences ও Support নামে দুটি insetGrouped section তৈরি করুন।
2. একটি section-এ header এবং footer যোগ করুন।
3. hasLeading true/false করে divider alignment পরীক্ষা করুন।
4. standard এবং insetGrouped presentation তুলনা করুন।
5. separatorColor ও dividerMargin পরিবর্তন করুন।
6. CupertinoListTile-এ onTap callback যোগ করুন।
7. অনেকগুলো section দিয়ে scroll behavior পরীক্ষা করুন।

================================================================================
*/
