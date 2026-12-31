// File: 02.CupertinoSlider.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const SliderApp());
class SliderApp extends StatelessWidget {
  const SliderApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SliderPage());
}
class SliderPage extends StatefulWidget {
  const SliderPage({super.key});
  @override
  State<SliderPage> createState() => _SliderPageState();
}
class _SliderPageState extends State<SliderPage> {
  double _volume = 0.6;
  String _status = 'Drag the slider';
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Cupertino Slider')),
    child: SafeArea(child: Center(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Volume: ' + (_volume * 100).round().toString() + '%'),
        const SizedBox(height: 16),
        CupertinoSlider(
          value: _volume, min: 0, max: 1, divisions: 10,
          activeColor: CupertinoColors.systemTeal,
          onChangeStart: (_) => setState(() => _status = 'Adjusting volume...'),
          onChanged: (value) => setState(() => _volume = value),
          onChangeEnd: (_) => setState(() => _status = 'Volume updated'),
        ),
        const SizedBox(height: 8), Text(_status),
      ]),
    ))),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoSlider দিয়ে volume 0 থেকে 1-এর মধ্যে নির্বাচন করা হয়েছে। Drag করলে
percentage ও drag status update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value slider-এর বর্তমান double value।
2. min ও max value-এর সীমা নির্ধারণ করে।
3. divisions null না হলে slider discrete step-এ চলে।
4. onChanged drag চলাকালে নতুন value দেয়।
5. onChangeStart ও onChangeEnd drag-এর শুরু ও শেষ জানায়।
6. setState() value ও status UI-তে update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSLIDER
================================================================================
CupertinoSlider হলো iOS-style continuous বা discrete value selection control।
এটি controlled widget: parent value দেয় এবং onChanged নতুন value জানায়।
value অবশ্যই min ও max-এর মধ্যে থাকতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: double; বর্তমান slider value, required।
- onChanged: ValueChanged<double>?; value পরিবর্তনের callback।
- min: double; minimum value।
- max: double; maximum value।
- divisions: int?; discrete interval-এর সংখ্যা।
- activeColor: Color?; active track color।
- thumbColor: Color; thumb color।
- onChangeStart: ValueChanged<double>?; drag শুরু callback।
- onChangeEnd: ValueChanged<double>?; drag শেষ callback।
- autofocus: bool; initial focus request।
- focusNode: FocusNode?; keyboard focus control।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ValueChanged<double>: নতুন slider value গ্রহণ করে।
- Slider: Material-style counterpart।
- FocusNode: focus management।
- setState(): state update করে।
- RangeValues ও RangeSlider: range-এর দুই প্রান্ত নির্বাচন করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- min ও max 0 থেকে 100 করে percentage ব্যবহার করুন।
- divisions null করে continuous slider পরীক্ষা করুন।
- divisions 5 ও 20 দিয়ে step difference দেখুন।
- onChangeStart ও onChangeEnd দিয়ে drag lifecycle পর্যবেক্ষণ করুন।
- value সবসময় min ও max-এর মধ্যে রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSlider
- Slider
- FocusNode
- ValueChanged<double>
- RangeSlider
- RangeValues
- StatefulWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Brightness control তৈরি করুন।
2. Slider-এর range 10 থেকে 50 করুন।
3. divisions 8 করে পরীক্ষা করুন।
4. selected value integer হিসেবে দেখান।
5. drag শেষে confirmation message দেখান।
================================================================================
*/