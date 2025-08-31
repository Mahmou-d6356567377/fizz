import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.showMenu = true,
    this.showNotification = true,
  });

  final String title;
  final bool showMenu;
  final bool showNotification;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Visibility(
          visible: showNotification,
          child: IconButton(
            onPressed: () {
              GoRouter.of(context).push(Routers.notificationscreen);
            },
            icon: const Icon(Icons.notifications),
          ),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: ConstFonts.sstnormalblack16.copyWith(fontSize: 20),
          ),
        ),
        Visibility(
          visible: showMenu,
          child: GestureDetector(
            onTap: (){
              GoRouter.of(context).push(Routers.settingscreen);
            },
            child: SvgPicture.asset(ConstText.menu),
          ),
        ),
      ],
    );
  }
}
