import 'dart:async';

import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// การ์ดสถานะคิว/เวลาทำเมนู
/// - นับเวลาเดินหน้า (count-up) จาก 00:00 ว่าใช้เวลาทำจริงกี่นาที
///   จนกว่าหลังบ้านจะกดจัดส่งเสร็จ (เดโม: auto เสร็จเมื่อถึงเวลา setting)
/// - เวลาคาดการณ์เสร็จ = เวลาสั่ง + เวลา setting ของเมนู
///   ถ้าเสร็จก่อน setting เวลาคาดการณ์จะถูกลดลงมาตามเวลาจริง
class QueueStatusCard extends StatefulWidget {
  const QueueStatusCard({
    super.key,
    this.queuesAhead = 3,
    this.myQueue = 47,
    this.settingMinutes = 8,
  });

  /// จำนวนคิวก่อนหน้า (แสดงในวงกลม)
  final int queuesAhead;

  /// เลขคิวของผู้ใช้
  final int myQueue;

  /// เวลา setting ของเมนู (นาที) — ใช้คำนวณเวลาคาดการณ์ + เดโม auto เสร็จ
  final int settingMinutes;

  @override
  State<QueueStatusCard> createState() => _QueueStatusCardState();
}

class _QueueStatusCardState extends State<QueueStatusCard> {
  late final DateTime _orderTime; // เวลาที่สั่ง
  Timer? _timer;
  Duration _elapsed = Duration.zero; // เวลาที่ใช้ทำจริง (นับเดินหน้า)

  @override
  void initState() {
    super.initState();
    _orderTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final e = DateTime.now().difference(_orderTime);
      // หยุดนับเมื่อถึงเวลา setting (เดโม: หลังบ้านกดจัดส่งเสร็จอัตโนมัติ)
      setState(() => _elapsed = e >= _settingDur ? _settingDur : e);
      if (e >= _settingDur) _timer?.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Duration get _settingDur => Duration(minutes: widget.settingMinutes);

  bool get _isDone => _elapsed >= _settingDur;

  // นับเวลาเดินหน้า mm:ss
  String get _countUp {
    final m = _elapsed.inMinutes;
    final s = _elapsed.inSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  // เวลาคาดการณ์เสร็จ (นาฬิกา hh.mm) = เวลาสั่ง + (เสร็จแล้ว ? เวลาจริง : setting)
  String get _etaStr {
    final dur =
        _isDone ? Duration(minutes: _elapsed.inMinutes) : _settingDur;
    final t = _orderTime.add(dur);
    return '${t.hour.toString().padLeft(2, '0')}.${t.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isReady = _isDone;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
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
            color: FlutterFlowTheme.of(context).secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 16.0,
                color: Color(0x26000000),
                offset: Offset(0.0, 6.0),
              )
            ],
            borderRadius: BorderRadius.circular(20.0),
            border: Border.all(
              color: Color(0xFFEAECEA),
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 14.0, 12.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                // วงกลมซ้าย: นับคิวก่อนหน้า / เครื่องหมายถูกเมื่อเสร็จ
                Container(
                  width: 60.0,
                  height: 60.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).secondary,
                        FlutterFlowTheme.of(context).primary,
                      ],
                      begin: AlignmentDirectional(-1.0, -1.0),
                      end: AlignmentDirectional(1.0, 1.0),
                    ),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: isReady
                      ? Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 38.0,
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'อีก',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelSmallFamily,
                                    color: Color(0xCCFFFFFF),
                                    fontSize: 9.0,
                                    letterSpacing: 0.0,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .labelSmallIsCustom,
                                  ),
                            ),
                            Text(
                              '${widget.queuesAhead}',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .titleLargeFamily,
                                    color: Colors.white,
                                    fontSize: 26.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    lineHeight: 1.0,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .titleLargeIsCustom,
                                  ),
                            ),
                            Text(
                              'คิว',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelSmallFamily,
                                    color: Color(0xCCFFFFFF),
                                    fontSize: 9.0,
                                    letterSpacing: 0.0,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              isReady ? 'ถึงคิวของคุณแล้ว!' : 'กำลังจัดทำ',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .bodyLargeFamily,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .bodyLargeIsCustom,
                                  ),
                            ),
                          ),
                          SizedBox(width: 8.0),
                          Container(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 3.0, 8.0, 3.0),
                            decoration: BoxDecoration(
                              color:
                                  FlutterFlowTheme.of(context).primaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Text(
                              '#${widget.myQueue}',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelSmallFamily,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontSize: 11.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w700,
                                    useGoogleFonts: !FlutterFlowTheme.of(context)
                                        .labelSmallIsCustom,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 4.0, 0.0, 0.0),
                        child: Text(
                          isReady
                              ? 'รับเครื่องดื่มได้เลย'
                              : '$_countUp · $_etaStr',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FlutterFlowTheme.of(context)
                              .bodyLarge
                              .override(
                                fontFamily:
                                    FlutterFlowTheme.of(context).bodyLargeFamily,
                                color: FlutterFlowTheme.of(context).primary,
                                fontSize: 17.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w800,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .bodyLargeIsCustom,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.0),
                Stack(
                  alignment: AlignmentDirectional(0.0, 0.0),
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
  }
}
