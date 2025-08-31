import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ConstFonts {
  static  TextStyle sstnormallight = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    fontFamily: ConstText.appfont,
    color: ConstColors.lightgrey,
  );

  static  TextStyle sstnormaldark = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    fontFamily: ConstText.appfont,
    color: ConstColors.darkgrey,
  );

   static  TextStyle sstnormalblack16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    fontFamily: ConstText.appfont,
    color: Colors.black,
  );

  static  TextStyle sstnormalred20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    fontFamily: ConstText.appfont,
    color: ConstColors.lightred,
  );
}