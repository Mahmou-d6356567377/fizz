import 'package:fizz/presentation/views/profile/widgets/profile_info_item.dart';
import 'package:flutter/material.dart';

class RegisterInfoCard extends StatelessWidget {
  const RegisterInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60.0),
      child: Column(
        children: [
          ProfileInfoItem(
            hintText: 'رقم الجوال',
            icon: Icons.phone,
          ),
          ProfileInfoItem(
            hintText: 'الايميل',
            icon: Icons.email_rounded,
          ),
          ProfileInfoItem(
            hintText: 'كلمة المرور',
            icon: Icons.lock,
          ),
          ProfileInfoItem(
            hintText: 'تأكيد كلمة المرور',
            icon: Icons.lock,
          ),
        ],
      ),
    );
  }
}
