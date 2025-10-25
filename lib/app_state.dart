import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  int _selectedMood = 0;
  int get selectedMood => _selectedMood;
  set selectedMood(int value) {
    _selectedMood = value;
  }

  Color _mood4 = Colors.transparent;
  Color get mood4 => _mood4;
  set mood4(Color value) {
    _mood4 = value;
  }

  Color _mood3 = Colors.transparent;
  Color get mood3 => _mood3;
  set mood3(Color value) {
    _mood3 = value;
  }

  Color _mood1 = Colors.transparent;
  Color get mood1 => _mood1;
  set mood1(Color value) {
    _mood1 = value;
  }

  Color _mood2 = Colors.transparent;
  Color get mood2 => _mood2;
  set mood2(Color value) {
    _mood2 = value;
  }
}

Color? _colorFromIntValue(int? val) {
  if (val == null) {
    return null;
  }
  return Color(val);
}
