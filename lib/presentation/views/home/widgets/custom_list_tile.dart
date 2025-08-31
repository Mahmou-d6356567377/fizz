import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';

class CustomListtile extends StatelessWidget {
  const CustomListtile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end, // align text to right
              children: [
                Text('مخزن السلام', style: ConstFonts.sstnormaldark),
                Text(
                  'شارع سعد الدين امام الخديوى',
                  style: ConstFonts.sstnormaldark,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade200,
              child: Image.asset(
                ConstText.persontest,
                width: 50,
                height: 50,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
