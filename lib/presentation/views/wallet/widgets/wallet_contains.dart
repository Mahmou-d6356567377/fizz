import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class WalletContains extends StatelessWidget {
  const WalletContains({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Today
        Expanded(
          child: Column(
            children: [
              Text("هذا اليوم", style: ConstFonts.sstnormalblack16),
              SizedBox(height: 4),
              Text(
                "10.00",
                style: ConstFonts.sstnormalblack16.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
            ],
          ),
        ),

        // Divider
        Container(width: 1, height: 30, color: Colors.black),

        Expanded(
          child: Column(
            children: [
              Text("هذا الاسبوع", style: ConstFonts.sstnormalblack16),
              SizedBox(height: 4),
              Text(
                "10.00",
                style: ConstFonts.sstnormalblack16.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
            ],
          ),
        ),

        Container(width: 1, height: 30, color: Colors.black),

        // This month
        Expanded(
          child: Column(
            children: [
              Text("هذا الشهر", style: ConstFonts.sstnormalblack16),
              SizedBox(height: 4),
              Text(
                "50.00",
                style: ConstFonts.sstnormalblack16.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
