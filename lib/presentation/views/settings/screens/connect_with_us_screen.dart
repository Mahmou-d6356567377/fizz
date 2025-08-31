import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_text_field2.dart';
import 'package:flutter/material.dart';

class ConnectWithUsScreen extends StatefulWidget {
  const ConnectWithUsScreen({super.key});

  @override
  State<ConnectWithUsScreen> createState() => _ConnectWithUsScreenState();
}

class _ConnectWithUsScreenState extends State<ConnectWithUsScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // ✅ Do your send logic here
      print("Phone: ${phoneController.text}");
      print("Email: ${emailController.text}");
      print("Message: ${messageController.text}");

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("تم الإرسال بنجاح ✅")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          const VectorBackGround(),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Form(
                key: _formKey, // ✅ attach form key
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    const CustomAppBar(title: 'عن التطبيق', showMenu: false),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: Image.asset(
                              ConstText.applogo2,
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: 150,
                              fit: BoxFit.contain,
                            ),
                          ),
                      
                          // Phone
                          CustomTextField2(
                            controller: phoneController,
                            hint: "رقم الجوال",
                            obscure: false,
                            align: TextAlign.right,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "الرجاء إدخال رقم الجوال";
                              }
                              if (value.length < 10) {
                                return "رقم الجوال غير صالح";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                      
                          // Email
                          CustomTextField2(
                            controller: emailController,
                            hint: "البريد الالكتروني",
                            obscure: false,
                            align: TextAlign.right,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "الرجاء إدخال البريد الإلكتروني";
                              }
                              if (!RegExp(
                                r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                              ).hasMatch(value)) {
                                return "البريد الإلكتروني غير صالح";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                      
                          // Message
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: messageController,
                              textAlign: TextAlign.right,
                              maxLines: 6,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "الرجاء إدخال الرسالة";
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'الرسالة',
                                hintStyle: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                      
                          SizedBox(height: height * 0.05),
                      
                          CustomButton(
                            onPressed: _submitForm,
                            title: 'ارسال الان',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
