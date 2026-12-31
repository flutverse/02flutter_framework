// File: 04.RangeSlider.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const RangeSliderApp());
class RangeSliderApp extends StatelessWidget {
  const RangeSliderApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: RangeSliderPage());
}
class RangeSliderPage extends StatefulWidget {
  const RangeSliderPage({super.key});
  @override
  State<RangeSliderPage> createState() => _RangeSliderPageState();
}
class _RangeSliderPageState extends State<RangeSliderPage> {
  RangeValues _range = const RangeValues(20, 75);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('RangeSlider')),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Range: ${_range.start.round()} – ${_range.end.round()}'),
        RangeSlider(
          values: _range,
          min: 0,
          max: 100,
          divisions: 20,
          labels: RangeLabels(
            _range.start.round().toString(),
            _range.end.round().toString(),
          ),
          onChanged: (values) => setState(() => _range = values),
        ),
      ]),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
RangeSlider দিয়ে 0 থেকে 100-এর মধ্যে একটি lower ও upper value নির্বাচন করা
হয়েছে। দুই thumb drag করলে RangeValues state update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RangeValues.start lower bound।
2. RangeValues.end upper bound।
3. values current selected range।
4. min ও max overall allowed range।
5. divisions discrete interval তৈরি করে।
6. labels দুই thumb-এর label নির্ধারণ করে।
7. onChanged নতুন RangeValues ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – RANGESLIDER
================================================================================
RangeSlider হলো Material Design range selection control। এটি একই numeric
scale-এর মধ্যে lower ও upper value নির্বাচন করতে দেয়। values-এর start অবশ্যই
end-এর সমান বা ছোট হতে হবে এবং দুটিই min/max সীমার মধ্যে থাকতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- values: RangeValues; current range।
- onChanged: ValueChanged<RangeValues>?; range change callback।
- min: double; minimum allowed value।
- max: double; maximum allowed value।
- divisions: int?; discrete divisions।
- labels: RangeLabels?; start/end thumb labels।
- activeColor: Color?; active range color।
- inactiveColor: Color?; inactive track color।
- onChangeStart: ValueChanged<RangeValues>?; drag start callback।
- onChangeEnd: ValueChanged<RangeValues>?; drag end callback।
- semanticFormatterCallback: SemanticFormatterCallback?; accessibility text।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- RangeValues: start/end value object।
- RangeLabels: lower/upper label object।
- Slider: single-value selection।
- SliderThemeData: slider visual configuration।
- ValueChanged<RangeValues>: callback type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- divisions null করে continuous range পরীক্ষা করুন।
- start ও end label customize করুন।
- minimum ও maximum thumb separation পরীক্ষা করুন।
- price range filter UI তৈরি করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- RangeSlider
- RangeValues
- RangeLabels
- Slider
- SliderTheme
- SliderThemeData
- ValueChanged<RangeValues>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Price range 500 থেকে 5000 করুন।
2. দুই thumb-এর selected value Text-এ দেখান।
3. divisions 10 করুন।
4. selected range দিয়ে filter condition তৈরি করুন।
================================================================================
*/