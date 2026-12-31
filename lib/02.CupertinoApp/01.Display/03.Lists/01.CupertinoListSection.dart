// File: 01.CupertinoListSection.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoListApp());

class CupertinoListApp extends StatelessWidget {
  const CupertinoListApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    home: CupertinoListPage(),
  );
}

class CupertinoListPage extends StatelessWidget {
  const CupertinoListPage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Account Settings'),
    ),
    child: SafeArea(
      child: ListView(
        children: [
          CupertinoListSection(
            header: const Text('ACCOUNT'),
            footer: const Text('Manage your personal account settings.'),
            hasLeading: true,
            separatorColor: CupertinoColors.separator,
            children: const [
              CupertinoListTile(
                leading: Icon(CupertinoIcons.person_fill),
                title: Text('Profile'),
                trailing: CupertinoListTileChevron(),
              ),
              CupertinoListTile(
                leading: Icon(CupertinoIcons.lock_fill),
                title: Text('Privacy'),
                trailing: CupertinoListTileChevron(),
              ),
            ],
          ),
          CupertinoListSection(
            header: const Text('PREFERENCES'),
            children: const [
              CupertinoListTile(
                leading: Icon(CupertinoIcons.bell_fill),
                title: Text('Notifications'),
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

CupertinoListSection দিয়ে iOS Settings-এর মতো grouped list তৈরি করা হয়।
একটি section-এর header, footer এবং children হিসেবে CupertinoListTile দেওয়া
যায়। একাধিক section দেখানোর জন্য ListView ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CupertinoApp:
   - Cupertino application-এর root widget।

2. CupertinoPageScaffold:
   - navigation bar ও page content-এর iOS-style layout দেয়।

3. ListView:
   - একাধিক section vertical scroll করতে দেয়।
   - content screen-এর উচ্চতা ছাড়িয়ে গেলে scroll করা যায়।

4. CupertinoListSection:
   - সম্পর্কিত list row-গুলোকে একটি visual group-এ সাজায়।
   - header ও footer section-এর পরিচয় এবং সহায়ক তথ্য দেখায়।
   - children-এ row widget গ্রহণ করে।

5. CupertinoListTile:
   - একটি list row তৈরি করে।
   - leading, title ও trailing দিয়ে row content সাজানো হয়।

6. CupertinoListTileChevron:
   - navigation-ধর্মী row-এর trailing chevron দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOLISTSECTION
================================================================================

📌 মূল কাজ:
CupertinoListSection হলো iOS Settings-এর মতো grouped list section তৈরির
widget। এটি নিজে সাধারণত একাধিক row-এর grouping, section spacing এবং divider
এর presentation নিয়ন্ত্রণ করে।

📌 প্রধান বৈশিষ্ট্য:
- header: section-এর আগে heading widget।
- footer: section-এর পরে explanatory widget।
- children: section-এর row widget-এর list।
- separatorColor: row divider-এর color।
- hasLeading: row-এর leading content আছে কি না, divider alignment-এ প্রভাব ফেলে।

📌 Layout:
একাধিক CupertinoListSection scrollable page-এ দেখাতে ListView বা অন্য
scrollable parent ব্যবহার করা যায়। CupertinoListSection-এর children list
একটি section-এর মধ্যে থাকে; পুরো page-এর scrolling আলাদাভাবে parent করে।

📌 Constructor variants:
- CupertinoListSection(...): standard grouped section।
- CupertinoListSection.insetGrouped(...): inset grouped presentation।

📌 গুরুত্বপূর্ণ:
CupertinoListSection কোনো interactive list item নয়। Row-তে tap action দরকার
হলে CupertinoListTile-এর onTap বা উপযুক্ত interactive child ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOLISTSECTION
================================================================================

CupertinoListSection({
  Key? key,
  Widget? header,
  Widget? footer,
  required List<Widget> children,
  Color? backgroundColor,
  Color? separatorColor,
  bool hasLeading = true,
  double additionalDividerMargin = 0.0,
  double dividerMargin = 20.0,
  double topMargin = 8.0,
  double bottomMargin = 8.0,
})

প্রধান properties/parameters:
- header: section-এর header widget।
- footer: section-এর footer widget।
- children: section-এর row widget list; required।
- backgroundColor: section background color।
- separatorColor: divider color।
- hasLeading: leading content অনুযায়ী divider alignment।
- additionalDividerMargin: divider-এর অতিরিক্ত margin।
- dividerMargin: divider-এর horizontal margin।
- topMargin: section-এর উপরের margin।
- bottomMargin: section-এর নিচের margin।

নোট:
Constructor-এর সম্পূর্ণ signature এবং default value Flutter SDK version
অনুযায়ী যাচাই করুন। insetGrouped constructor-এর নিজস্ব parameter-ও রয়েছে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoListSection.insetGrouped
   - inset grouped appearance তৈরি করে।
   - header, footer ও children-এর মতো section content গ্রহণ করে।

2. CupertinoListTile
   - leading: row-এর leading widget।
   - title: প্রধান row content; required।
   - subtitle: অতিরিক্ত row description।
   - additionalInfo: trailing-এর আগে অতিরিক্ত তথ্য।
   - trailing: row-এর trailing widget।
   - onTap: row tap callback।

3. CupertinoListTileChevron
   - navigation row-এর trailing chevron indicator।

4. ListView
   - children: scrollable child widget list।
   - builder: প্রয়োজন অনুযায়ী child lazily তৈরি করার constructor।

5. CupertinoPageScaffold
   - navigationBar: page navigation bar।
   - child: page content।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. header ও footer বাদ দিয়ে section তৈরি করুন।

B. separatorColor এবং dividerMargin পরিবর্তন করে divider-এর অবস্থান পর্যবেক্ষণ
   করুন।

C. hasLeading true/false করে leading icon থাকা ও না থাকার row-এ divider
   alignment তুলনা করুন।

D. CupertinoListSection.insetGrouped ব্যবহার করে standard section-এর সঙ্গে
   visual difference দেখুন।

E. অনেকগুলো section যোগ করে ListView-এর scrolling পরীক্ষা করুন।

F. CupertinoListTile-এর onTap callback যোগ করে row-কে interactive করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoListSection: grouped list section।
- CupertinoListTile: Cupertino list row।
- CupertinoListTileChevron: navigation chevron।
- CupertinoPageScaffold: Cupertino page layout।
- CupertinoNavigationBar: page navigation bar।
- ListView: scrollable list layout।
- SafeArea: system intrusions থেকে content রক্ষা করে।

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Account ও Preferences নামে দুটি section তৈরি করুন।
2. একটি section-এ header এবং footer যোগ করুন।
3. leading icon সহ ও ছাড়া row তৈরি করে divider alignment তুলনা করুন।
4. separatorColor ও dividerMargin পরিবর্তন করুন।
5. CupertinoListSection.insetGrouped দিয়ে একই content দেখান।
6. CupertinoListTile-এ onTap যোগ করে একটি action চালান।
7. অনেকগুলো section যোগ করে scrolling পরীক্ষা করুন।

================================================================================
*/
