
# ==============================================================================

# 🚀 Flutter Syllabus Structure Generator (Single .dart File per Topic)

# ==============================================================================

$tree = @'
├── 00.Fundamentals/
│   ├── 00.Basic_Structure/
│   │   ├── 01.Entry_Point.dart
│   │   └── 02.Child_&_Children_Widget.dart
│   ├── 01.Widget_Structure/
│   │   ├── 01.Class_&_StatelessWidget.dart
│   │   └── 02.State_&_StatefulWidget.dart
│   └── 02.App_Structure/
│       ├── 01.WidgetsApp.dart
│       ├── 02.MaterialApp.dart
│       ├── 03.CupertinoApp.dart
│       └── 04.AdaptiveApp.dart
│
├── 01.MatApp/
│   ├── 01.Disp/
│   │   ├── 01.Text/
│   │   │   ├── 01.NormalText/
│   │   │   ├── 02.RichText_Span/
│   │   │   ├── 03.SelectableText/
│   │   │   └── 04.DefaultTextStyle/
│   │   ├── 02.Icons/
│   │   │   ├── 01.Icon/
│   │   │   ├── 02.IconTheme/
│   │   │   └── 03.ImageIcon/
│   │   ├── 03.Images/
│   │   │   ├── 01.Image_Types/
│   │   │   ├── 02.FadeInImage/
│   │   │   ├── 03.RawImage/
│   │   │   └── 04.CachedNetworkImg/
│   │   ├── 04.Brand/
│   │   │   ├── 01.FlutterLogo/
│   │   │   ├── 02.CircleAvatar/
│   │   │   └── 03.Placeholder/
│   │   ├── 05.Tiles_Cards/
│   │   │   ├── 01.Tooltip/
│   │   │   ├── 02.Badge/
│   │   │   ├── 03.Card/
│   │   │   ├── 04.ListTile/
│   │   │   ├── 05.GridTile/
│   │   │   ├── 06.ExpansionTile/
│   │   │   ├── 07.AboutListTile/
│   │   │   └── 08.LicensePage/
│   │   ├── 06.Separators/
│   │   │   ├── 01.Divider/
│   │   │   └── 02.VerticalDivider/
│   │   ├── 07.Chips/
│   │   │   ├── 01.Chip/
│   │   │   ├── 02.ActionChip/
│   │   │   ├── 03.ChoiceChip/
│   │   │   ├── 04.FilterChip/
│   │   │   └── 05.InputChip/
│   │   ├── 08.Progress/
│   │   │   ├── 01.CircularIndicator/
│   │   │   ├── 02.LinearIndicator/
│   │   │   └── 03.RefreshIndicator/
│   │   └── 09.Media/
│   │       ├── 01.AudioPlayer/
│   │       ├── 02.VideoPlayer/
│   │       └── 03.Video_Wrappers/
│   │
│   ├── 02.Layout/
│   │   ├── 01.Foundation/
│   │   │   └── 01.Container/
│   │   ├── 02.Linear/
│   │   │   ├── 01.Row/
│   │   │   ├── 02.Column/
│   │   │   ├── 03.Flex/
│   │   │   ├── 04.MainVsCrossAxis/
│   │   │   ├── 05.MainAxisAlignment/
│   │   │   ├── 06.CrossAxisAlignment/
│   │   │   ├── 07.MainAxisSize/
│   │   │   ├── 08.TextDirection/
│   │   │   ├── 09.VerticalDirection/
│   │   │   ├── 10.Expanded/
│   │   │   ├── 11.Flexible/
│   │   │   └── 12.Spacer/
│   │   ├── 03.Overlay/
│   │   │   ├── 01.Stack/
│   │   │   ├── 02.Positioned/
│   │   │   ├── 03.IndexedStack/
│   │   │   ├── 04.Align_Stack/
│   │   │   └── 05.Overflow_Behavior/
│   │   ├── 04.Flow/
│   │   │   ├── 01.Wrap/
│   │   │   └── 02.Flow/
│   │   ├── 05.Table/
│   │   │   ├── 01.Table/
│   │   │   └── 02.TableRow/
│   │   ├── 06.Scroll/
│   │   │   ├── 01.SingleChildScrollView/
│   │   │   ├── 02.ListView/
│   │   │   ├── 03.ListView_builder/
│   │   │   ├── 04.ListView_separated/
│   │   │   ├── 05.ListView_custom/
│   │   │   ├── 06.ListTile_Scroll/
│   │   │   ├── 07.ShrinkWrap/
│   │   │   ├── 08.ScrollDirection/
│   │   │   ├── 09.GridView/
│   │   │   ├── 10.GridView_builder/
│   │   │   ├── 11.GridView_count/
│   │   │   ├── 12.GridView_extent/
│   │   │   ├── 13.GridView_custom/
│   │   │   ├── 14.Grid_Delegates/
│   │   │   ├── 15.Grid_Properties/
│   │   │   ├── 16.PageView/
│   │   │   ├── 17.PageView_builder/
│   │   │   ├── 18.PageController/
│   │   │   └── 19.onPageChanged/
│   │   ├── 07.Tabs/
│   │   │   ├── 01.Tab/
│   │   │   ├── 02.TabBar/
│   │   │   ├── 03.TabBarView/
│   │   │   ├── 04.DefaultTabController/
│   │   │   └── 05.TabController/
│   │   ├── 08.Adv_Scroll/
│   │   │   ├── 01.CustomScrollView/
│   │   │   ├── 02.NestedScrollView/
│   │   │   ├── 03.InteractiveViewer/
│   │   │   ├── 04.Scrollbar/
│   │   │   ├── 05.RefreshIndicator/
│   │   │   └── 06.DraggableScrollSheet/
│   │   ├── 09.Slivers/
│   │   │   ├── 01.Sliver_Fundamentals/
│   │   │   ├── 02.SliverToBoxAdapter/
│   │   │   ├── 03.SliverList/
│   │   │   ├── 04.SliverFixedExtentList/
│   │   │   ├── 05.SliverProtoExtentList/
│   │   │   ├── 06.SliverGrid/
│   │   │   ├── 07.SliverPadding/
│   │   │   ├── 08.SliverFillRemaining/
│   │   │   ├── 09.SliverFillViewport/
│   │   │   ├── 10.SliverAppBar/
│   │   │   ├── 11.SliverPersistHeader/
│   │   │   └── 12.Sliver_Deep_Revision/
│   │   ├── 10.Responsive/
│   │   │   ├── 01.MediaQuery/
│   │   │   ├── 02.LayoutBuilder/
│   │   │   ├── 03.OrientationBuilder/
│   │   │   ├── 04.Platform_Detect/
│   │   │   ├── 05.kIsWeb/
│   │   │   ├── 06.defaultTargetPlat/
│   │   │   └── 07.Theme_platform/
│   │   ├── 11.Page_Structure/
│   │   │   ├── 01.AppBar/
│   │   │   ├── 02.Drawer/
│   │   │   ├── 03.NavDrawer/
│   │   │   ├── 04.BottomNav/
│   │   │   ├── 05.NavBar/
│   │   │   ├── 06.NavRail/
│   │   │   ├── 07.BottomSheet/
│   │   │   └── 08.FAB/
│   │   └── 12.Helpers/
│   │       ├── 01.Margin/
│   │       ├── 02.Spacer/
│   │       ├── 03.Padding/
│   │       ├── 04.EdgeInsets/
│   │       ├── 05.EdgeInsetsDirectional/
│   │       ├── 06.EdgeInsetsGeometry/
│   │       ├── 07.Center/
│   │       ├── 08.Align/
│   │       ├── 09.Alignment/
│   │       ├── 10.AlignmentDirectional/
│   │       ├── 11.FractionalOffset/
│   │       ├── 12.AlignmentGeometry/
│   │       ├── 13.SizedBox/
│   │       ├── 14.FittedBox/
│   │       ├── 15.FractionallySizedBox/
│   │       ├── 16.AspectRatio/
│   │       ├── 17.ConstrainedBox/
│   │       ├── 18.Visibility/
│   │       ├── 19.Offstage/
│   │       ├── 20.IgnorePointer/
│   │       ├── 21.BoxConstraints/
│   │       ├── 22.UnconstrainedBox/
│   │       ├── 23.LimitedBox/
│   │       ├── 24.OverflowBox/
│   │       ├── 25.SizedOverflowBox/
│   │       ├── 26.IntrinsicHeight/
│   │       ├── 27.IntrinsicWidth/
│   │       ├── 28.Directionality/
│   │       ├── 29.TextDirection/
│   │       ├── 30.VerticalDirection/
│   │       ├── 31.SafeArea/
│   │       ├── 32.Screen_Problem_Solve/
│   │       ├── 33.Placeholder/
│   │       └── 34.Baseline/
│   │
│   ├── 03.Style/
│   │   ├── 01.Colors/
│   │   │   ├── 01.Color_Intro/
│   │   │   ├── 02.Colors_Class/
│   │   │   ├── 03.Color_Constructors/
│   │   │   ├── 04.Material_Colors/
│   │   │   ├── 05.MaterialAccentColor/
│   │   │   └── 06.ColorScheme/
│   │   ├── 02.Text/
│   │   │   ├── 01.TextStyle/
│   │   │   ├── 02.FontWeight/
│   │   │   ├── 03.FontStyle/
│   │   │   ├── 04.TextDecoration/
│   │   │   ├── 05.TextDecorStyle/
│   │   │   ├── 06.TextOverflow/
│   │   │   └── 07.StrutStyle/
│   │   ├── 03.Box_Decor/
│   │   │   ├── 01.Decoration/
│   │   │   ├── 02.BoxDecoration/
│   │   │   ├── 03.ShapeDecoration/
│   │   │   └── 04.DecorationImage/
│   │   ├── 04.Borders/
│   │   │   ├── 01.Border/
│   │   │   ├── 02.BorderSide/
│   │   │   ├── 03.BorderRadius/
│   │   │   ├── 04.BorderRadiusDir/
│   │   │   ├── 05.Radius/
│   │   │   ├── 06.RoundedRectBorder/
│   │   │   ├── 07.CircleBorder/
│   │   │   ├── 08.StadiumBorder/
│   │   │   ├── 09.BeveledRectBorder/
│   │   │   └── 10.ContinuousRectBorder/
│   │   ├── 05.Shadows/
│   │   │   ├── 01.Shadow/
│   │   │   └── 02.BoxShadow/
│   │   ├── 06.Gradients/
│   │   │   ├── 01.Gradient/
│   │   │   ├── 02.LinearGradient/
│   │   │   ├── 03.RadialGradient/
│   │   │   └── 04.SweepGradient/
│   │   ├── 07.Shapes/
│   │   │   ├── 01.BoxShape/
│   │   │   ├── 02.ShapeBorder/
│   │   │   ├── 03.OutlinedBorder/
│   │   │   └── 04.NotchedShape/
│   │   ├── 08.Render_Tree/
│   │   │   ├── 01.Widget_Tree/
│   │   │   ├── 02.Element_Tree/
│   │   │   ├── 03.Render_Tree/
│   │   │   └── 04.Pipeline_Phases/
│   │   ├── 09.Render_Object/
│   │   │   ├── 01.RenderObject/
│   │   │   ├── 02.RenderBox/
│   │   │   ├── 03.RenderSliver/
│   │   │   ├── 04.RenderObjWidget/
│   │   │   ├── 05.SingleChildROW/
│   │   │   ├── 06.MultiChildROW/
│   │   │   └── 07.LeafROW/
│   │   ├── 10.Custom_Draw/
│   │   │   ├── 01.CustomPaint/
│   │   │   ├── 02.CustomPainter/
│   │   │   ├── 03.Canvas/
│   │   │   ├── 04.Paint/
│   │   │   ├── 05.Path/
│   │   │   ├── 06.PathMetric/
│   │   │   ├── 07.PictureRecorder/
│   │   │   └── 08.Vertices/
│   │   ├── 11.Opt/
│   │   │   ├── 01.RepaintBoundary/
│   │   │   ├── 02.ShouldRepaint/
│   │   │   ├── 03.Layer_Tree/
│   │   │   ├── 04.Raster_Cache/
│   │   │   └── 05.Perf_Overlay/
│   │   ├── 12.Clipping/
│   │   │   ├── 01.ClipRect/
│   │   │   ├── 02.ClipRRect/
│   │   │   ├── 03.ClipOval/
│   │   │   └── 04.ClipPath/
│   │   ├── 13.Shaders/
│   │   │   ├── 01.ShaderMask/
│   │   │   ├── 02.ImageFilter/
│   │   │   ├── 03.ColorFilter/
│   │   │   ├── 04.BackdropFilter/
│   │   │   └── 05.FragmentShader/
│   │   ├── 14.Adv_Render/
│   │   │   ├── 01.Hit_Testing/
│   │   │   ├── 02.Compositing/
│   │   │   ├── 03.Layer_Mgmt/
│   │   │   ├── 04.Rasterization/
│   │   │   └── 05.Frame_Pipeline/
│   │   ├── 15.Effects/
│   │   │   ├── 01.Opacity/
│   │   │   ├── 02.BackdropFilter/
│   │   │   ├── 03.ImageFiltered/
│   │   │   ├── 04.ColorFiltered/
│   │   │   └── 05.PhysicalModel/
│   │   ├── 16.Mat_Effects/
│   │   │   ├── 01.Material/
│   │   │   ├── 02.Ink/
│   │   │   ├── 03.InkWell/
│   │   │   └── 04.InkResponse/
│   │   └── 17.Transforms/
│   │       ├── 01.Transform/
│   │       ├── 02.Matrix4/
│   │       ├── 03.Transform_scale/
│   │       ├── 04.Transform_translate/
│   │       └── 05.Transform_flip/
│   │
│   ├── 04.Theme/
│   │   ├── 01.Theme/
│   │   ├── 02.ThemeData/
│   │   ├── 03.ColorScheme/
│   │   ├── 04.TextTheme/
│   │   ├── 05.IconThemeData/
│   │   ├── 06.AppBarTheme/
│   │   ├── 07.CardTheme/
│   │   ├── 08.ChipThemeData/
│   │   ├── 09.DividerThemeData/
│   │   ├── 10.InputDecorTheme/
│   │   ├── 11.ElevatedBtnTheme/
│   │   ├── 12.TextBtnTheme/
│   │   ├── 13.OutlinedBtnTheme/
│   │   ├── 14.FABThemeData/
│   │   ├── 15.M3_Dynamic_Color/
│   │   └── 16.Dark_Light_Switch/
│   │
│   ├── 05.Input/
│   │   ├── 01.Text_Input/
│   │   │   ├── 01.TextField/
│   │   │   ├── 02.TextFormField/
│   │   │   ├── 03.EditableText/
│   │   │   ├── 04.CupertinoTextField/
│   │   │   ├── 05.Autocomplete/
│   │   │   ├── 06.RawAutocomplete/
│   │   │   └── 07.InputChip/
│   │   ├── 02.Forms/
│   │   │   ├── 01.Form/
│   │   │   ├── 02.FormField/
│   │   │   ├── 03.Controller_Layer/
│   │   │   ├── 04.Validation_Layer/
│   │   │   ├── 05.Submission_Handler/
│   │   │   ├── 06.Validation_Result/
│   │   │   └── 07.Structured_Data/
│   │   ├── 03.Search/
│   │   │   ├── 01.SearchBar/
│   │   │   ├── 02.SearchAnchor/
│   │   │   └── 03.SearchDelegate/
│   │   ├── 04.Choice/
│   │   │   ├── 01.Checkbox/
│   │   │   ├── 02.Radio/
│   │   │   ├── 03.Switch/
│   │   │   └── 04.SegmentedButton/
│   │   ├── 05.DateTime/
│   │   │   ├── 01.DatePicker/
│   │   │   ├── 02.TimePicker/
│   │   │   └── 03.DateRangePicker/
│   │   ├── 06.Files/
│   │   │   ├── 01.FilePicker/
│   │   │   └── 02.Path_Provider/
│   │   ├── 07.Media/
│   │   │   ├── 01.ImagePicker/
│   │   │   └── 02.CameraPreview/
│   │   ├── 08.Color/
│   │   │   └── 01.ColorPicker/
│   │   ├── 09.Signature/
│   │   │   └── 01.Sign_Canvas/
│   │   ├── 10.Barcode/
│   │   │   ├── 01.MobileScanner/
│   │   │   └── 02.QRImageView/
│   │   ├── 11.Location/
│   │   │   ├── 01.LocationService/
│   │   │   └── 02.Geolocator/
│   │   ├── 12.Voice/
│   │   │   ├── 01.SpeechToText/
│   │   │   └── 02.AudioRecorder/
│   │   ├── 13.Sensors/
│   │   │   └── 01.SensorsPlus/
│   │   ├── 14.Biometric/
│   │   │   └── 01.LocalAuth/
│   │   ├── 15.Clipboard/
│   │   │   └── 01.ClipboardData/
│   │   └── 16.Peripherals/
│   │       ├── 01.HardwareKeyboard/
│   │       └── 02.PointerDevices/
│   │
│   ├── 06.Select/
│   │   ├── 01.Checkbox/
│   │   │   ├── 01.Checkbox/
│   │   │   └── 02.CheckboxListTile/
│   │   ├── 02.Toggle/
│   │   │   ├── 01.Radio/
│   │   │   ├── 02.Switch/
│   │   │   ├── 03.Slider/
│   │   │   ├── 04.RangeSlider/
│   │   │   └── 05.SegmentedBtn/
│   │   ├── 03.Dropdown/
│   │   │   ├── 01.DropdownMenu/
│   │   │   ├── 02.DatePicker/
│   │   │   └── 03.TimePicker/
│   │   └── 04.Text_Select/
│   │       ├── 01.SelectionArea/
│   │       ├── 02.SelectableText/
│   │       ├── 03.TextSelectionToolbar/
│   │       └── 04.SelectionContainer/
│   │
│   ├── 07.Interaction/
│   │   ├── 01.Buttons/
│   │   │   ├── 01.ElevatedButton/
│   │   │   ├── 02.FilledButton/
│   │   │   ├── 03.FilledButton_tonal/
│   │   │   ├── 04.OutlinedButton/
│   │   │   ├── 05.TextButton/
│   │   │   ├── 06.IconButton/
│   │   │   ├── 07.FAB/
│   │   │   ├── 08.BackButton/
│   │   │   ├── 09.CloseButton/
│   │   │   └── 10.ButtonStyle_From/
│   │   ├── 02.Gestures/
│   │   │   ├── 01.GestureDetector/
│   │   │   ├── 02.InkWell/
│   │   │   ├── 03.InkResponse/
│   │   │   ├── 04.Listener/
│   │   │   ├── 05.MouseRegion/
│   │   │   ├── 06.AbsorbPointer/
│   │   │   └── 07.IgnorePointer/
│   │   ├── 03.Pointer/
│   │   │   ├── 01.PointerDownEvent/
│   │   │   ├── 02.PointerMoveEvent/
│   │   │   └── 03.PointerUpEvent/
│   │   ├── 04.Keyboard/
│   │   │   ├── 01.RawKeyboardListener/
│   │   │   └── 02.HardwareKeyboard/
│   │   ├── 05.Focus/
│   │   │   ├── 01.Focus/
│   │   │   ├── 02.FocusNode/
│   │   │   ├── 03.FocusScope/
│   │   │   ├── 04.FocusTraversalGroup/
│   │   │   ├── 05.KeyboardListener/
│   │   │   ├── 06.Shortcuts/
│   │   │   ├── 07.Actions/
│   │   │   └── 08.Intent/
│   │   ├── 06.Drag_Drop/
│   │   │   ├── 01.Draggable/
│   │   │   ├── 02.LongPressDraggable/
│   │   │   ├── 03.DragTarget/
│   │   │   ├── 04.Dismissible/
│   │   │   └── 05.DropdownButton/
│   │   ├── 07.Chips/
│   │   │   ├── 01.FilterChip_Events/
│   │   │   └── 02.InputChip_Deletion/
│   │   ├── 08.Scroll/
│   │   │   ├── 01.ScrollNotification/
│   │   │   └── 02.ScrollController/
│   │   ├── 09.Navigation/
│   │   │   └── 01.PopScope/
│   │   ├── 10.Feedback/
│   │   │   ├── 01.HapticFeedback/
│   │   │   └── 02.Feedback_Wrap/
│   │   ├── 11.Accessibility/
│   │   │   └── 01.Semantics/
│   │   ├── 12.Overlays/
│   │   │   └── 01.OverlayEntry/
│   │   └── 13.Advanced/
│   │       └── 01.GestureRecognizer/
│   │
│   └── 08.Nav/
│       ├── 01.Nav_1/
│       │   ├── 01.Navigator/
│       │   ├── 02.Route/
│       │   ├── 03.Navigator_State/
│       │   ├── 04.Navigator_push/
│       │   ├── 05.Navigator_pop/
│       │   ├── 06.Navigator_pushReplace/
│       │   ├── 07.Navigator_pushRemoveUntil/
│       │   ├── 08.Navigator_popUntil/
│       │   ├── 09.Navigator_canPop/
│       │   ├── 10.MaterialPageRoute/
│       │   ├── 11.CupertinoPageRoute/
│       │   ├── 12.PageRouteBuilder/
│       │   ├── 13.ModalRoute/
│       │   ├── 14.PopupRoute/
│       │   └── 15.LocationHistoryRoute/
│       ├── 02.Named_Routes/
│       │   ├── 01.routes_map/
│       │   ├── 02.initialRoute/
│       │   ├── 03.RouteSettings/
│       │   ├── 04.Navigator_pushNamed/
│       │   ├── 05.Navigator_popPushNamed/
│       │   ├── 06.onGenerateRoute/
│       │   └── 07.onUnknownRoute/
│       ├── 03.Dialogs_Sheets/
│       │   ├── 01.showDialog/
│       │   ├── 02.AlertDialog/
│       │   ├── 03.SimpleDialog/
│       │   ├── 04.showGeneralDialog/
│       │   ├── 05.ModalBottomSheet/
│       │   ├── 06.BottomSheet/
│       │   ├── 07.PopupMenuButton/
│       │   └── 08.Route_Overlays/
│       ├── 04.Nested_Nav/
│       │   ├── 01.Nested_Navigator/
│       │   ├── 02.Shell_Nav/
│       │   └── 03.Tab_Nav/
│       ├── 05.Nav_2/
│       │   ├── 01.Router_Delegate/
│       │   ├── 02.RouteInfoParser/
│       │   └── 03.Router_DeepLinks/
│       └── 06.GoRouter/
│           ├── 01.GoRoute_Setup/
│           ├── 02.Shell_Redirect_State/
│           ├── 03.DeepLink_WebURL/
│           └── 04.Typed_Code_Gen/
│
├── 02.CupApp/
│   ├── 01.Disp/
│   │   ├── 01.Text/
│   │   │   ├── 01.CupertinoTextStyles/
│   │   │   └── 02.SF_Pro_SystemFonts/
│   │   ├── 02.Icons/
│   │   │   ├── 01.CupertinoIcons/
│   │   │   └── 02.IconSizes_Colors/
│   │   ├── 03.Lists/
│   │   │   ├── 01.CupertinoListSection/
│   │   │   ├── 02.CupertinoListSection_inset/
│   │   │   ├── 03.CupertinoListTile/
│   │   │   └── 04.CupertinoListTile_notched/
│   │   └── 04.Progress/
│   │       ├── 01.CupertinoActivityIndicator/
│   │       └── 02.ActivityIndicator_partiallyRevealed/
│   │
│   ├── 02.Layout/
│   │   ├── 01.Scaffold/
│   │   │   ├── 01.CupertinoPageScaffold/
│   │   │   └── 02.Page_Background_Decor/
│   │   ├── 02.NavBar/
│   │   │   ├── 01.CupertinoNavigationBar/
│   │   │   ├── 02.Leading_Trailing_Actions/
│   │   │   ├── 03.CupertinoSliverNavBar/
│   │   │   └── 04.LargeTitle_Collapse/
│   │   ├── 03.Tabs/
│   │   │   ├── 01.CupertinoTabScaffold/
│   │   │   ├── 02.CupertinoTabBar/
│   │   │   ├── 03.CupertinoTabView/
│   │   │   └── 04.Independent_Tab_Stacks/
│   │   └── 04.Scroll/
│   │       ├── 01.CupertinoScrollbar/
│   │       ├── 02.BouncingScrollPhysics/
│   │       └── 03.CupertinoSliverRefreshControl/
│   │
│   ├── 03.Theme/
│   │   ├── 01.CupertinoTheme/
│   │   ├── 02.CupertinoThemeData/
│   │   ├── 03.CupertinoColors_Dynamic/
│   │   ├── 04.CupertinoColors_System/
│   │   ├── 05.CupertinoTextThemeData/
│   │   └── 06.iOS_Auto_DarkMode/
│   │
│   ├── 04.Input/
│   │   ├── 01.TextFields/
│   │   │   ├── 01.CupertinoTextField/
│   │   │   ├── 02.CupertinoTextField_borderless/
│   │   │   └── 03.CupertinoSearchTextField/
│   │   └── 02.Forms/
│   │       ├── 01.CupertinoFormSection/
│   │       ├── 02.CupertinoFormSection_insetGrouped/
│   │       ├── 03.CupertinoFormRow/
│   │       └── 04.CupertinoTextFormFieldRow/
│   │
│   ├── 05.Select/
│   │   ├── 01.Toggles/
│   │   │   ├── 01.CupertinoSwitch/
│   │   │   └── 02.CupertinoSlider/
│   │   ├── 02.Segmented/
│   │   │   ├── 01.CupertinoSegmentedControl/
│   │   │   └── 02.CupertinoSlidingSegmentedControl/
│   │   └── 03.Pickers/
│   │       ├── 01.CupertinoPicker/
│   │       ├── 02.CupertinoPicker_builder/
│   │       ├── 03.CupertinoDatePicker_date/
│   │       ├── 04.CupertinoDatePicker_time/
│   │       ├── 05.CupertinoDatePicker_dateAndTime/
│   │       └── 06.CupertinoTimerPicker/
│   │
│   ├── 06.Buttons/
│   │   ├── 01.Buttons/
│   │   │   ├── 01.CupertinoButton/
│   │   │   ├── 02.CupertinoButton_filled/
│   │   │   └── 03.CupertinoButton_tinted/
│   │   └── 02.ContextMenu/
│   │       ├── 01.CupertinoContextMenu/
│   │       └── 02.CupertinoContextMenuAction/
│   │
│   ├── 07.Dialogs/
│   │   ├── 01.Alerts/
│   │   │   ├── 01.showCupertinoDialog/
│   │   │   ├── 02.CupertinoAlertDialog/
│   │   │   └── 03.CupertinoDialogAction/
│   │   ├── 02.ActionSheets/
│   │   │   ├── 01.showCupertinoModalPopup/
│   │   │   ├── 02.CupertinoActionSheet/
│   │   │   └── 03.CupertinoActionSheetAction/
│   │   └── 03.Surfaces/
│   │       └── 01.CupertinoPopupSurface/
│   │
│   └── 08.Nav/
│       ├── 01.Routes/
│       │   ├── 01.CupertinoPageRoute/
│       │   └── 02.iOS_Swipe_Back_Gesture/
│       └── 02.Controllers/
│           ├── 01.CupertinoTabController/
│           └── 02.Nested_CupertinoTabView_Routing/
│
└── 03.AdaptApp/
    ├── 01.Platform_Core/
    │   ├── 01.TargetPlatform_Enum/
    │   ├── 02.Theme_Platform_Context/
    │   ├── 03.kIsWeb_Guard/
    │   ├── 04.IO_Platform_Check/
    │   └── 05.Platform_Override_Debug/
    ├── 02.Adaptive_Widgets/
    │   ├── 01.Switch_adaptive/
    │   ├── 02.Slider_adaptive/
    │   ├── 03.ProgressIndicator_adaptive/
    │   ├── 04.Checkbox_adaptive/
    │   ├── 05.Radio_adaptive/
    │   ├── 06.Icons_adaptive/
    │   └── 07.SwitchListTile_adaptive/
    ├── 03.Overlays/
    │   ├── 01.showAdaptiveDialog/
    │   ├── 02.AdaptiveDialogAction/
    │   ├── 03.Adaptive_ActionSheet_BottomSheet/
    │   ├── 04.Adaptive_DatePicker/
    │   └── 05.Adaptive_ContextMenu/
    ├── 04.Navigation/
    │   ├── 01.Adaptive_Scaffold/
    │   ├── 02.BottomNav_To_NavRail/
    │   ├── 03.NavRail_To_PermanentDrawer/
    │   ├── 04.Material_Cupertino_NavBar/
    │   └── 05.Two_Pane_Master_Detail/
    ├── 05.Screen_Adapters/
    │   ├── 01.Window_Size_Classes/
    │   ├── 02.LayoutBuilder_Breakpoints/
    │   ├── 03.Foldable_DualScreen/
    │   ├── 04.Centering_Constrained_Lists/
    │   └── 05.Dynamic_Grid_Spans/
    ├── 06.Inputs/
    │   ├── 01.Touch_Vs_Mouse_Hover/
    │   ├── 02.Scrollbar_Behavior_Desktop_Mobile/
    │   ├── 03.HardwareKeyboard_Shortcuts/
    │   └── 04.Context_Menu_RightClick/
    
├── reuseble_widget/
│   ├── 01.Button/
│   │   └── 01.Reusable_Button/
│   ├── 02.TextField/
│   │   └── 01.Reusable_TextField/
│   ├── 03.Card/
│   │   └── 01.Reusable_Card/
│   └── 04.Adaptive_Widgets/
│       ├── 01.PlatformWidget_BaseClass/
│       ├── 02.Adaptive_Button_Wrapper/
│       ├── 03.Adaptive_TextField_Wrapper/
│       └── 04.Adaptive_PageRoute_Factory/
'@

Write-Host "🔄 Parsing syllabus tree..." -ForegroundColor Cyan

$lines = $tree -split "`r?`n"
$stack = [System.Collections.Generic.List[string]]::new()
$nodes = [System.Collections.Generic.List[psobject]]::new()

foreach ($line in $lines) {
    if ([string]::IsNullOrWhiteSpace($line) -or $line.Trim() -eq '.') { continue }

    if ($line -match '^(.*?)(?:├── |└── )(.*)$') {
        $prefix = $matches[1]
        $name = $matches[2].Trim()
        $depth = [int]($prefix.Length / 4)

        while ($stack.Count -gt $depth) {
            $stack.RemoveAt($stack.Count - 1)
        }

        $cleanName = $name.TrimEnd('/')
        $stack.Add($cleanName)

        $nodes.Add([PSCustomObject]@{
            Depth = $depth
            Name  = $cleanName
            Stack = @($stack)
        })
    }
}

$createdFiles = 0
$migratedFolders = 0

for ($i = 0; $i -lt $nodes.Count; $i++) {
    $curr = $nodes[$i]
    $isLeaf = $true

    if ($i + 1 -lt $nodes.Count) {
        if ($nodes[$i + 1].Depth -gt $curr.Depth) {
            $isLeaf = $false
        }
    }

    if ($isLeaf) {
        $dirParts = $curr.Stack[0..($curr.Stack.Count - 2)]
        $targetDir = $dirParts -join [System.IO.Path]::DirectorySeparatorChar

        # Ensure filename ends with .dart
        $fileName = $curr.Name
        if (-not $fileName.EndsWith('.dart', [System.StringComparison]::OrdinalIgnoreCase)) {
            $fileName += '.dart'
        }

        $filePath = if ($targetDir) { Join-Path $targetDir $fileName } else { $fileName }

        # Ensure parent folder exists
        if ($targetDir -and -not (Test-Path -LiteralPath $targetDir)) {
            New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        }

        # Check if an old folder exists with the same name (e.g., '01.NormalText/')
        $oldFolderName = if ($curr.Name.EndsWith('.dart')) { $curr.Name.Substring(0, $curr.Name.Length - 5) } else { $curr.Name }
        $oldFolderPath = if ($targetDir) { Join-Path $targetDir $oldFolderName } else { $oldFolderName }

        if (Test-Path -LiteralPath $oldFolderPath -PathType Container) {
            # If the old folder had code files, preserve the code into the new single .dart file
            $sourceCode = Get-ChildItem -LiteralPath $oldFolderPath -Filter "*.dart" |
                Sort-Object { if ($_.Name -match 'Example') { 1 } elseif ($_.Name -match 'Code') { 2 } else { 3 } } |
                Select-Object -First 1

            if ($sourceCode) {
                Copy-Item -LiteralPath $sourceCode.FullName -Destination $filePath -Force
                Write-Host "📦 Migrated code: $($sourceCode.Name) ➔ $filePath" -ForegroundColor Green
            }

            # Safely remove the old redundant folder
            Remove-Item -LiteralPath $oldFolderPath -Recurse -Force
            $migratedFolders++
        }

        # Create new .dart file if it doesn't already exist
        if (-not (Test-Path -LiteralPath $filePath)) {
            New-Item -ItemType File -Path $filePath -Force | Out-Null
            $createdFiles++
        }
    }
}

Write-Host "`n🎉 সফলভাবে সম্পন্ন হয়েছে!" -ForegroundColor Green
Write-Host "📁 নতুন ফাইল তৈরি হয়েছে: $createdFiles টি" -ForegroundColor Cyan
if ($migratedFolders -gt 0) {
    Write-Host "🗑️ পুরানো ফোল্ডার কনভার্ট ও ক্লিন করা হয়েছে: $migratedFolders টি" -ForegroundColor Yellow
}
