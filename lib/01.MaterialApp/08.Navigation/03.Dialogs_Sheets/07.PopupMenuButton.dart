import 'package:material_ui/material_ui.dart';

void main() => runApp(const PopupMenuLessonApp());

class PopupMenuLessonApp extends StatelessWidget {
  const PopupMenuLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const PopupMenuHomePage(),
      );
}

class PopupMenuHomePage extends StatefulWidget {
  const PopupMenuHomePage({super.key});

  @override
  State<PopupMenuHomePage> createState() => _PopupMenuHomePageState();
}

class _PopupMenuHomePageState extends State<PopupMenuHomePage> {
  String _selection = 'No action selected';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PopupMenuButton')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_selection),
              const SizedBox(height: 16),
              PopupMenuButton<String>(
                tooltip: 'Open actions',
                icon: const Icon(Icons.more_vert),
                onSelected: (value) => setState(() => _selection = value),
                onCanceled: () => setState(() => _selection = 'Menu cancelled'),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'Edit selected',
                    child: ListTile(
                      leading: Icon(Icons.edit),
                      title: Text('Edit'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'Delete selected',
                    child: ListTile(
                      leading: Icon(Icons.delete_outline),
                      title: Text('Delete'),
                    ),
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
PopupMenuButton<String> anchored popup menu দেখায়। Item select করলে onSelected
callback value পায়; menu dismiss করলে onCanceled চলে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. itemBuilder menu entries তৈরি করে।
2. PopupMenuItem<T>.value selected result নির্ধারণ করে।
3. onSelected selected value receive করে।
4. onCanceled user item select না করে menu dismiss করলে চলে।
5. icon button-এর visual trigger নির্ধারণ করে।
6. PopupMenuButton নিজেই popup route open/close manage করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – POPUPMENUBUTTON
================================================================================
PopupMenuButton একটি anchored menu trigger। এটি press করলে PopupMenuEntry list
দেখায় এবং selected item-এর value onSelected callback-এ পাঠায়। Overflow actions,
context-like short action list ও toolbar menu-তে ব্যবহার হয়।

একটি মাত্র child অথবা icon দেওয়া যায়; দুটো একসঙ্গে দেওয়া যাবে না। Material 3 app-এ
নতুন menu design-এর জন্য MenuAnchor preferred alternative।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
PopupMenuButton<T>({
  Key? key,
  required PopupMenuItemBuilder<T> itemBuilder,
  T? initialValue,
  VoidCallback? onOpened,
  PopupMenuItemSelected<T>? onSelected,
  PopupMenuCanceled? onCanceled,
  String? tooltip,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  EdgeInsetsGeometry padding = const EdgeInsets.all(8.0),
  EdgeInsetsGeometry? menuPadding,
  Widget? child,
  BorderRadius? borderRadius,
  double? splashRadius,
  Widget? icon,
  double? iconSize,
  Offset offset = Offset.zero,
  bool enabled = true,
  ShapeBorder? shape,
  Color? color,
  Color? iconColor,
  bool? enableFeedback,
  BoxConstraints? constraints,
  PopupMenuPosition? position,
  Clip clipBehavior = Clip.none,
  bool useRootNavigator = false,
  AnimationStyle? popUpAnimationStyle,
  RouteSettings? routeSettings,
  ButtonStyle? style,
  bool? requestFocus,
})

Important parameters:
- itemBuilder: PopupMenuItemBuilder<T>; menu entry list তৈরি করে।
- initialValue: T?; open হলে matching item highlight করে।
- onOpened: menu open হলে callback।
- onSelected: selected T value callback।
- onCanceled: selection ছাড়া dismiss হলে callback।
- child অথবা icon: trigger widget; দুটো একসঙ্গে দেওয়া যাবে না।
- offset/position: menu anchor placement।
- constraints/menuPadding: menu size ও padding।
- useRootNavigator: root/nearest Navigator নির্বাচন।
- popUpAnimationStyle: popup open/close animation configure করে।
- requestFocus: menu open হলে focus request করবে কি না।

PopupMenuButtonState<T>.showButtonMenu() → void
- GlobalKey-এর currentState দিয়ে programmatically menu open করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PopupMenuItem<T>: selectable menu entry।
- PopupMenuEntry<T>: menu entry base class।
- PopupMenuDivider: menu separator।
- CheckedPopupMenuItem<T>: checkmark সহ menu entry।
- showMenu<T>(): নির্দিষ্ট RelativeRect/positionBuilder-এ menu দেখায়।
- MenuAnchor: Material 3 anchored menu API।
- MenuItemButton: MenuAnchor-এর menu action item।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- initialValue দিয়ে selected item highlight করো।
- onOpened/onCanceled callback log করো।
- offset ও PopupMenuPosition পরিবর্তন করো।
- showMenu() দিয়ে manually positioned menu তৈরি করো।
- Material 3 MenuAnchor-এর সঙ্গে API compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- PopupMenuButton<T>
- PopupMenuButtonState<T>
- PopupMenuItem<T>
- PopupMenuEntry<T>
- PopupMenuDivider
- CheckedPopupMenuItem<T>
- PopupMenuThemeData
- MenuAnchor

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Edit/Delete/Share menu তৈরি করো।
2. onSelected-এ selected action দেখাও।
3. onCanceled callback পরীক্ষা করো।
4. PopupMenuButton ও MenuAnchor compare করো।
================================================================================
*/
