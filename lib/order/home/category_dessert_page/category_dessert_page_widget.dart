import '/components/categories_all_contain/categories_all_contain_widget.dart';
import '/components/common_app_bar/common_app_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'category_dessert_page_model.dart';
export 'category_dessert_page_model.dart';

class CategoryDessertPageWidget extends StatefulWidget {
  const CategoryDessertPageWidget({super.key});

  static String routeName = 'CategoryDessertPage';
  static String routePath = 'categoryDessertPage';

  @override
  State<CategoryDessertPageWidget> createState() =>
      _CategoryDessertPageWidgetState();
}

class _CategoryDessertPageWidgetState extends State<CategoryDessertPageWidget> {
  late CategoryDessertPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CategoryDessertPageModel());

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
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                primary: false,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                children: [
                  Stack(
                    children: [
                      Stack(
                        children: [
                          Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(0.0),
                              child: Image.asset(
                                'assets/images/background_sub.png',
                                width: double.infinity,
                                height: 368.0,
                                fit: BoxFit.cover,
                                alignment: Alignment(1.0, -1.0),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 56.0, 0.0, 0.0),
                            child: wrapWithModel(
                              model: _model.commonAppBarModel,
                              updateCallback: () => safeSetState(() {}),
                              child: CommonAppBarWidget(
                                name: 'เครื่องดื่ม',
                                color: false,
                                hidename: false,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 144.0, 0.0, 0.0),
                        child: Container(
                          width: double.infinity,
                          height: MediaQuery.sizeOf(context).height * 1.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Builder(
                              builder: (context) {
                                final catelist = functions
                                    .filtercatelist(
                                        'Drink', FFAppState().cateList.toList())
                                    .toList();

                                return MasonryGridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                  ),
                                  crossAxisSpacing: 16.0,
                                  mainAxisSpacing: 16.0,
                                  itemCount: catelist.length,
                                  padding: EdgeInsets.fromLTRB(
                                    0,
                                    24.0,
                                    0,
                                    24.0,
                                  ),
                                  shrinkWrap: true,
                                  itemBuilder: (context, catelistIndex) {
                                    final catelistItem =
                                        catelist[catelistIndex];
                                    return wrapWithModel(
                                      model: _model.categoriesAllContainModels
                                          .getModel(
                                        catelistIndex.toString(),
                                        catelistIndex,
                                      ),
                                      updateCallback: () => safeSetState(() {}),
                                      child: CategoriesAllContainWidget(
                                        key: Key(
                                          'Key1v3_${catelistIndex.toString()}',
                                        ),
                                        image: catelistItem.image,
                                        text: catelistItem.name,
                                        oncontainer: () async {
                                          context.pushNamed(
                                            CoffeePageWidget.routeName,
                                            queryParameters: {
                                              'name': serializeParam(
                                                catelistItem.name,
                                                ParamType.String,
                                              ),
                                            }.withoutNulls,
                                          );
                                        },
                                        ontext: () async {},
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
