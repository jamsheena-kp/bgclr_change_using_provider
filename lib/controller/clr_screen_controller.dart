import 'package:flutter/material.dart';

class ClrScreenController with ChangeNotifier {
  Color bgClr = Colors.white;

  void clrChange(Color clr) {
    bgClr = clr;
    notifyListeners();
  }
}
