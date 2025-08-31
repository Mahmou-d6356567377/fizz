import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class DoubleTextedRow extends StatelessWidget {
  const DoubleTextedRow({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(subtitle, style: ConstFonts.sstnormalblack16),
          Text(title, style: ConstFonts.sstnormaldark),
        ],
      ),
    );
  }
}
