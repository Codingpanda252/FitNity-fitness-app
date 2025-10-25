import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'food_calorie_widget.dart' show FoodCalorieWidget;
import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FoodCalorieModel extends FlutterFlowModel<FoodCalorieWidget> {
  ///  Local state fields for this page.

  String? barcode;

  ///  State fields for stateful widgets in this page.

  var barcodeValue = '';
  // Stores action output result for [Backend Call - API (get food info)] action in Button widget.
  ApiCallResponse? apiResultabn;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
