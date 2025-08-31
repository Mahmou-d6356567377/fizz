
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/presentation/views/home/widgets/single_texted_row.dart';
import 'package:flutter/material.dart';

class DeliveryTips extends StatelessWidget {
  const DeliveryTips({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
    
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SingleTextedRow(title:  'عمولة التوصيل',
          ),
          const SizedBox(height: 5),
          Text('5 ريال',
            style:ConstFonts.sstnormalred20,
          ),
         
        ],
      ),
    );
  }
}