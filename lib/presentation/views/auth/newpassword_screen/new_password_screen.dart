import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_dialog.dart';
import 'package:fizz/presentation/views/widgets/custom_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NewPasswordScreen extends StatelessWidget {
   NewPasswordScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ allows proper resizing
      body: SafeArea(
        child: Column(
          children: [
            /// 🚀 CustomHeader stays fixed on top (not padded, not scrollable)
            CustomHeader(),

            /// ✅ The rest scrolls when keyboard appears
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        'كلمة المرور الجديده',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: ConstText.appfont,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Email / Phone field
                      CustomTextField(
                        controller: passwordController,
                        hintText: "كلمة المرور",
                        icon: Icons.lock,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "الرجاء إدخال كلمة المرور";
                          }
                          if (!value.contains('@') && value.length < 10) {
                            return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
                          }
                          return null;
                        },
                      ),

                      // Password field
                      CustomTextField(
                        controller: passwordController2,
                        hintText: "تاكيد كلمة المرور",
                        icon: Icons.lock,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "الرجاء إدخال كلمة المرور";
                          }
                          if (value.length < 6) {
                            return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
                          }
                          if (value != passwordController.text) {
                            return "كلمة المرور غير متطابقة";
                          }
                          return null;
                        },
                      ),

                      // Forgot password + Remember me row
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate() &&
                                passwordController.text ==
                                    passwordController2.text) {
                              debugPrint(
                                "password: ${passwordController.text}",
                              );
                              debugPrint(
                                "Password2: ${passwordController2.text}",
                              );

                              showDialog(
                                context: context,
                                builder:
                                    (context) => SuccessDialog(
                                     img: ConstText.done,
                                      title: "تم تغيير كلمة المرور بنجاح",
                                      description: "بإمكانك تسجيل الدخول الآن",
                                      onConfirm: () {
                                        GoRouter.of(context).push(
                                          Routers.infoscreen,
                                        );
                                      },
                                      onCancel: () {
                                        Navigator.pop(context);
                                      }, mainbuttontitle: "دخول",
                                    ),
                              );
                            }
                          },
                          title: 'تغيير الان',
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Sign up row
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
