import '/flutter_flow/flutter_flow_util.dart';
import 'addsbanner_page_widget.dart' show AddsbannerPageWidget;
import 'package:flutter/material.dart';

class AddsbannerPageModel extends FlutterFlowModel<AddsbannerPageWidget> {
  ///  Local state fields for this page.

  bool order = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
