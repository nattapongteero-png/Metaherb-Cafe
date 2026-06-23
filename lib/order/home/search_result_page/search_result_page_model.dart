import '/components/common_app_bar/common_app_bar_widget.dart';
import '/components/product_component_sale/product_component_sale_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_result_page_widget.dart' show SearchResultPageWidget;
import 'package:flutter/material.dart';

class SearchResultPageModel extends FlutterFlowModel<SearchResultPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CommonAppBar component.
  late CommonAppBarModel commonAppBarModel;
  // Models for ProductComponentSale dynamic component.
  late FlutterFlowDynamicModels<ProductComponentSaleModel>
      productComponentSaleModels;

  @override
  void initState(BuildContext context) {
    commonAppBarModel = createModel(context, () => CommonAppBarModel());
    productComponentSaleModels =
        FlutterFlowDynamicModels(() => ProductComponentSaleModel());
  }

  @override
  void dispose() {
    commonAppBarModel.dispose();
    productComponentSaleModels.dispose();
  }
}
