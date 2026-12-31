// File: 03.Slider.dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialSliderApp());
class MaterialSliderApp extends StatelessWidget {
  const MaterialSliderApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: MaterialSliderPage());
}
class MaterialSliderPage extends StatefulWidget {
  const MaterialSliderPage({super.key});
  @override
  State<MaterialSliderPage> createState() => _MaterialSliderPageState();
}
class _MaterialSliderPageState extends State<MaterialSliderPage> {
  double _value = 0.6;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Slider')),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('Value: ' + (_value * 100).round().toString() + '%'),
        Slider(
          value: _value,
          min: 0,
          max: 1,
          divisions: 10,
          label: (_value * 100).round().toString() + '%',
          activeColor: Colors.teal,
          onChanged: (value) => setState(() => _value = value),
        ),
      ]),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Slider দিয়ে 0 থেকে 1-এর মধ্যে numeric value নির্বাচন করা হয়েছে। divisions 10
হওয়ায় value discrete step-এ পরিবর্তিত হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value বর্তমান double value।
2. min ও max value range নির্ধারণ করে।
3. divisions null না হলে discrete interval তৈরি হয়।
4. label active thumb-এর কাছে value label দেখায়।
5. onChanged নতুন value দেয়।
6. setState() selected value update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIDER
================================================================================
Slider হলো Material Design numeric selection control। এটি continuous value
selection বা divisions ব্যবহার করে discrete step selection করতে পারে।
value সবসময় min ও max-এর মধ্যে থাকতে হবে। এটি controlled widget; parent state
value সংরক্ষণ করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: double; current value।
- onChanged: ValueChanged<double>?; value callback।
- min: double; minimum value।
- max: double; maximum value।
- divisions: int?; discrete divisions count।
- label: String?; active thumb label।
- activeColor: Color?; active track/thumb color।
- inactiveColor: Color?; inactive track color।
- secondaryTrackValue: double?; secondary progress position।
- secondaryActiveColor: Color?; secondary track color।
- onChangeStart: ValueChanged<double>?; drag start callback।
- onChangeEnd: ValueChanged<double>?; drag end callback।
- semanticFormatterCallback: SemanticFormatterCallback?; accessibility value text।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- RangeSlider: দুইটি value-এর range নির্বাচন।
- SliderThemeData: slider visual configuration।
- ValueChanged<double>: value callback।
- FocusNode: focus management।
- setState(): UI update।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- divisions null করে continuous slider পরীক্ষা করুন।
- min 10 ও max 100 করে range পরিবর্তন করুন।
- secondaryTrackValue দিয়ে secondary progress দেখান।
- semanticFormatterCallback দিয়ে accessible label দিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Slider
- RangeSlider
- SliderThemeData
- SliderTheme
- ValueChanged<double>
- FocusNode
- StatefulWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Volume slider তৈরি করুন।
2. min 0 ও max 100 করুন।
3. divisions 5 করে discrete value দেখান।
4. onChangeStart/onChangeEnd দিয়ে drag status দেখান।
================================================================================
*/