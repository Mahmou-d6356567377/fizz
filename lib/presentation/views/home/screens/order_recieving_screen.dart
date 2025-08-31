import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/home/widgets/address_card.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/home/widgets/custom_cart_element.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:fizz/presentation/views/widgets/custom_dialog.dart';
import 'package:flutter/material.dart';

class OrderRecievingScreen extends StatelessWidget {
  const OrderRecievingScreen({super.key, required this.isadmin});
  final bool isadmin;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),
          Column(
            children: [
              SizedBox(height: 60),
              CustomAppBar(title:isadmin? 'تسليم' : 'استلام', showNotification: false,),
              AddressCard(),

              Expanded(
                child: Container(
                  margin: EdgeInsets.all(12),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: 19,
                          itemBuilder: (context, index) {
                            return CustomCartElement();
                          },
                          separatorBuilder: (context, index) => const Divider(),
                        ),
                      ),
                      SizedBox(height: 20),

                      Text('المبلغ', style: ConstFonts.sstnormaldark),
                      Text(
                        'تم الدفع بالفيزة',
                        style: ConstFonts.sstnormalblack16,
                      ),
                      SizedBox(height: 10),
                      Text('التعليقات', style: ConstFonts.sstnormaldark),
                      SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 20,
                ),
                child: CustomButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder:
                          (context) => SuccessDialog(
                            title: 'هل توكد استلام الطلب',
                            description: '#1231212',
                            onConfirm: () {},
                            onCancel: () {
                              Navigator.pop(context);
                            },
                            mainbuttontitle: 'تاكيد',
                            img: ConstText.dialog2img,
                          ),
                    );
                  },
                  title:isadmin? 'تسليم' : 'استلام',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
