import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'product_component_new_model.dart';
export 'product_component_new_model.dart';

class ProductComponentNewWidget extends StatefulWidget {
  const ProductComponentNewWidget({
    super.key,
    required this.data,
    required this.ontapcontain,
    required this.ontapfav,
  });

  final CategformodelStruct? data;
  final Future Function()? ontapcontain;
  final Future Function()? ontapfav;

  @override
  State<ProductComponentNewWidget> createState() =>
      _ProductComponentNewWidgetState();
}

class _ProductComponentNewWidgetState extends State<ProductComponentNewWidget> {
  late ProductComponentNewModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductComponentNewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional(1.0, -1.0),
      children: [
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.ontapcontain?.call();
          },
          child: Container(
            width: 186.0,
            height: 249.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              boxShadow: [
                BoxShadow(
                  blurRadius: 4.0,
                  color: Color(0x19000000),
                  offset: Offset(
                    0.0,
                    2.0,
                  ),
                )
              ],
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: Image.network(
                valueOrDefault<String>(
                  widget.data?.image,
                  'dxadsd',
                ),
                width: double.infinity,
                height: 249.0,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
