import '/components/categories_all_contain/categories_all_contain_widget.dart';
import '/components/listcoffee/listcoffee_widget.dart';
import '/dialog_component/orderempty/orderempty_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'setting_page_widget.dart' show SettingPageWidget;
import 'package:flutter/material.dart';

class SettingPageModel extends FlutterFlowModel<SettingPageWidget> {
  ///  Local state fields for this page.

  bool order = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Models for listcoffee dynamic component.
  late FlutterFlowDynamicModels<ListcoffeeModel> listcoffeeModels;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel1;
  // Models for CategoriesAllContain dynamic component.
  late FlutterFlowDynamicModels<CategoriesAllContainModel>
      categoriesAllContainModels;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel2;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel3;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel4;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel5;
  // State field(s) for Switch widget.
  bool? switchValue1;
  // State field(s) for Switch widget.
  bool? switchValue2;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel6;
  // State field(s) for Switch widget.
  bool? switchValue3;
  // State field(s) for Switch widget.
  bool? switchValue4;
  // Model for Orderempty component.
  late OrderemptyModel orderemptyModel7;

  @override
  void initState(BuildContext context) {
    listcoffeeModels = FlutterFlowDynamicModels(() => ListcoffeeModel());
    orderemptyModel1 = createModel(context, () => OrderemptyModel());
    categoriesAllContainModels =
        FlutterFlowDynamicModels(() => CategoriesAllContainModel());
    orderemptyModel2 = createModel(context, () => OrderemptyModel());
    orderemptyModel3 = createModel(context, () => OrderemptyModel());
    orderemptyModel4 = createModel(context, () => OrderemptyModel());
    orderemptyModel5 = createModel(context, () => OrderemptyModel());
    orderemptyModel6 = createModel(context, () => OrderemptyModel());
    orderemptyModel7 = createModel(context, () => OrderemptyModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    listcoffeeModels.dispose();
    orderemptyModel1.dispose();
    categoriesAllContainModels.dispose();
    orderemptyModel2.dispose();
    orderemptyModel3.dispose();
    orderemptyModel4.dispose();
    orderemptyModel5.dispose();
    orderemptyModel6.dispose();
    orderemptyModel7.dispose();
  }
}
