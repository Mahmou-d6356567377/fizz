import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                        'تسجيل الدخول',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: ConstText.appfont,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Email / Phone field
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

                      // Password field
                      CustomTextField(
                        controller: passwordController,
                        hintText: "كلمة المرور",
                        icon: Icons.lock,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "الرجاء إدخال كلمة المرور";
                          }
                          if (value.length < 6) {
                            return "كلمة المرور يجب أن تكون 6 أحرف على الأقل";
                          }
                          return null;
                        },
                      ),

                      // Forgot password + Remember me row
                      Row(
                        children: [
                          TextButton(
                            onPressed: () {
                              GoRouter.of(context)
                                  .push(Routers.forgetpasswordscreen);
                            },
                            child: const Text(
                              'نسيت كلمة المرور؟',
                              style: TextStyle(fontFamily: ConstText.appfont),
                            ),
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'تذكرنى',
                              style: TextStyle(fontFamily: ConstText.appfont),
                            ),
                          ),
                          const CircleAvatar(
                            radius: 10,
                            backgroundColor: Color(0xffAFAFAF),
                          ),
                        ],
                      ),

                      // Login button
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              debugPrint("Email: ${emailController.text}");
                              debugPrint("Password: ${passwordController.text}");
                            }
                          },
                          title: 'دخول الان',
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Sign up row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              // Handle sign up action
                            },
                            child: const Text(
                              'انشاء حساب جديد',
                              style: TextStyle(
                                fontFamily: ConstText.appfont,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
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
