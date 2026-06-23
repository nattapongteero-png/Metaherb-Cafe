import '/components/categories_contain/categories_contain_widget.dart';
import '/components/product_component_new/product_component_new_widget.dart';
import '/components/product_component_sale/product_component_sale_widget.dart';
import '/components/product_componentorder/product_componentorder_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_component_widget.dart' show HomeComponentWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomeComponentModel extends FlutterFlowModel<HomeComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController1;
  int carouselCurrentIndex1 = 1;

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController2;
  int carouselCurrentIndex2 = 1;

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Models for CategoriesContain dynamic component.
  late FlutterFlowDynamicModels<CategoriesContainModel> categoriesContainModels;
  // Models for ProductComponentSale dynamic component.
  late FlutterFlowDynamicModels<ProductComponentSaleModel>
      productComponentSaleModels;
  // Models for ProductComponentorder dynamic component.
  late FlutterFlowDynamicModels<ProductComponentorderModel>
      productComponentorderModels;
  // Models for ProductComponentNew dynamic component.
  late FlutterFlowDynamicModels<ProductComponentNewModel>
      productComponentNewModels;

  @override
  void initState(BuildContext context) {
    categoriesContainModels =
        FlutterFlowDynamicModels(() => CategoriesContainModel());
    productComponentSaleModels =
        FlutterFlowDynamicModels(() => ProductComponentSaleModel());
    productComponentorderModels =
        FlutterFlowDynamicModels(() => ProductComponentorderModel());
    productComponentNewModels =
        FlutterFlowDynamicModels(() => ProductComponentNewModel());
  }

  @override
  void dispose() {
    categoriesContainModels.dispose();
    productComponentSaleModels.dispose();
    productComponentorderModels.dispose();
    productComponentNewModels.dispose();
  }
}
