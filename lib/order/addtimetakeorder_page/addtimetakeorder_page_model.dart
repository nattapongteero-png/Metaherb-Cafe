import '/flutter_flow/flutter_flow_util.dart';
import 'addtimetakeorder_page_widget.dart' show AddtimetakeorderPageWidget;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddtimetakeorderPageModel
    extends FlutterFlowModel<AddtimetakeorderPageWidget> {
  ///  Local state fields for this page.

  bool order = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
