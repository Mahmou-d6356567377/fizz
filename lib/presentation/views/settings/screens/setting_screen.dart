import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/settings/widgets/setting_list_tile.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  SizedBox(height: height * 0.1),
                  Image.asset(
                    ConstText.applogo2,
                    width:
                        MediaQuery.of(context).size.width *
                        0.7, // 70% of screen width
                    height: 130, // fixed height so it won’t overflow
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 60),
                  SettingListTile(
                    title: 'سياسة الخصوصية',
                    onTap: () {
                      GoRouter.of(context).push(Routers.privacypolicyscreen);
                    },
                  ),
                  const SizedBox(height: 15),
                  SettingListTile(
                    title: ' الشروط والاحكام',
                    onTap: () {
                      GoRouter.of(context).push(Routers.rulesscreen);
                    },
                  ),
                  const SizedBox(height: 15),
                  SettingListTile(title: 'تواصل معنا', onTap: () {GoRouter.of(context).push(Routers.connectwithusscreen);}),
                  const SizedBox(height: 15),
                  SettingListTile(title: ' عن التطبيق', onTap: () {GoRouter.of(context).push(Routers.aboutappscreen);}),
                  const SizedBox(height: 15),
                  SettingListTile(title: 'حذف الحساب', onTap: () {}),
                  const SizedBox(height: 15),
                  SettingListTile(title: 'تسجيل الخروج ', onTap: () {}),
                  const SizedBox(height: 50),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.cancel, color: Color(0xffff0000)),
                    iconSize: 50,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
