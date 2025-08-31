
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class SingleTextedRow extends StatelessWidget {
  const SingleTextedRow({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [Text(title, style: ConstFonts.sstnormalblack16)],
    );
  }
}
