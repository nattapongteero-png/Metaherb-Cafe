import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:u_i_library_3c2hbt/index.dart' as $u_i_library_3c2hbt;

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $u_i_library_3c2hbt.initializeRoutes(
    homePageWidgetName: 'u_i_library_3c2hbt.HomePage',
    homePageWidgetPath: 'homePage_u-i-library-3c2hbt',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) => appStateNotifier.showSplashImage
        ? Builder(
            builder: (context) => Container(
              color: Colors.transparent,
              child: Image.asset(
                'assets/images/Splash.png',
                fit: BoxFit.cover,
              ),
            ),
          )
        : LoginPageWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) => appStateNotifier.showSplashImage
            ? Builder(
                builder: (context) => Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/Splash.png',
                    fit: BoxFit.cover,
                  ),
                ),
              )
            : LoginPageWidget(),
        routes: [
          FFRoute(
            name: SplashPageWidget.routeName,
            path: SplashPageWidget.routePath,
            builder: (context, params) => SplashPageWidget(),
          ),
          FFRoute(
            name: OnbordingPageWidget.routeName,
            path: OnbordingPageWidget.routePath,
            builder: (context, params) => OnbordingPageWidget(),
          ),
          FFRoute(
            name: LoginPageWidget.routeName,
            path: LoginPageWidget.routePath,
            builder: (context, params) => LoginPageWidget(),
          ),
          FFRoute(
            name: ProductdetailsPageWidget.routeName,
            path: ProductdetailsPageWidget.routePath,
            builder: (context, params) => ProductdetailsPageWidget(
              details: params.getParam(
                'details',
                ParamType.DataStruct,
                isList: false,
                structBuilder: CategformodelStruct.fromSerializableMap,
              ),
            ),
          ),
          FFRoute(
            name: OrderdetailPageWidget.routeName,
            path: OrderdetailPageWidget.routePath,
            builder: (context, params) => OrderdetailPageWidget(),
          ),
          FFRoute(
            name: CoffeePageWidget.routeName,
            path: CoffeePageWidget.routePath,
            builder: (context, params) => CoffeePageWidget(
              name: params.getParam(
                'name',
                ParamType.String,
              ),
            ),
          ),
          FFRoute(
            name: BakeryPageWidget.routeName,
            path: BakeryPageWidget.routePath,
            builder: (context, params) => BakeryPageWidget(
              name: params.getParam(
                'name',
                ParamType.String,
              ),
            ),
          ),
          FFRoute(
            name: SearchPageWidget.routeName,
            path: SearchPageWidget.routePath,
            builder: (context, params) => SearchPageWidget(),
          ),
          FFRoute(
            name: BasketPageWidget.routeName,
            path: BasketPageWidget.routePath,
            builder: (context, params) => BasketPageWidget(),
          ),
          FFRoute(
            name: SearchResultPageWidget.routeName,
            path: SearchResultPageWidget.routePath,
            builder: (context, params) => SearchResultPageWidget(),
          ),
          FFRoute(
            name: CategoryDrinkPageWidget.routeName,
            path: CategoryDrinkPageWidget.routePath,
            builder: (context, params) => CategoryDrinkPageWidget(),
          ),
          FFRoute(
            name: MyorderPageWidget.routeName,
            path: MyorderPageWidget.routePath,
            builder: (context, params) => MyorderPageWidget(),
          ),
          FFRoute(
            name: HomePageWidget.routeName,
            path: HomePageWidget.routePath,
            builder: (context, params) => HomePageWidget(),
          ),
          FFRoute(
            name: BarListWidget.routeName,
            path: BarListWidget.routePath,
            builder: (context, params) => BarListWidget(),
          ),
          FFRoute(
            name: CategoryDessertPageWidget.routeName,
            path: CategoryDessertPageWidget.routePath,
            builder: (context, params) => CategoryDessertPageWidget(),
          ),
          FFRoute(
            name: ProductnewdetailsPageWidget.routeName,
            path: ProductnewdetailsPageWidget.routePath,
            builder: (context, params) => ProductnewdetailsPageWidget(
              details: params.getParam(
                'details',
                ParamType.DataStruct,
                isList: false,
                structBuilder: CategformodelStruct.fromSerializableMap,
              ),
            ),
          ),
          FFRoute(
            name: DiscountPageWidget.routeName,
            path: DiscountPageWidget.routePath,
            builder: (context, params) => DiscountPageWidget(
              name: params.getParam(
                'name',
                ParamType.String,
              ),
            ),
          ),
          FFRoute(
            name: RegisterPageWidget.routeName,
            path: RegisterPageWidget.routePath,
            builder: (context, params) => RegisterPageWidget(),
          ),
          FFRoute(
            name: PaymentWidget.routeName,
            path: PaymentWidget.routePath,
            builder: (context, params) => PaymentWidget(),
          ),
          FFRoute(
            name: SettingPageWidget.routeName,
            path: SettingPageWidget.routePath,
            builder: (context, params) => SettingPageWidget(),
          ),
          FFRoute(
            name: AddproductPageWidget.routeName,
            path: AddproductPageWidget.routePath,
            builder: (context, params) => AddproductPageWidget(),
          ),
          FFRoute(
            name: AddsubgroupPageWidget.routeName,
            path: AddsubgroupPageWidget.routePath,
            builder: (context, params) => AddsubgroupPageWidget(),
          ),
          FFRoute(
            name: AddsettingmorePageWidget.routeName,
            path: AddsettingmorePageWidget.routePath,
            builder: (context, params) => AddsettingmorePageWidget(),
          ),
          FFRoute(
            name: AddgroupPageWidget.routeName,
            path: AddgroupPageWidget.routePath,
            builder: (context, params) => AddgroupPageWidget(),
          ),
          FFRoute(
            name: AddholidayPageWidget.routeName,
            path: AddholidayPageWidget.routePath,
            builder: (context, params) => AddholidayPageWidget(),
          ),
          FFRoute(
            name: AddtimetakeorderPageWidget.routeName,
            path: AddtimetakeorderPageWidget.routePath,
            builder: (context, params) => AddtimetakeorderPageWidget(),
          ),
          FFRoute(
            name: AddsbannerPageWidget.routeName,
            path: AddsbannerPageWidget.routePath,
            builder: (context, params) => AddsbannerPageWidget(),
          ),
          FFRoute(
            name: $u_i_library_3c2hbt.HomePageWidget.routeName,
            path: $u_i_library_3c2hbt.HomePageWidget.routePath,
            builder: (context, params) => $u_i_library_3c2hbt.HomePageWidget(),
          )
        ].map((r) => r.toRoute(appStateNotifier)).toList(),
      ),
    ].map((r) => r.toRoute(appStateNotifier)).toList(),
  );
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo {
    final possibleKeys = [
      '__transition_info__',
      '__transition_info__u_i_library_3c2hbt'
    ];
    for (final key in possibleKeys) {
      if (extraMap.containsKey(key)) {
        return extraMap[key] as TransitionInfo;
      }
    }
    return TransitionInfo.appDefault();
  }
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
