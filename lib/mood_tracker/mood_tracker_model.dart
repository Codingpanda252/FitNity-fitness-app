import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'mood_tracker_widget.dart' show MoodTrackerWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MoodTrackerModel extends FlutterFlowModel<MoodTrackerWidget> {
  ///  Local state fields for this page.

  int? total = 0;

  int? positive = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for attachment widget.
  FocusNode? attachmentFocusNode;
  TextEditingController? attachmentTextController;
  String? Function(BuildContext, String?)? attachmentTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    attachmentFocusNode?.dispose();
    attachmentTextController?.dispose();
  }
}
