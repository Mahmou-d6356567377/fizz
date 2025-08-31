import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/wallet/widgets/wallet_contains.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class Wallet extends StatelessWidget {
  const Wallet({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                CustomAppBar(title: 'المحفظه'),
                SizedBox(height: screenHeight * 0.09),
                SvgPicture.asset(ConstText.walletcard),

                SizedBox(height: screenHeight * 0.05),
                Text("الاجمالى", style: ConstFonts.sstnormalblack16),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    text: '120.00 ',
                    style: ConstFonts.sstnormalred20.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                    children: [
                      TextSpan(
                        text: 'جنيه',
                        style: ConstFonts.sstnormalred20.copyWith(
                          fontWeight: FontWeight.normal,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                WalletContains(),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: CustomButton(
                    onPressed: () {
                      GoRouter.of(context).push(Routers.moneywithdrowal);
                    },
                    title: 'سحب الرصيد',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
