import '/components/home_component/home_component_widget.dart';
import '/dialog_component/random_dialog/random_dialog_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:badges/badges.dart' as badges;
import 'package:aligned_dialog/aligned_dialog.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = 'homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  // ตำแหน่งปุ่ม FAB (ลากวางแบบ snap เข้าโซน) และสถานะแสดง/ปิด
  Offset? _fabOffset;
  bool _fabVisible = true;
  bool _fabDragging = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: LayoutBuilder(
          builder: (context, constraints) {
            const fabSize = 64.0;
            const minX = 16.0;
            // ขอบบนสุดของ FAB — ให้ลากขึ้นได้แค่ระดับ banner (ไม่ชิดบนสุด/ทับส่วนทักทาย)
            const minY = 180.0;
            // กันโซน container คิวด้านล่าง ~116px ไม่ให้ FAB เข้าไปวางทับ
            final maxX = (constraints.maxWidth - fabSize - 16.0)
                .clamp(minX, double.infinity)
                .toDouble();
            final maxY = (constraints.maxHeight - 138.0 - fabSize)
                .clamp(minY, double.infinity)
                .toDouble();
            _fabOffset ??= Offset(maxX, maxY);
            final fx = _fabOffset!.dx.clamp(minX, maxX).toDouble();
            final fy = _fabOffset!.dy.clamp(minY, maxY).toDouble();
            return Stack(
              children: [
                NestedScrollView(
                  floatHeaderSlivers: true,
                  headerSliverBuilder: (context, _) => [
            SliverAppBar(
              pinned: false,
              floating: true,
              snap: false,
              backgroundColor: FlutterFlowTheme.of(context).secondary,
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'สวัสดี ,',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .bodyMediumFamily,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .bodyMediumIsCustom,
                              ),
                        ),
                        Text(
                          'คุณณัฐพงษ์',
                          style: FlutterFlowTheme.of(context)
                              .titleMedium
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleMediumFamily,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .titleMediumIsCustom,
                              ),
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ),
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        badges.Badge(
                          badgeContent: Text(
                            '1',
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodySmallFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodySmallIsCustom,
                                ),
                          ),
                          showBadge: true,
                          shape: badges.BadgeShape.circle,
                          badgeColor: FlutterFlowTheme.of(context).error,
                          elevation: 4.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 6.0, 6.0, 6.0),
                          position: badges.BadgePosition.topEnd(),
                          animationType: badges.BadgeAnimationType.scale,
                          toAnimate: true,
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 0.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(MyorderPageWidget.routeName);
                              },
                              child: Container(
                                width: 40.0,
                                height: 40.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(100.0),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: Image.asset(
                                      'assets/images/Bag_3.png',
                                      width: 24.0,
                                      height: 24.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        badges.Badge(
                          badgeContent: Text(
                            '1',
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodySmallFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodySmallIsCustom,
                                ),
                          ),
                          showBadge: true,
                          shape: badges.BadgeShape.circle,
                          badgeColor: FlutterFlowTheme.of(context).error,
                          elevation: 4.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 6.0, 6.0, 6.0),
                          position: badges.BadgePosition.topEnd(),
                          animationType: badges.BadgeAnimationType.scale,
                          toAnimate: true,
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 0.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(BasketPageWidget.routeName);
                              },
                              child: Container(
                                width: 40.0,
                                height: 40.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(100.0),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: Image.asset(
                                      'assets/images/Buy.png',
                                      width: 24.0,
                                      height: 24.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                  ),
                ],
              ),
              actions: [],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).primary,
                        FlutterFlowTheme.of(context).secondary
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                  ),
                ),
              ),
              centerTitle: false,
              toolbarHeight: 96.0,
            )
          ],
                  body: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: wrapWithModel(
                      model: _model.homeComponentModel,
                      updateCallback: () => safeSetState(() {}),
                      child: HomeComponentWidget(),
                    ),
                  ),
                ),
                // การ์ดแจ้งเตือนคิว — ลอยด้านล่าง (FAB ซ้อนอยู่บน)
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Builder(
                      builder: (context) {
                        // ข้อมูลคิว (mock — เปลี่ยนเป็นข้อมูลจริงภายหลังได้)
                        const myQueue = 47;
                        const queuesAhead = 3;
                        final isReady = queuesAhead <= 0;
                        const waitMinutes = 8;
                        final ready = DateTime.now()
                            .add(const Duration(minutes: waitMinutes));
                        final timeStr =
                            '${ready.hour.toString().padLeft(2, '0')}.${ready.minute.toString().padLeft(2, '0')}';
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 24.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context.pushNamed(OrderdetailPageWidget.routeName);
                            },
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: isReady
                                    ? null
                                    : FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                gradient: isReady
                                    ? LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                          FlutterFlowTheme.of(context).primary,
                                        ],
                                        begin: AlignmentDirectional(-1.0, -1.0),
                                        end: AlignmentDirectional(1.0, 1.0),
                                      )
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 16.0,
                                    color: isReady
                                        ? Color(0x401D5A1D)
                                        : Color(0x26000000),
                                    offset: Offset(0.0, 6.0),
                                  )
                                ],
                                borderRadius: BorderRadius.circular(20.0),
                                border: isReady
                                    ? null
                                    : Border.all(
                                        color: Color(0xFFEAECEA),
                                        width: 1.0,
                                      ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 12.0, 14.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Container(
                                      width: 60.0,
                                      height: 60.0,
                                      decoration: BoxDecoration(
                                        color: isReady ? Colors.white : null,
                                        gradient: isReady
                                            ? null
                                            : LinearGradient(
                                                colors: [
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                                ],
                                                begin: AlignmentDirectional(
                                                    -1.0, -1.0),
                                                end: AlignmentDirectional(
                                                    1.0, 1.0),
                                              ),
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: isReady
                                          ? Icon(
                                              Icons.check_rounded,
                                              color: FlutterFlowTheme.of(context)
                                                  .primary,
                                              size: 38.0,
                                            )
                                          : Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'อีก',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallFamily,
                                                        color: Color(0xCCFFFFFF),
                                                        fontSize: 9.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallIsCustom,
                                                      ),
                                                ),
                                                Text(
                                                  '$queuesAhead',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLargeFamily,
                                                        color: Colors.white,
                                                        fontSize: 26.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        lineHeight: 1.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLargeIsCustom,
                                                      ),
                                                ),
                                                Text(
                                                  'คิว',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallFamily,
                                                        color: Color(0xCCFFFFFF),
                                                        fontSize: 9.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallIsCustom,
                                                      ),
                                                ),
                                              ],
                                            ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  isReady
                                                      ? 'ถึงคิวของคุณแล้ว!'
                                                      : 'กำลังจัดทำ',
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLargeFamily,
                                                        color: isReady
                                                            ? Colors.white
                                                            : FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLargeIsCustom,
                                                      ),
                                                ),
                                              ),
                                              SizedBox(width: 8.0),
                                              Container(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 3.0, 8.0, 3.0),
                                                decoration: BoxDecoration(
                                                  color: isReady
                                                      ? Color(0x33FFFFFF)
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primaryBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(8.0),
                                                ),
                                                child: Text(
                                                  '#$myQueue',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallFamily,
                                                        color: isReady
                                                            ? Colors.white
                                                            : FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 11.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmallIsCustom,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding: EdgeInsetsDirectional
                                                .fromSTEB(0.0, 4.0, 0.0, 0.0),
                                            child: Text(
                                              isReady
                                                  ? 'รับเครื่องดื่มได้เลย'
                                                  : '$waitMinutes นาที · $timeStr',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .override(
                                                    fontFamily:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLargeFamily,
                                                    color: isReady
                                                        ? Colors.white
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w800,
                                                    useGoogleFonts:
                                                        !FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLargeIsCustom,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 8.0),
                                    Stack(
                                      alignment:
                                          AlignmentDirectional(0.0, 0.0),
                                      children: [
                                        Container(
                                          width: 54.0,
                                          height: 54.0,
                                          decoration: BoxDecoration(
                                            color: Color(0xFFF7EEDF),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        Lottie.asset(
                                          'assets/jsons/Hot_Smiling_Coffee___Good_Morning.json',
                                          width: 54.0,
                                          height: 54.0,
                                          fit: BoxFit.cover,
                                          animate: true,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (_fabVisible)
                    AnimatedPositioned(
                      duration: _fabDragging
                          ? Duration.zero
                          : const Duration(milliseconds: 240),
                      curve: Curves.easeOutBack,
                      left: fx,
                      top: fy,
                      child: GestureDetector(
                        onPanStart: (_) {
                          safeSetState(() {
                            _fabDragging = true;
                          });
                        },
                        onPanUpdate: (details) {
                          safeSetState(() {
                            _fabOffset = Offset(
                              (fx + details.delta.dx)
                                  .clamp(minX, maxX)
                                  .toDouble(),
                              (fy + details.delta.dy)
                                  .clamp(minY, maxY)
                                  .toDouble(),
                            );
                          });
                        },
                        onPanEnd: (_) {
                          // ปล่อยแล้ว snap ไปโซนมุมที่ใกล้ที่สุด
                          final cur = _fabOffset ?? Offset(maxX, maxY);
                          final zones = <Offset>[
                            Offset(minX, minY),
                            Offset(maxX, minY),
                            Offset(minX, maxY),
                            Offset(maxX, maxY),
                          ];
                          var nearest = zones.first;
                          var best = double.infinity;
                          for (final z in zones) {
                            final dx = z.dx - cur.dx;
                            final dy = z.dy - cur.dy;
                            final d = dx * dx + dy * dy;
                            if (d < best) {
                              best = d;
                              nearest = z;
                            }
                          }
                          safeSetState(() {
                            _fabDragging = false;
                            _fabOffset = nearest;
                          });
                        },
                        child: SizedBox(
                          width: 68.0,
                          height: 68.0,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                left: 0.0,
                                bottom: 0.0,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    showAlignedDialog(
                                      context: context,
                                      isGlobal: false,
                                      avoidOverflow: true,
                                      targetAnchor:
                                          AlignmentDirectional(0.0, 0.0)
                                              .resolve(
                                                  Directionality.of(context)),
                                      followerAnchor:
                                          AlignmentDirectional(0.0, 0.0)
                                              .resolve(
                                                  Directionality.of(context)),
                                      builder: (dialogContext) {
                                        return Material(
                                          color: Colors.transparent,
                                          child: GestureDetector(
                                            onTap: () {
                                              FocusScope.of(dialogContext)
                                                  .unfocus();
                                              FocusManager
                                                  .instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: RandomDialogWidget(),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    width: 64.0,
                                    height: 64.0,
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(0.0, 2.0),
                                        )
                                      ],
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF1E6FFA),
                                          Color(0xFF1EB5FA)
                                        ],
                                        stops: [0.0, 1.0],
                                        begin:
                                            AlignmentDirectional(0.56, -1.0),
                                        end: AlignmentDirectional(-0.56, 1.0),
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Align(
                                      alignment:
                                          AlignmentDirectional(0.0, -1.0),
                                      child: Lottie.asset(
                                        'assets/jsons/random.json',
                                        width: 56.0,
                                        height: 56.0,
                                        fit: BoxFit.contain,
                                        animate: true,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 43.0,
                                top: 1.0,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    safeSetState(() {
                                      _fabVisible = false;
                                    });
                                  },
                                  child: Container(
                                    width: 24.0,
                                    height: 24.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(0.0, 1.0),
                                        )
                                      ],
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 16.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
              ],
            );
          },
        ),
      ),
    );
  }
}
