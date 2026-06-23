import 'dart:async';
import '/components/categories_contain/categories_contain_widget.dart';
import '/components/product_component_new/product_component_new_widget.dart';
import '/components/product_component_sale/product_component_sale_widget.dart';
import '/components/product_componentorder/product_componentorder_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'home_component_model.dart';
export 'home_component_model.dart';

class HomeComponentWidget extends StatefulWidget {
  const HomeComponentWidget({super.key});

  @override
  State<HomeComponentWidget> createState() => _HomeComponentWidgetState();
}

class _HomeComponentWidgetState extends State<HomeComponentWidget>
    with TickerProviderStateMixin {
  late HomeComponentModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeComponentModel());

    animationsMap.addAll({
      'staggeredViewOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: ListView(
        padding: EdgeInsets.only(bottom: 140.0),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
            child: Container(
              width: 100.0,
              height: () {
                if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                  return 180.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointMedium) {
                  return 180.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointLarge) {
                  return 250.0;
                } else {
                  return 310.0;
                }
              }(),
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondary,
              ),
              child: Stack(
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/background.png',
                        width: double.infinity,
                        height: 80.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: CarouselSlider(
                      items: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            height: () {
                              if (MediaQuery.sizeOf(context).width <
                                  kBreakpointSmall) {
                                return 160.0;
                              } else if (MediaQuery.sizeOf(context).width <
                                  kBreakpointMedium) {
                                return 160.0;
                              } else if (MediaQuery.sizeOf(context).width <
                                  kBreakpointLarge) {
                                return 240.0;
                              } else {
                                return 300.0;
                              }
                            }(),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                alignment: Alignment(0.0, 0.5),
                                image: Image.asset(
                                  'assets/images/BannerMetaherb.png',
                                ).image,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 4.0,
                                  color: Color(0x1A000000),
                                  offset: Offset(
                                    0.0,
                                    2.0,
                                  ),
                                )
                              ],
                              borderRadius: BorderRadius.circular(24.0),
                              border: Border.all(
                                color: Color(0xCBFFFFFF),
                                width: 0.5,
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            height: () {
                              if (MediaQuery.sizeOf(context).width <
                                  kBreakpointSmall) {
                                return 160.0;
                              } else if (MediaQuery.sizeOf(context).width <
                                  kBreakpointMedium) {
                                return 160.0;
                              } else if (MediaQuery.sizeOf(context).width <
                                  kBreakpointLarge) {
                                return 240.0;
                              } else {
                                return 300.0;
                              }
                            }(),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: NetworkImage('https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=1000&q=70&auto=format&fit=crop'),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 4.0,
                                  color: Color(0x1A000000),
                                  offset: Offset(
                                    0.0,
                                    2.0,
                                  ),
                                )
                              ],
                              borderRadius: BorderRadius.circular(24.0),
                              border: Border.all(
                                color: Color(0xCBFFFFFF),
                                width: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                      carouselController: _model.carouselController1 ??=
                          CarouselSliderController(),
                      options: CarouselOptions(
                        initialPage: 0,
                        viewportFraction: 0.9,
                        disableCenter: true,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.2,
                        enableInfiniteScroll: true,
                        scrollDirection: Axis.horizontal,
                        autoPlay: false,
                        onPageChanged: (index, _) =>
                            _model.carouselCurrentIndex1 = index,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'สั่งซื้อล่าสุด',
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).titleSmallFamily,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).titleSmallIsCustom,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pushNamed(CoffeePageWidget.routeName);
                      },
                      child: Text(
                        'ทั้งหมด',
                        maxLines: 1,
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: FlutterFlowTheme.of(context)
                                  .labelSmallFamily,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .labelSmallIsCustom,
                            ),
                      ),
                    ),
                    Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFE5E7EB),
                          width: 1.0,
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Icon(
                          Icons.keyboard_arrow_right_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 20.0,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ],
            ),
          ),
          Builder(
            builder: (context) {
              final orderagain = FFAppState().coffee.toList();

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisSize: MainAxisSize.max,
                  children: List.generate(orderagain.length, (orderagainIndex) {
                    final orderagainItem = orderagain[orderagainIndex];
                    return Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                      child: ProductComponentSaleWidget(
                        key: Key(
                          'Keyidk_${orderagainIndex.toString()}',
                        ),
                        data: orderagainItem,
                        ontapcontain: () async {
                          context.pushNamed(
                            ProductdetailsPageWidget.routeName,
                            queryParameters: {
                              'details': serializeParam(
                                orderagainItem,
                                ParamType.DataStruct,
                              ),
                            }.withoutNulls,
                          );
                        },
                        ontapfav: () async {},
                      ),
                    );
                  })
                      .divide(
                          true ? SizedBox(width: 16.0) : SizedBox(height: 16.0))
                      .addToStart(
                          true ? SizedBox(width: 16.0) : SizedBox(height: 16.0))
                      .addToEnd(true
                          ? SizedBox(width: 16.0)
                          : SizedBox(height: 16.0)),
                ),
              );
            },
          ),
          // ประเภทสินค้า (Categories) — per attached mockup
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    'วันนี้อยากดื่มอะไรดี ?',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).titleSmallFamily,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).titleSmallIsCustom,
                        ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pushNamed(CoffeePageWidget.routeName);
                      },
                      child: Text(
                        'ทั้งหมด',
                        maxLines: 1,
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: FlutterFlowTheme.of(context)
                                  .labelSmallFamily,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .labelSmallIsCustom,
                            ),
                      ),
                    ),
                    Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFE5E7EB),
                          width: 1.0,
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Icon(
                          Icons.keyboard_arrow_right_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 20.0,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
            child: Builder(
              builder: (context) {
                final cats = <(String, String, String)>[
                  (
                    'กาแฟ',
                    '3 เมนู',
                    'assets/images/Coffee3d.png'
                  ),
                  (
                    'ชา',
                    '5 เมนู',
                    'assets/images/Green Tea.png'
                  ),
                  (
                    'โกโก้',
                    '1 เมนู',
                    'assets/images/Hot Chocolate.png'
                  ),
                  (
                    'สมูทตี้ & ปั่น',
                    '2 เมนู',
                    'assets/images/Strawberry Smoothie.png'
                  ),
                  (
                    'เมนูสมุนไพร',
                    'เพื่อสุขภาพ · 3 เมนู',
                    'assets/images/Chamomile Tea.png'
                  ),
                  (
                    'เบเกอรี่',
                    'ของหวาน',
                    'assets/images/Bread.png'
                  ),
                ];

                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 13.0,
                  crossAxisSpacing: 13.0,
                  childAspectRatio: 1.1,
                  padding: EdgeInsets.zero,
                  children: cats.map((c) {
                    return InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pushNamed(
                          CoffeePageWidget.routeName,
                          queryParameters: {
                            'name': serializeParam(
                              c.$1,
                              ParamType.String,
                            ),
                          }.withoutNulls,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 14.0,
                              color: Color(0x14143A17),
                              offset: Offset(0.0, 4.0),
                            )
                          ],
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(
                            color: Color(0xFFF1F4EF),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              c.$3,
                              width: 70.0,
                              height: 70.0,
                              fit: BoxFit.contain,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 11.0, 0.0, 0.0),
                              child: Text(
                                c.$1,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleSmallFamily,
                                      color: Color(0xFF1B2A1B),
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w700,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleSmallIsCustom,
                                    ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 3.0, 0.0, 0.0),
                              child: Text(
                                c.$2,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .labelSmallFamily,
                                      color: Color(0xFF788578),
                                      fontSize: 11.0,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .labelSmallIsCustom,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.0),
              ),
              child: Container(
                height: 328.0,
                child: Stack(
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 1.0),
                      child: Container(
                        width: double.infinity,
                        height: 256.0,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xCBFF4444), Color(0xE5FF2B67)],
                            stops: [0.0, 1.0],
                            begin: AlignmentDirectional(0.56, -1.0),
                            end: AlignmentDirectional(-0.56, 1.0),
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24.0),
                            topRight: Radius.circular(24.0),
                            bottomLeft: Radius.circular(24.0),
                            bottomRight: Radius.circular(24.0),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 40.0, 8.0, 0.0),
                          child: Builder(
                            builder: (context) {
                              final saleData = functions
                                  .filtercatelist(
                                      'sale', FFAppState().productsale.toList())
                                  .toList()
                                  .take(4)
                                  .toList();

                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Flex(
                                  direction: Axis.horizontal,
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(saleData.length,
                                          (saleDataIndex) {
                                    final saleDataItem =
                                        saleData[saleDataIndex];
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 12.0),
                                      child: wrapWithModel(
                                        model: _model.productComponentSaleModels
                                            .getModel(
                                          saleDataIndex.toString(),
                                          saleDataIndex,
                                        ),
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ProductComponentSaleWidget(
                                          key: Key(
                                            'Keyywc_${saleDataIndex.toString()}',
                                          ),
                                          data: saleDataItem,
                                          ontapcontain: () async {
                                            context.pushNamed(
                                              ProductdetailsPageWidget
                                                  .routeName,
                                              queryParameters: {
                                                'details': serializeParam(
                                                  saleDataItem,
                                                  ParamType.DataStruct,
                                                ),
                                              }.withoutNulls,
                                            );
                                          },
                                          ontapfav: () async {
                                            if (saleDataItem.isfav == true) {
                                              FFAppState()
                                                  .updateCateListAtIndex(
                                                saleDataItem.id,
                                                (e) => e..isfav = false,
                                              );
                                              safeSetState(() {});
                                            } else {
                                              FFAppState()
                                                  .updateCateListAtIndex(
                                                saleDataItem.id,
                                                (e) => e..isfav = true,
                                              );
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                    );
                                  })
                                      .divide(true
                                          ? SizedBox(width: 16.0)
                                          : SizedBox(height: 16.0))
                                      .addToStart(true
                                          ? SizedBox(width: 4.0)
                                          : SizedBox(height: 4.0))
                                      .addToEnd(true
                                          ? SizedBox(width: 4.0)
                                          : SizedBox(height: 4.0)),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, -1.0),
                      child: Container(
                        width: double.infinity,
                        height: 100.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 288.0,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: Image.asset(
                                      'assets/images/promotion.png',
                                      width: 228.0,
                                      height: 140.0,
                                      fit: BoxFit.contain,
                                      alignment: Alignment(-1.0, 0.0),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(-0.1, 0.2),
                                    child: PromoCountdownText(
                                      initial: const Duration(
                                          hours: 21, minutes: 2, seconds: 25),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            fontSize: 18.0,
                                            letterSpacing: 0.5,
                                            fontWeight: FontWeight.w800,
                                            shadows: [
                                              Shadow(
                                                color: Color(0x99000000),
                                                offset: Offset(0.0, 1.0),
                                                blurRadius: 3.0,
                                              )
                                            ],
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(
                                      DiscountPageWidget.routeName,
                                      queryParameters: {
                                        'name': serializeParam(
                                          'sale',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: Text(
                                    'ทั้งหมด',
                                    maxLines: 1,
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmallFamily,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .labelSmallIsCustom,
                                        ),
                                  ),
                                ),
                                Container(
                                  width: 24.0,
                                  height: 24.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Color(0x65FFFFFF),
                                      width: 0.2,
                                    ),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Icon(
                                      Icons.keyboard_arrow_right_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 20.0,
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // ขายดี (Best Seller) — styled to match Metaherb brand
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'ขายดี',
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).titleSmallFamily,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).titleSmallIsCustom,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pushNamed(CoffeePageWidget.routeName);
                      },
                      child: Text(
                        'ทั้งหมด',
                        maxLines: 1,
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: FlutterFlowTheme.of(context)
                                  .labelSmallFamily,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .labelSmallIsCustom,
                            ),
                      ),
                    ),
                    Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFE5E7EB),
                          width: 1.0,
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Icon(
                          Icons.keyboard_arrow_right_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 20.0,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ],
            ),
          ),
          Builder(
            builder: (context) {
              final bestSeller = functions
                  .filtercatelist('sale', FFAppState().productsale.toList())
                  .toList()
                  .take(6)
                  .toList();

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children:
                        List.generate(bestSeller.length, (bestSellerIndex) {
                      final item = bestSeller[bestSellerIndex];
                      return Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            0.0,
                            bestSellerIndex == bestSeller.length - 1
                                ? 0.0
                                : 12.0,
                            0.0),
                        child: ProductComponentSaleWidget(
                          data: item,
                          ontapcontain: () async {
                            context.pushNamed(
                              ProductnewdetailsPageWidget.routeName,
                              queryParameters: {
                                'details': serializeParam(
                                  item,
                                  ParamType.DataStruct,
                                ),
                              }.withoutNulls,
                            );
                          },
                          ontapfav: () async {},
                        ),
                      );
                    }),
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFF1F5EE),
                          Color(0xFFF7FAF5),
                          Color(0xFFF7FAF5)
                        ],
                        stops: [0.0, 0.5, 1.0],
                        begin: AlignmentDirectional(0.0, -1.0),
                        end: AlignmentDirectional(0, 1.0),
                      ),
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 56.0, 16.0, 16.0),
                      child: Builder(
                        builder: (context) {
                          final productnew = functions
                              .filtercatelist(
                                  'new', FFAppState().productnew.toList())
                              .toList();

                          return MasonryGridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverSimpleGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: () {
                                if (MediaQuery.sizeOf(context).width <
                                    kBreakpointSmall) {
                                  return 2;
                                } else if (MediaQuery.sizeOf(context).width <
                                    kBreakpointMedium) {
                                  return 4;
                                } else if (MediaQuery.sizeOf(context).width <
                                    kBreakpointLarge) {
                                  return 5;
                                } else {
                                  return 5;
                                }
                              }(),
                            ),
                            crossAxisSpacing: 16.0,
                            mainAxisSpacing: 16.0,
                            itemCount: productnew.length,
                            padding: EdgeInsets.fromLTRB(
                              0,
                              0,
                              0,
                              0,
                            ),
                            shrinkWrap: true,
                            itemBuilder: (context, productnewIndex) {
                              final productnewItem =
                                  productnew[productnewIndex];
                              return wrapWithModel(
                                model:
                                    _model.productComponentNewModels.getModel(
                                  productnewIndex.toString(),
                                  productnewIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: ProductComponentNewWidget(
                                  key: Key(
                                    'Keydv6_${productnewIndex.toString()}',
                                  ),
                                  data: productnewItem,
                                  ontapcontain: () async {
                                    context.pushNamed(
                                      ProductnewdetailsPageWidget.routeName,
                                      queryParameters: {
                                        'details': serializeParam(
                                          productnewItem,
                                          ParamType.DataStruct,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  ontapfav: () async {
                                    if (productnewItem.isfav == true) {
                                      FFAppState().updateCateListAtIndex(
                                        productnewItem.id,
                                        (e) => e..isfav = false,
                                      );
                                      safeSetState(() {});
                                    } else {
                                      FFAppState().updateCateListAtIndex(
                                        productnewItem.id,
                                        (e) => e..isfav = true,
                                      );
                                      safeSetState(() {});
                                    }
                                  },
                                ),
                              );
                            },
                          ).animateOnPageLoad(animationsMap[
                              'staggeredViewOnPageLoadAnimation']!);
                        },
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: Image.asset(
                      'assets/images/newarrival.png',
                      width: 104.0,
                      height: 73.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ตัวนับเวลาถอยหลังโปรโมชั่น — แยกเป็น widget เล็ก ๆ ที่ tick ของตัวเอง
/// เพื่อไม่ให้ setState ทุกวินาทีไปรีบิลด์ทั้ง HomeComponent
class PromoCountdownText extends StatefulWidget {
  const PromoCountdownText({
    super.key,
    required this.initial,
    this.style,
  });

  final Duration initial;
  final TextStyle? style;

  @override
  State<PromoCountdownText> createState() => _PromoCountdownTextState();
}

class _PromoCountdownTextState extends State<PromoCountdownText> {
  late Duration _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remaining = widget.initial;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      // หยุดอัปเดตเมื่อหน้านี้ถูกทับ (offstage) — กัน setState รบกวน layout หน้าอื่น
      if (!TickerMode.of(context)) {
        return;
      }
      if (_remaining.inSeconds <= 0) {
        t.cancel();
        return;
      }
      setState(() {
        _remaining = _remaining - const Duration(seconds: 1);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _format(Duration d) {
    final v = d.isNegative ? Duration.zero : d;
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(v.inHours)} : ${two(v.inMinutes.remainder(60))} : ${two(v.inSeconds.remainder(60))}';
  }

  @override
  Widget build(BuildContext context) {
    return Text(_format(_remaining), style: widget.style);
  }
}
