// File: 02.CupertinoTextField_borderless.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const BorderlessFieldApp());

class BorderlessFieldApp extends StatelessWidget {
  const BorderlessFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: BorderlessFieldPage(),
    );
  }
}

class BorderlessFieldPage extends StatefulWidget {
  const BorderlessFieldPage({super.key});

  @override
  State<BorderlessFieldPage> createState() => _BorderlessFieldPageState();
}

class _BorderlessFieldPageState extends State<BorderlessFieldPage> {
  late final TextEditingController _controller;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Borderless Text Field'),
      ),
      child: SafeArea(
        child: Center(
          child: Container(
            width: 330,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: CupertinoColors.secondarySystemGroupedBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CupertinoTextField.borderless(
                  controller: _controller,
                  placeholder: 'Search notes...',
                  prefix: const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(CupertinoIcons.search),
                  ),
                  suffix: CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: _controller.clear,
                    child: const Icon(CupertinoIcons.clear_circled_solid),
                  ),
                  suffixMode: OverlayVisibilityMode.editing,
                  textInputAction: TextInputAction.search,
                  onChanged: (value) => setState(() => _query = value),
                  onSubmitted: (value) => setState(() => _query = value),
                ),
                const SizedBox(height: 12),
                Text('Search query: $_query'),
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
CupertinoTextField.borderless দিয়ে border ছাড়া text field তৈরি করা হয়েছে।
Field-টি একটি decorated container-এর মধ্যে রাখা হয়েছে। Search icon prefix এবং
clear action suffix হিসেবে কাজ করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoTextField.borderless constructor borderless field তৈরি করে।
2. Container-এর decoration বাইরের background ও rounded corner দেয়।
3. prefix-এর মধ্যে search icon দেখানো হয়েছে।
4. suffix button controller.clear() দিয়ে text মুছে দেয়।
5. suffixMode editing অবস্থায় suffix দেখায়।
6. controller StatefulWidget-এ তৈরি এবং dispose-এ release করা হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTEXTFIELD.BORDERLESS
================================================================================
CupertinoTextField.borderless হলো CupertinoTextField-এর named constructor।
এটি default border decoration ছাড়া field তৈরি করে। Field-এর চারপাশে custom
background, border বা padding প্রয়োজন হলে parent Container/DecoratedBox দিয়ে
সেটি নির্ধারণ করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- controller: TextEditingController?; text state নিয়ন্ত্রণ করে।
- placeholder: String?; empty field-এর hint।
- placeholderStyle: TextStyle?; placeholder style।
- prefix: Widget?; input-এর আগে widget।
- prefixMode: OverlayVisibilityMode; prefix visibility।
- suffix: Widget?; input-এর পরে widget।
- suffixMode: OverlayVisibilityMode; suffix visibility।
- padding: EdgeInsetsGeometry; internal padding।
- keyboardType: TextInputType; keyboard type।
- textInputAction: TextInputAction?; keyboard action।
- onChanged: ValueChanged<String>?; text change callback।
- onSubmitted: ValueChanged<String>?; submit callback।
- decoration: BoxDecoration?; field-এর decoration।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTextField: standard Cupertino text input।
- TextEditingController.clear(): field-এর text মুছে দেয়।
- OverlayVisibilityMode: overlay widget-এর visibility নিয়ন্ত্রণ করে।
- CupertinoButton: Cupertino-style action button।
- Container: borderless field-এর outer decoration তৈরি করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- parent Container-এর background ও border পরিবর্তন করুন।
- prefixMode ও suffixMode-এর বিভিন্ন value পরীক্ষা করুন।
- suffix button-এর বদলে custom clear icon ব্যবহার করুন।
- borderless field-কে standard CupertinoTextField-এর সঙ্গে তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTextField
- TextEditingController
- CupertinoButton
- OverlayVisibilityMode
- Container
- BoxDecoration
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. field-এ email keyboard যুক্ত করুন।
2. prefix icon পরিবর্তন করুন।
3. suffix button দিয়ে text clear করুন।
4. outer container-এর border যোগ করে design তুলনা করুন।
5. controller lifecycle নিজে implement করুন।
================================================================================
*/