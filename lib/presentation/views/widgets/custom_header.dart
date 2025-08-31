
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: SvgPicture.asset(ConstText.vector1),
            ),
            Image.asset(ConstText.packing),
          ],
        ),
      ],
    );
  }
}



