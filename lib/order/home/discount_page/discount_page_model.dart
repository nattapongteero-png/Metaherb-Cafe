import '/components/common_app_bar/common_app_bar_widget.dart';
import '/components/listcoffee/listcoffee_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'discount_page_widget.dart' show DiscountPageWidget;
import 'package:flutter/material.dart';

class DiscountPageModel extends FlutterFlowModel<DiscountPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CommonAppBar component.
  late CommonAppBarModel commonAppBarModel;
  // Models for listcoffee dynamic component.
  late FlutterFlowDynamicModels<ListcoffeeModel> listcoffeeModels;

  @override
  void initState(BuildContext context) {
    commonAppBarModel = createModel(context, () => CommonAppBarModel());
    listcoffeeModels = FlutterFlowDynamicModels(() => ListcoffeeModel());
  }

  @override
  void dispose() {
    commonAppBarModel.dispose();
    listcoffeeModels.dispose();
  }
}
