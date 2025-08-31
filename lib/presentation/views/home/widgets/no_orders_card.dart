
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';

class NoOrdersCard extends StatelessWidget {
  const NoOrdersCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
             padding: const EdgeInsets.all(16),
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 10),
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(20)
             ),
             child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
               children:  [
                Image.asset(ConstText.noorder),
                const SizedBox(height: 10),
                Text('لا توجد طلبات حالياً', style: ConstFonts.sstnormalblack16,),
               ],
             ),
           );
  }
}
