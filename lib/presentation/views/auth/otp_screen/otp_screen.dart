import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:go_router/go_router.dart';

class OtpScreen extends StatefulWidget {
  OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _formKey = GlobalKey<FormState>();

  String otpCode = "";
  bool hasError = false;

  void validateOtp() {
    if (otpCode.length < 4) {
      setState(() {
        hasError = true; // mark underline as red
      });
    } else {
      setState(() {
        hasError = false;
      });
      GoRouter.of(context).push(Routers.newpasswordscreen);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("OTP Verified: $otpCode")));
    }
  }

  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // allows scroll when keyboard opens
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomHeader(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 25.0),
                        child: Text(
                          'كود الاسترجاع',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            fontFamily: ConstText.appfont,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 10,
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          'من فضلك ادخل الكود المرسل الى البريد الالكترونى او رقم الجوال لارسال رمز استرجاع كلمة المرور',
                          style: ConstFonts.sstnormallight,
                        ),
                      ),
                      // OTP field
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: OtpTextField(
                          numberOfFields: 4,
                          styles: [
                            ConstFonts.sstnormallight.copyWith(color: ConstColors.midgrey),
                            ConstFonts.sstnormallight.copyWith(color: ConstColors.midgrey),
                            ConstFonts.sstnormallight.copyWith(color: ConstColors.midgrey),
                            ConstFonts.sstnormallight.copyWith(color: ConstColors.midgrey),
                          ],
                          showFieldAsBox: false,
                          onCodeChanged: (String code) {
                            otpCode = code;
                          },
                          onSubmit: (String verificationCode) {
                            otpCode = verificationCode;
                            validateOtp();
                          },
                        ),
                      ),
                      // Verify button
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomButton(
                          onPressed: validateOtp,
                          title: 'ارسال الان',
                        ),
                      ),
                      const SizedBox(height: 15),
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
