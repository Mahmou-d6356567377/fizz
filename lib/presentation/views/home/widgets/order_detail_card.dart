
import 'package:fizz/presentation/views/home/widgets/custom_list_tile.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OrderDetailCard extends StatelessWidget {
  const OrderDetailCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'عنوان الطلب',
            style: ConstFonts.sstnormalblack16,
          ),
          CustomListtile(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('الاتجاهات', style: ConstFonts.sstnormaldark),
              SvgPicture.asset(ConstText.direction),
              const SizedBox(width: 15),
              Text('اتصال', style: ConstFonts.sstnormaldark),
              SvgPicture.asset(ConstText.phonecall),
            ],
          )
        ],
      ),
    );
  }
}
