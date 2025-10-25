import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'daily_reflection_widget.dart' show DailyReflectionWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DailyReflectionModel extends FlutterFlowModel<DailyReflectionWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Reflection widget.
  FocusNode? reflectionFocusNode;
  TextEditingController? reflectionTextController;
  String? Function(BuildContext, String?)? reflectionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    reflectionFocusNode?.dispose();
    reflectionTextController?.dispose();
  }
}
