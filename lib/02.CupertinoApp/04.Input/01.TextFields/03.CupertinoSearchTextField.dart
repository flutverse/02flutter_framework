// File: 03.CupertinoSearchTextField.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const SearchFieldApp());

class SearchFieldApp extends StatelessWidget {
  const SearchFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: SearchFieldPage(),
    );
  }
}

class SearchFieldPage extends StatefulWidget {
  const SearchFieldPage({super.key});

  @override
  State<SearchFieldPage> createState() => _SearchFieldPageState();
}

class _SearchFieldPageState extends State<SearchFieldPage> {
  late final TextEditingController _controller;
  String _query = 'flutter';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _controller.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Search Field'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CupertinoSearchTextField(
                controller: _controller,
                placeholder: 'Search topics',
                itemColor: CupertinoColors.systemTeal,
                cursorColor: CupertinoColors.systemTeal,
                onChanged: (value) => setState(() => _query = value),
                onSubmitted: (value) => setState(() => _query = value),
                onSuffixTap: _clearSearch,
              ),
              const SizedBox(height: 20),
              Text(
                _query.isEmpty ? 'Enter a search term' : 'Searching for: $_query',
                textAlign: TextAlign.center,
              ),
            ],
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
CupertinoSearchTextField দিয়ে iOS-style search input তৈরি করা হয়েছে। Text
পরিবর্তন বা submit করলে নিচে query দেখায়। Clear suffix চাপলে controller-এর
text মুছে যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoSearchTextField হলো search-এর জন্য প্রস্তুত Cupertino input widget।
2. controller initial query সেট করে এবং text state ধরে রাখে।
3. onChanged প্রতিটি text পরিবর্তনে query update করে।
4. onSubmitted keyboard-এর search action submit হলে চলে।
5. onSuffixTap clear suffix action-এর callback।
6. controller initState-এ তৈরি এবং dispose-এ release করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSEARCHTEXTFIELD
================================================================================
CupertinoSearchTextField একটি Cupertino-style search box। এতে search icon,
clear suffix এবং search-oriented visual treatment built-in থাকে। সাধারণ
CupertinoTextField-এর মতো input configuration করা যায়, তবে search-specific
icon, item color এবং suffix action-এর জন্য অতিরিক্ত parameter রয়েছে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- controller: TextEditingController?; search text নিয়ন্ত্রণ করে।
- placeholder: String?; empty field-এর hint।
- placeholderStyle: TextStyle?; placeholder-এর style।
- style: TextStyle?; entered text-এর style।
- backgroundColor: Color?; search field background।
- borderRadius: BorderRadius?; field corner radius।
- padding: EdgeInsetsGeometry; internal padding।
- itemColor: Color; search ও clear icon-এর color।
- itemSize: double; icon size।
- prefixIcon: Widget; leading search icon।
- suffixIcon: Widget; trailing clear icon।
- prefixInsets / suffixInsets: EdgeInsetsGeometry; icon-এর চারপাশের inset।
- suffixMode: OverlayVisibilityMode; suffix visibility।
- keyboardType: TextInputType; keyboard type।
- autofocus: bool; প্রথমে focus নেবে কি না।
- enabled: bool?; field enabled কি না।
- cursorColor: Color?; cursor color।
- onChanged: ValueChanged<String>?; text পরিবর্তনের callback।
- onSubmitted: ValueChanged<String>?; search submit callback।
- onSuffixTap: VoidCallback?; suffix icon tap callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextEditingController: search text ও selection নিয়ন্ত্রণ করে।
- OverlayVisibilityMode: suffix visibility নির্ধারণ করে।
- CupertinoTextField: general-purpose Cupertino input।
- TextInputAction.search: keyboard-এ search action দেখায়।
- FocusNode: keyboard focus নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- placeholder ও backgroundColor পরিবর্তন করুন।
- itemColor এবং itemSize দিয়ে icon style পরিবর্তন করুন।
- onSuffixTap-এ custom clear behavior লিখুন।
- autofocus true করে initial focus পরীক্ষা করুন।
- বাস্তব search-এর ক্ষেত্রে debounce ও asynchronous result handling যোগ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSearchTextField
- CupertinoTextField
- TextEditingController
- FocusNode
- OverlayVisibilityMode
- TextInputAction
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. placeholder-কে 'Search medicines' করুন।
2. suffix tap করলে query clear করুন।
3. submit করলে একটি CupertinoAlertDialog দেখান।
4. controller-এর initial value পরিবর্তন করুন।
5. search result না থাকলে empty-state message দেখান।
================================================================================
*/