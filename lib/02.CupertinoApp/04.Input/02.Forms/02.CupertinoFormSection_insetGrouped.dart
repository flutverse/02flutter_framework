// File: 02.CupertinoFormSection_insetGrouped.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const InsetFormApp());

class InsetFormApp extends StatelessWidget {
  const InsetFormApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: InsetFormPage(),
      );
}

class InsetFormPage extends StatelessWidget {
  const InsetFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Inset Grouped Form'),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            CupertinoFormSection.insetGrouped(
              header: const Text('ACCOUNT SETTINGS'),
              footer: const Text('Review these settings regularly.'),
              children: const [
                CupertinoFormRow(
                  prefix: Text('Account'),
                  child: Text('Verified'),
                ),
                CupertinoFormRow(
                  prefix: Text('Two-step verification'),
                  child: Text('Enabled'),
                ),
                CupertinoFormRow(
                  prefix: Text('Language'),
                  child: Text('English'),
                ),
              ],
            ),
            CupertinoFormSection.insetGrouped(
              header: const Text('CONTACT'),
              children: const [
                CupertinoFormRow(
                  prefix: Text('Email'),
                  child: Text('rafi@example.com'),
                ),
                CupertinoFormRow(
                  prefix: Text('Phone'),
                  child: Text('+880 1700 000000'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoFormSection.insetGrouped ব্যবহার করে account ও contact-এর জন্য দুটি
inset grouped section তৈরি করা হয়েছে। প্রতিটি section-এর row আলাদা করে সাজানো।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. insetGrouped হলো CupertinoFormSection-এর named constructor।
2. header section-এর উপরে heading দেখায়।
3. footer section-এর নিচে অতিরিক্ত তথ্য দেখায়।
4. children-এ একাধিক CupertinoFormRow দেওয়া হয়েছে।
5. ListView একাধিক section-কে scrollable করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INSET GROUPED FORM SECTION
================================================================================
CupertinoFormSection.insetGrouped iOS Settings-এর মতো inset এবং grouped
appearance-সহ form section তৈরি করে। সাধারণ CupertinoFormSection-এর তুলনায়
এটি section-কে চারপাশে inset করে উপস্থাপন করে। এটি form-এর visual grouping;
নিজে validation বা input state পরিচালনা করে না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoFormSection.insetGrouped:
- header: Widget?; section heading।
- footer: Widget?; section footer।
- margin: EdgeInsetsGeometry; section-এর বাইরের spacing।
- backgroundColor: Color?; section background।
- decoration: BoxDecoration?; custom decoration।
- clipBehavior: Clip; content clipping behavior।
- children: List<Widget>; section content।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoFormSection: সাধারণ grouped form section।
- CupertinoFormRow: label ও child-কে এক row-তে সাজায়।
- CupertinoTextFormFieldRow: validation-সহ Cupertino text input row।
- CupertinoSwitch: boolean setting।
- ListView: একাধিক section scroll করায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- সাধারণ CupertinoFormSection ও insetGrouped পাশাপাশি তুলনা করুন।
- section-এর margin পরিবর্তন করুন।
- দীর্ঘ footer দিয়ে wrapping পরীক্ষা করুন।
- একই section-এ text, switch ও text form field যোগ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoFormSection
- CupertinoFormRow
- CupertinoTextFormFieldRow
- CupertinoSwitch
- CupertinoPageScaffold
- ListView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি Privacy section যোগ করুন।
2. header ও footer পরিবর্তন করুন।
3. margin কমিয়ে এবং বাড়িয়ে ফলাফল তুলনা করুন।
4. একটি CupertinoSwitch row যোগ করুন।
================================================================================
*/