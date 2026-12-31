import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const FormSectionApp());

class FormSectionApp extends StatelessWidget {
  const FormSectionApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: FormSectionPage(),
      );
}

class FormSectionPage extends StatefulWidget {
  const FormSectionPage({super.key});

  @override
  State<FormSectionPage> createState() => _FormSectionPageState();
}

class _FormSectionPageState extends State<FormSectionPage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Form Section'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            CupertinoFormSection(
              header: const Text('PROFILE'),
              footer: const Text('Your profile information is visible to you.'),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: const [
                CupertinoFormRow(
                  prefix: Text('Name'),
                  child: Text('Rafi Karim'),
                ),
                CupertinoFormRow(
                  prefix: Text('Email'),
                  child: Text('rafi@example.com'),
                ),
                CupertinoFormRow(
                  prefix: Text('Department'),
                  child: Text('Laboratory'),
                ),
              ],
            ),
            CupertinoFormSection(
              header: const Text('PREFERENCES'),
              children: [
                CupertinoFormRow(
                  prefix: const Text('Notifications'),
                  child: CupertinoSwitch(
                    value: _notificationsEnabled,
                    onChanged: (value) {
                      setState(() => _notificationsEnabled = value);
                    },
                  ),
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
CupertinoFormSection ব্যবহার করে profile ও preferences আলাদা section-এ সাজানো
হয়েছে। প্রতিটি section-এর children হিসেবে CupertinoFormRow ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoFormSection একাধিক form row-কে একটি visual group-এ রাখে।
2. header section-এর উপরে label দেখায়।
3. footer section-এর নিচে সহায়ক লেখা দেখায়।
4. margin section-এর বাইরের spacing নির্ধারণ করে।
5. children-এ CupertinoFormRow বা উপযুক্ত form widget দেওয়া হয়।
6. ListView একাধিক section-কে scrollable করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOFORMSECTION
================================================================================
CupertinoFormSection হলো iOS-style form grouping widget। এটি form field-গুলোকে
একটি section-এ সাজায় এবং optional header/footer দিয়ে section-এর উদ্দেশ্য
বোঝায়। সাধারণ ও insetGrouped—দুটি named constructor রয়েছে; insetGrouped
constructor আলাদা inset grouped appearance দেয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoFormSection:
- CupertinoFormSection({header, footer, margin, backgroundColor, decoration,
  clipBehavior, children}): সাধারণ section constructor।
- CupertinoFormSection.insetGrouped({header, footer, margin, backgroundColor,
  decoration, clipBehavior, children}): inset grouped section constructor।
- header: Widget?; section heading।
- footer: Widget?; section-এর নিচের explanatory content।
- margin: EdgeInsetsGeometry; section-এর বাইরের spacing।
- backgroundColor: Color?; section background।
- decoration: BoxDecoration?; custom background decoration।
- clipBehavior: Clip; section content clipping।
- children: List<Widget>; section-এর row/widget list।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoFormRow: label ও child-কে form row-তে সাজায়।
- CupertinoTextFormFieldRow: Cupertino form layout-এ text form field।
- CupertinoTextField: standalone text input।
- CupertinoSwitch: boolean setting input।
- ListView: একাধিক section scroll করায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- একই data insetGrouped constructor দিয়ে দেখুন।
- header ও footer-এর text style পরিবর্তন করুন।
- backgroundColor এবং decoration-এর পার্থক্য পরীক্ষা করুন।
- section-এর children-এ CupertinoFormRow ব্যবহার করে consistent alignment রাখুন।
- দীর্ঘ form-কে একাধিক logical section-এ ভাগ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoFormSection
- CupertinoFormRow
- CupertinoTextFormFieldRow
- CupertinoTextField
- CupertinoSwitch
- CupertinoPageScaffold
- ListView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি Address section যোগ করুন।
2. FormSection-কে insetGrouped constructor-এ পরিবর্তন করুন।
3. footer-এর text পরিবর্তন করুন।
4. একটি CupertinoTextFormFieldRow যোগ করুন।
5. একাধিক section-সহ scrollable profile form তৈরি করুন।
================================================================================
*/