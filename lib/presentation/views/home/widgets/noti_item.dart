import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: ConstColors.lightgrey2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('15/04/2024', style: ConstFonts.sstnormaldark),
                    Text(
                      'تغيير كلمة المرور',
                      style: ConstFonts.sstnormalblack16.copyWith(fontSize: 20),
                    ),
                  ],
                ),
                Text(
                  'تم تغير كلمة المرور بنجاح',
                  style: ConstFonts.sstnormaldark,
                ),
              ],
            ),
          ),
          Container(
            width: 2,
            height: 70,
            color: ConstColors.lightgrey2,
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),
          Icon(Icons.lock, color: ConstColors.lightred),
        ],
      ),
    );
  }
}
