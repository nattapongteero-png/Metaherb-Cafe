import 'dart:async';
import '/components/categories_contain/categories_contain_widget.dart';
import '/components/product_component_new/product_component_new_widget.dart';
import '/components/product_component_sale/product_component_sale_widget.dart';
import '/components/menu_skeleton.dart';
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

  // ประเภทเมนูที่เลือก (แท็บกรอง) — ว่าง = ทั้งหมด
  String _selectedCate = '';

  // ค้นหาเมนูตามชื่อ
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  String _searchQuery = '';

  // สถานะโหลดเมนู (แสดง skeleton ระหว่างรอ)
  bool _loadingMenu = true;

  String _cateImage(String cate) {
    switch (cate) {
      case 'กาแฟ':
        return 'assets/images/Coffee3d.png';
      case 'ชา':
        return 'assets/images/Green Tea.png';
      case 'นม':
        return 'assets/images/Hot Chocolate.png';
      case 'โซดา':
        return 'assets/images/Strawberry Smoothie.png';
      case 'เบเกอรี่':
        return 'assets/images/Bread.png';
      case 'ขนมไทย':
        return 'assets/images/Chamomile Tea.png';
      default:
        return 'assets/images/Coffee3d.png';
    }
  }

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

    // อัปเดต UI เมื่อโฟกัส/เลิกโฟกัสช่องค้นหา (เปลี่ยนสีขอบ)
    _searchFocus.addListener(() => safeSetState(() {}));

    // จำลองการโหลดเมนู → แสดง skeleton แล้วค่อยโชว์ข้อมูลจริง
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) safeSetState(() => _loadingMenu = false);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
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
          // โปรโมชั่น (ย้ายมาต่อจาก banner)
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
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // ── ช่องค้นหาเมนู ──
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 14.0),
            child: Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(14.0),
                border: Border.all(
                  color: _searchFocus.hasFocus
                      ? FlutterFlowTheme.of(context).primary
                      : Color(0xFFE5E7EB),
                  width: 1.0,
                ),
              ),
              child: TextField(
                controller: _searchCtrl,
                focusNode: _searchFocus,
                onChanged: (v) => safeSetState(() => _searchQuery = v.trim()),
                textInputAction: TextInputAction.search,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                    ),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'ค้นหาเมนู เช่น ลาเต้, ชาไทย',
                  hintStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).bodyMediumFamily,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                      ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: _searchFocus.hasFocus
                        ? FlutterFlowTheme.of(context).primary
                        : FlutterFlowTheme.of(context).secondaryText,
                    size: 22.0,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? InkWell(
                          onTap: () => safeSetState(() {
                            _searchCtrl.clear();
                            _searchQuery = '';
                          }),
                          child: Icon(
                            Icons.close_rounded,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 20.0,
                          ),
                        )
                      : null,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 12.0),
                ),
              ),
            ),
          ),
          // ── แท็บกรองประเภทเมนู (จากรูปหมวด) ──
          Builder(
            builder: (context) {
              final cates = <String>{
                for (final m in FFAppState().coffee)
                  if (m.catetype.isNotEmpty) m.catetype
              }.toList();
              final tabs = <String>['', 'ขายดี', ...cates];
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(tabs.length, (i) {
                      final cat = tabs[i];
                      final selected = _selectedCate == cat;
                      return Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, i == tabs.length - 1 ? 0.0 : 10.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () =>
                              safeSetState(() => _selectedCate = cat),
                          child: Container(
                            height: 42.0,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            padding: EdgeInsetsDirectional.fromSTEB(
                                cat.isEmpty ? 18.0 : 10.0, 0.0, 18.0, 0.0),
                            decoration: BoxDecoration(
                              color: selected
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                              borderRadius: BorderRadius.circular(100.0),
                              border: Border.all(
                                color: selected
                                    ? FlutterFlowTheme.of(context).primary
                                    : Color(0xFFE5E7EB),
                                width: 1.0,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (cat == 'ขายดี')
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 6.0, 0.0),
                                    child: Icon(
                                      Icons.local_fire_department_rounded,
                                      color: selected
                                          ? Colors.white
                                          : FlutterFlowTheme.of(context)
                                              .tertiary,
                                      size: 22.0,
                                    ),
                                  )
                                else if (cat.isNotEmpty)
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 6.0, 0.0),
                                    child: Image.asset(
                                      _cateImage(cat),
                                      width: 26.0,
                                      height: 26.0,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                Text(
                                  cat.isEmpty ? 'ทั้งหมด' : cat,
                                  style: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .labelMediumFamily,
                                        color: selected
                                            ? Colors.white
                                            : FlutterFlowTheme.of(context)
                                                .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .labelMediumIsCustom,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              );
            },
          ),
          // ── รายการเมนู (กรองตามแท็บ) — card แบบขายดี ──
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
            child: Builder(
              builder: (context) {
                // ระหว่างโหลด → แสดง skeleton
                if (_loadingMenu) {
                  return const MenuSkeleton(itemCount: 6);
                }
                // ประเภทที่จะแสดง: เลือกแท็บ = เฉพาะอันนั้น, ทั้งหมด = ทุกประเภท
                final cates = _selectedCate == 'ขายดี'
                    ? <String>['ขายดี']
                    : _selectedCate.isEmpty
                        ? <String>[
                            'ขายดี',
                            ...<String>{
                              for (final m in FFAppState().coffee)
                                if (m.catetype.isNotEmpty) m.catetype
                            }
                          ]
                        : <String>[_selectedCate];

                List itemsOf(String cate) => cate == 'ขายดี'
                    ? FFAppState()
                        .coffee
                        .where((m) => kBestSellerNames.contains(m.name))
                        .take(6)
                        .toList()
                    : FFAppState()
                        .coffee
                        .where((m) => m.catetype == cate)
                        .toList();

                Widget buildGroup(String title, List items) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // หัวข้อ section
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 0.0, 12.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .titleSmallFamily,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w700,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .titleSmallIsCustom,
                                  ),
                            ),
                            SizedBox(width: 6.0),
                            Text(
                              '${items.length} เมนู',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelSmallFamily,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .labelSmallIsCustom,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 12.0,
                        crossAxisSpacing: 12.0,
                        childAspectRatio: 0.86,
                        padding: EdgeInsets.zero,
                        children: items.map((item) {
                          return ProductComponentSaleWidget(
                            data: item,
                            ontapcontain: () async {
                              context.pushNamed(
                                ProductdetailsPageWidget.routeName,
                                queryParameters: {
                                  'details': serializeParam(
                                    item,
                                    ParamType.DataStruct,
                                  ),
                                }.withoutNulls,
                              );
                            },
                            ontapfav: () async {},
                          );
                        }).toList(),
                      ),
                    ],
                  );
                }

                // โหมดค้นหา: กรองตามชื่อเมนู (ข้ามแท็บ/หมวด)
                if (_searchQuery.isNotEmpty) {
                  final q = _searchQuery.toLowerCase();
                  final results = FFAppState()
                      .coffee
                      .where((m) => m.name.toLowerCase().contains(q))
                      .toList();
                  if (results.isEmpty) {
                    return Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          0.0, 28.0, 0.0, 28.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 48.0,
                          ),
                          SizedBox(height: 10.0),
                          Text(
                            'ไม่พบเมนู "$_searchQuery"',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodyMediumFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodyMediumIsCustom,
                                ),
                          ),
                        ],
                      ),
                    );
                  }
                  return buildGroup('ผลการค้นหา', results);
                }

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < cates.length; i++) ...[
                      buildGroup(
                          cates[i] == 'ขายดี' ? 'สินค้าขายดี' : cates[i],
                          itemsOf(cates[i])),
                      if (i != cates.length - 1) SizedBox(height: 22.0),
                    ],
                  ],
                );
              },
            ),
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

                          return GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 12.0,
                            crossAxisSpacing: 12.0,
                            childAspectRatio: 0.86,
                            padding: EdgeInsets.zero,
                            children: productnew.map((productnewItem) {
                              return ProductComponentSaleWidget(
                                data: productnewItem,
                                isNew: true,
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
                                ontapfav: () async {},
                              );
                            }).toList(),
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
