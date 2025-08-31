import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FinincialBalanceCard extends StatelessWidget {
  const FinincialBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
               Text(
                "ريال",
                style: ConstFonts.sstnormallight,
              ),
              const SizedBox(width: 4),
              Text(
                "70.20",
                style: ConstFonts.sstnormallight.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 15),
          
              SvgPicture.asset(
                ConstText.wallet,
                width: 30,
                height: 30,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Today
              Expanded(
                child: Column(
                  children:  [
                    Text(
                      "هذا اليوم",
                      style:ConstFonts.sstnormallight,
                    ),
                    SizedBox(height: 4),
                    Text(
                      "10.00",
                      style: ConstFonts.sstnormallight.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
              ),

              // Divider
              Container(width: 1, height: 30, color: Colors.white24),

              Expanded(
                child: Column(
                  children:  [
                    Text(
                      "هذا الاسبوع",
                      style: ConstFonts.sstnormallight,
                    ),
                    SizedBox(height: 4),
                    Text(
                      "10.00",
                      style: ConstFonts.sstnormallight.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
              ),

              Container(width: 1, height: 30, color: Colors.white24),

              // This month
              Expanded(
                child: Column(
                  children:  [
                    Text(
                      "هذا الشهر",
                      style: ConstFonts.sstnormallight,
                    ),
                    SizedBox(height: 4),
                    Text(
                      "50.00",
                      style: ConstFonts.sstnormallight.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
