import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/user_info/widgets/custom_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InfoScreenheader extends StatelessWidget {
  const InfoScreenheader({super.key, required this.hight, required this.currentStep, required this.image});

  final double hight;
  final int currentStep;
  final String image;


  @override
  Widget build(BuildContext context) {
    List<String> imgs = [
      ConstText.infoscreen1,
      ConstText.infoscreen2,
      ConstText.infoscreen3,
    ];
    return SizedBox(
      // color: const Color(0xffFE696A),
      height: hight * 0.45,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(ConstText.vector1),
          ),
          Column(
            children: [
              SvgPicture.asset(imgs[currentStep]),
              Text('التسجيل', style: ConstFonts.sstnormalred20),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: CustomStepper(currentStep: currentStep),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
