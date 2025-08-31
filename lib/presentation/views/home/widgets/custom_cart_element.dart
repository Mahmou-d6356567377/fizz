
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';

class CustomCartElement extends StatelessWidget {
  const CustomCartElement({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        'بوكس مغلق حجم 3*4',
        style: ConstFonts.sstnormalblack16,
      ),
      subtitle: Text(
        'الوزن: 50 كيلو',
        style: ConstFonts.sstnormalblack16,
      ),
      trailing: Text(
        'الكمية: 1',
        style: ConstFonts.sstnormalblack16,
      ),
      leading: CircleAvatar(
        radius: 30,
        backgroundColor: Colors.grey[200],
        backgroundImage: const AssetImage(ConstText.persontest),
      ),
    );
  }
}