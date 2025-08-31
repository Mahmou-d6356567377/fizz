import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class ProfileInfoItem extends StatelessWidget {
  final String hintText;
  final IconData icon;

  const ProfileInfoItem({
    super.key,
    required this.hintText,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: ConstColors.lightgrey,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                hintText,
                 textAlign: TextAlign.right,
                style:ConstFonts.sstnormaldark),
            )
          ),
          Container(
            height: 40,
            width: 1,
            color: Colors.grey.shade300, // Divider
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Icon(
              icon,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }
}
