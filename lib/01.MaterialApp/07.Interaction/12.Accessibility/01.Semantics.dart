// File: 01.Semantics.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Semantics Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Semantics(
          button: true,
          label: 'Accessible action',
          hint: 'Double tap to activate',
          onTap: () => debugPrint('Accessible action activated'),
          child: const Icon(Icons.accessibility, size: 64),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে Semantics API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- Semantics widget accessibility tree-তে widget-এর অর্থ, role, state, value ও actions প্রকাশ করে। Screen reader ব্যবহারকারীদের জন্য custom widget-কে বোধগম্য করতে এটি গুরুত্বপূর্ণ।
- Callback trigger করে device/platform behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – SEMANTICS
================================================================================
Semantics widget accessibility tree-তে widget-এর অর্থ, role, state, value ও actions প্রকাশ করে। Screen reader ব্যবহারকারীদের জন্য custom widget-কে বোধগম্য করতে এটি গুরুত্বপূর্ণ।

গুরুত্বপূর্ণ:
- Haptic ও system feedback platform/device অনুযায়ী ভিন্ন হতে পারে।
- Accessibility semantics শুধু visual label নয়; role, state ও action-ও সঠিকভাবে প্রকাশ করুন।
- RawGestureDetector low-level API; recognizer factory ও lifecycle সম্পর্কে ধারণা থাকা প্রয়োজন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Semantics({
  Key? key, Widget? child, bool? container,
  bool explicitChildNodes = false, bool? excludeSemantics,
  bool? enabled, bool? checked, bool? selected, bool? button,
  bool? link, bool? header, bool? textField, bool? readOnly,
  bool? focusable, bool? focused, bool? liveRegion,
  String? label, String? value, String? hint,
  VoidCallback? onTap, VoidCallback? onLongPress,
  ...
})

প্রধান API:
- label: element-এর accessible নাম/বর্ণনা।
- hint: action-এর ফল সম্পর্কে অতিরিক্ত নির্দেশনা।
- button/link/header/textField: semantic role নির্দেশ করে।
- enabled/selected/checked/focused: semantic state প্রকাশ করে।
- onTap/onLongPress: accessibility action callback।
- container/explicitChildNodes/excludeSemantics: semantics subtree grouping ও child semantics control করে।
- value: বর্তমান semantic value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- SemanticsProperties: semantics configuration data।
- SemanticsSortKey: accessibility traversal order নির্ধারণে সাহায্য করে।
- MergeSemantics: descendant semantics একত্র করে।
- ExcludeSemantics: descendant semantics বাদ দেয়।
- SemanticsService: accessibility announcement পাঠায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Supported device-এ callback trigger করে feedback পরীক্ষা করুন।
2. Accessibility Scanner/Screen Reader দিয়ে semantic label ও action পরীক্ষা করুন।
3. RawGestureDetector-এর বদলে GestureDetector যথেষ্ট কি না বিবেচনা করুন।
4. Platform behavior অনুপস্থিত হলে graceful fallback রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Semantics
- BuildContext
- GestureDetector
- Semantics
- HapticFeedback
- GestureRecognizer

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এর interaction-এ feedback যোগ করুন।
2. Screen reader-এ accessible description পরীক্ষা করুন।
3. একই behavior high-level ও low-level API দিয়ে তুলনা করুন।
4. বাস্তব application-এর একটি ছোট accessible interaction তৈরি করুন।
================================================================================
*/
