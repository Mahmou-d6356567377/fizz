import 'package:fizz/presentation/views/home/widgets/noti_item.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  CustomAppBar(title: 'الاشعارات',showNotification: false,),

                  ListView.builder(
                    itemBuilder: (context, index) => NotificationItem(),
                    itemCount: 15,
                    shrinkWrap: true,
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
