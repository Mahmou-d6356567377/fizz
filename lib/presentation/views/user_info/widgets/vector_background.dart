
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VectorBackGround extends StatelessWidget {
  const VectorBackGround({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.directional(
      top: 0,
      end: 0,
      textDirection: TextDirection.ltr,
      child: SvgPicture.asset(ConstText.vector1, fit: BoxFit.cover),
    );
  }
}