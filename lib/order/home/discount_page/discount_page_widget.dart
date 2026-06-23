import '/components/common_app_bar/common_app_bar_widget.dart';
import '/components/listcoffee/listcoffee_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'discount_page_model.dart';
export 'discount_page_model.dart';

class DiscountPageWidget extends StatefulWidget {
  const DiscountPageWidget({
    super.key,
    this.name,
  });

  final String? name;

  static String routeName = 'discountPage';
  static String routePath = 'discountPage';

  @override
  State<DiscountPageWidget> createState() => _DiscountPageWidgetState();
}

class _DiscountPageWidgetState extends State<DiscountPageWidget> {
  late DiscountPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DiscountPageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              wrapWithModel(
                model: _model.commonAppBarModel,
                updateCallback: () => safeSetState(() {}),
                child: CommonAppBarWidget(
                  name: 'ลดราคา',
                  color: false,
                  hidename: true,
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        16.0,
                        0,
                        24.0,
                      ),
                      primary: false,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      children: [
                        Builder(
                          builder: (context) {
                            final listcoffee = FFAppState()
                                .productsale
                                .toList()
                                .take(5)
                                .toList();

                            return MasonryGridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 1,
                              ),
                              crossAxisSpacing: 16.0,
                              mainAxisSpacing: 16.0,
                              itemCount: listcoffee.length,
                              padding: EdgeInsets.fromLTRB(
                                0,
                                0,
                                0,
                                0,
                              ),
                              shrinkWrap: true,
                              itemBuilder: (context, listcoffeeIndex) {
                                final listcoffeeItem =
                                    listcoffee[listcoffeeIndex];
                                return wrapWithModel(
                                  model: _model.listcoffeeModels.getModel(
                                    listcoffeeIndex.toString(),
                                    listcoffeeIndex,
                                  ),
                                  updateCallback: () => safeSetState(() {}),
                                  child: ListcoffeeWidget(
                                    key: Key(
                                      'Keyj5s_${listcoffeeIndex.toString()}',
                                    ),
                                    data: listcoffeeItem,
                                    showsale: true,
                                    ontapcontain: () async {},
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
