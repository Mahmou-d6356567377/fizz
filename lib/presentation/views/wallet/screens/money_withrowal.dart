import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_text_field2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MoneyWithrowal extends StatelessWidget {
  const MoneyWithrowal({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          const VectorBackGround(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),
                  CustomAppBar(title: 'سحب الرصيد'),
                  SizedBox(height: screenHeight * 0.09),
                  SvgPicture.asset(ConstText.visaimg, height: 120),
              
                  SizedBox(height: screenHeight * 0.09),
              
                  // Card Holder Na,me
                  CustomTextField2(
                    hint: "اسم صاحب البطاقة",
                    align: TextAlign.right,
                  ),
              
                  // Card Number
                  CustomTextField2(
                    hint: "رقم البطاقة",
                    keyboardType: TextInputType.number,
                    align: TextAlign.right,
                  ),
              
                  // Row for MM / YY
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField2(
                          hint: "YY",
                          keyboardType: TextInputType.number,
                          align: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomTextField2(
                          hint: "MM",
                          keyboardType: TextInputType.number,
                          align: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
              
                  // CVV
                  CustomTextField2(
                    hint: "CVV",
                    keyboardType: TextInputType.number,
                    align: TextAlign.center,
                    obscure: true,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 50.0),
                    child: CustomButton(onPressed: () {}, title: 'سحب الان'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
