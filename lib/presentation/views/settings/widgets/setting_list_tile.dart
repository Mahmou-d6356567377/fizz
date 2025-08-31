
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class SettingListTile extends StatelessWidget {
  const SettingListTile({
    super.key, required this.title, this.onTap,
  });

final String title;
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListTile(
          title:  Text(title, style: ConstFonts.sstnormalblack16),
          trailing: const Icon(Icons.arrow_forward_ios, size: 20,),
          onTap: onTap,
        ),
      ),
    );
  }
}