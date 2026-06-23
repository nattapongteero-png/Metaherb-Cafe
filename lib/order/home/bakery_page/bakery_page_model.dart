import '/components/common_app_bar/common_app_bar_widget.dart';
import '/components/listcoffee/listcoffee_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'bakery_page_widget.dart' show BakeryPageWidget;
import 'package:flutter/material.dart';

class BakeryPageModel extends FlutterFlowModel<BakeryPageWidget> {
  ///  Local state fields for this page.

  bool isfav = false;

  ///  State fields for stateful widgets in this page.

  // Model for CommonAppBar component.
  late CommonAppBarModel commonAppBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    listcoffeeModels.dispose();
  }
}
