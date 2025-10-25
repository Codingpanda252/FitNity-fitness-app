import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'signup_page_widget.dart' show SignupPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SignupPageModel extends FlutterFlowModel<SignupPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Register_name widget.
  FocusNode? registerNameFocusNode;
  TextEditingController? registerNameTextController;
  String? Function(BuildContext, String?)? registerNameTextControllerValidator;
  // State field(s) for Register_email widget.
  FocusNode? registerEmailFocusNode;
  TextEditingController? registerEmailTextController;
  String? Function(BuildContext, String?)? registerEmailTextControllerValidator;
  // State field(s) for Register_password widget.
  FocusNode? registerPasswordFocusNode;
  TextEditingController? registerPasswordTextController;
  late bool registerPasswordVisibility;
  String? Function(BuildContext, String?)?
      registerPasswordTextControllerValidator;
  // State field(s) for Register_confirm widget.
  FocusNode? registerConfirmFocusNode;
  TextEditingController? registerConfirmTextController;
  late bool registerConfirmVisibility;
  String? Function(BuildContext, String?)?
      registerConfirmTextControllerValidator;

  @override
  void initState(BuildContext context) {
    registerPasswordVisibility = false;
    registerConfirmVisibility = false;
  }

  @override
  void dispose() {
    registerNameFocusNode?.dispose();
    registerNameTextController?.dispose();

    registerEmailFocusNode?.dispose();
    registerEmailTextController?.dispose();

    registerPasswordFocusNode?.dispose();
    registerPasswordTextController?.dispose();

    registerConfirmFocusNode?.dispose();
    registerConfirmTextController?.dispose();
  }
}
