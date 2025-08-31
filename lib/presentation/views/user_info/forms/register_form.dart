
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({
    super.key,
    required this.phonenumcontroller,
    required this.emailcontroller,
    required this.passwordcontroller,
    required this.confirmcontroller,
  });

  final TextEditingController phonenumcontroller;
  final TextEditingController emailcontroller;
  final TextEditingController passwordcontroller;
  final TextEditingController confirmcontroller;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          hintText: 'رقم الجوال',
          icon: Icons.phone,
          controller: phonenumcontroller,
        ),
        CustomTextField(
          hintText: 'الايميل',
          icon: Icons.email_rounded,
          controller: emailcontroller,
        ),
        CustomTextField(
          hintText: 'كلمة المرور',
          icon: Icons.lock,
          controller: passwordcontroller,
        ),
        CustomTextField(
          hintText: 'تأكيد كلمة المرور',
          icon: Icons.lock,
          controller: confirmcontroller,
        ),
      ],
    );
  }
}
