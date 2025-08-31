import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// 🚀 CustomHeader stays at the top with no padding
              CustomHeader(),

              /// ✅ Apply padding only to the rest
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 25),
                      const Text(
                        'نسيت كلمة المرور',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: ConstText.appfont,
                        ),
                      ),

                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 10,
                        ),
                        child: Text(
                          'من فضلك ادخل البريد الالكترونى او رقم الجوال لارسال رمز استرجاع كلمة المرور',
                          style: ConstFonts.sstnormallight,
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: emailController,
                        hintText: "البريد الالكتروني او رقم الجوال",
                        icon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "الرجاء إدخال البريد الالكتروني أو رقم الجوال";
                          }
                          if (!value.contains('@') && value.length < 10) {
                            return "أدخل بريد صحيح أو رقم جوال صحيح";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),
                      CustomButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            debugPrint("Email: ${emailController.text}");
                            GoRouter.of(context).push(
                              Routers.otpscreen,
                              extra: {
                                'email': emailController.text,
                              },
                            );
                          }
                        },
                        title: 'ارسال الان',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
