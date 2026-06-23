import '/components/common_app_bar/common_app_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'productdetails_page_widget.dart' show ProductdetailsPageWidget;
import 'package:flutter/material.dart';

class ProductdetailsPageModel
    extends FlutterFlowModel<ProductdetailsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CommonAppBar component.
  late CommonAppBarModel commonAppBarModel;
  // State field(s) for Checkbox_take1 widget.
  bool? checkboxTake1Value;
  // State field(s) for Checkbox_take2 widget.
  bool? checkboxTake2Value;
  // State field(s) for Checkbox_sw1 widget.
  bool? checkboxSw1Value;
  // State field(s) for Checkbox_sw2 widget.
  bool? checkboxSw2Value;
  // State field(s) for Checkbox_sw3 widget.
  bool? checkboxSw3Value;
  // State field(s) for Checkbox_sw4 widget.
  bool? checkboxSw4Value;
  // State field(s) for Checkbox_sw5 widget.
  bool? checkboxSw5Value;
  // State field(s) for Checkbox_sw6 widget.
  bool? checkboxSw6Value;
  // State field(s) for Checkbox_shot1 widget.
  bool? checkboxShot1Value;
  // State field(s) for Checkbox_shot2 widget.
  bool? checkboxShot2Value;
  // State field(s) for Checkbox_milk1 widget.
  bool? checkboxMilk1Value;
  // State field(s) for Checkbox_milk2 widget.
  bool? checkboxMilk2Value;
  // State field(s) for Checkbox_add1 widget.
  bool? checkboxAdd1Value;

  // จำนวนสินค้า (quantity stepper)
  int productQuantity = 1;

  @override
  void initState(BuildContext context) {
    commonAppBarModel = createModel(context, () => CommonAppBarModel());
  }

  @override
  void dispose() {
    commonAppBarModel.dispose();
  }
}
