import 'package:provider/provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'flutter_flow/flutter_flow_util.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  final appState = FFAppState(); // Initialize FFAppState
  await appState.initializePersistedState();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (context) => appState,
      ),
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class MyAppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.path;
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();
  bool displaySplashImage = true;

  @override
  void initState() {
    super.initState();

    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);

    Future.delayed(Duration(milliseconds: 1000),
        () => safeSetState(() => _appStateNotifier.stopShowingSplashImage()));
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Menuorder',
      scrollBehavior: MyAppScrollBehavior(),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      themeMode: _themeMode,
      routerConfig: _router,
      // Responsive: บนจอใหญ่ (iPad / เว็บ) สเกล UI มือถือให้เต็มจอ — สัดส่วนเท่ากันทุกอย่าง
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        // มือถือ (จอแคบ) ใช้ตามปกติ
        if (mq.size.width <= 600.0) {
          return child ?? const SizedBox.shrink();
        }
        // จอใหญ่ (iPad): สเกลทั้ง UI ให้เต็มความกว้าง — รูป/ตัวอักษร/ระยะ ขยายตามสัดส่วนพร้อมกัน
        const designWidth = 440.0;
        // จำกัดความกว้างสูงสุดที่จะสเกล (กันจอกว้างมากเช่น desktop ขยายใหญ่เกิน)
        final fillWidth = mq.size.width > 1024.0 ? 1024.0 : mq.size.width;
        final scale = fillWidth / designWidth;
        final scaledHeight = mq.size.height / scale;
        final content = SizedBox(
          width: fillWidth,
          height: mq.size.height,
          child: FittedBox(
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: designWidth,
              height: scaledHeight,
              child: MediaQuery(
                data: mq.copyWith(
                  size: Size(designWidth, scaledHeight),
                  padding: mq.padding * (1 / scale),
                  viewPadding: mq.viewPadding * (1 / scale),
                  viewInsets: mq.viewInsets * (1 / scale),
                ),
                child: child ?? const SizedBox.shrink(),
              ),
            ),
          ),
        );
        // iPad (≤1024) เต็มจอ — จอกว้างกว่านั้นจัดกึ่งกลางบนพื้นเทา
        if (mq.size.width <= 1024.0) return content;
        return ColoredBox(
          color: const Color(0xFFE7EAE5),
          child: Center(child: content),
        );
      },
    );
  }
}
