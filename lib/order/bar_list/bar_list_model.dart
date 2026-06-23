import '/dialog_component/orderempty/orderempty_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'bar_list_widget.dart' show BarListWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class BarListModel extends FlutterFlowModel<BarListWidget> {
  ///  Local state fields for this page.

  bool order = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel1;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel2;

  @override
  void initState(BuildContext context) {
    orderemptyModel1 = createModel(context, () => OrderemptyModel());
    orderemptyModel2 = createModel(context, () => OrderemptyModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    orderemptyModel1.dispose();
    expandableExpandableController1.dispose();
    expandableExpandableController2.dispose();
    orderemptyModel2.dispose();
  }
}
