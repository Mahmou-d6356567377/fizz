import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/home/widgets/custom_cart_element.dart';
import 'package:fizz/presentation/views/home/widgets/delivery_tips.dart';
import 'package:fizz/presentation/views/home/widgets/order_detail_card.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/widgets/custom_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderDetailScreen extends StatelessWidget {
  static const Color lightgreen = Color(0xff33e8ca);

  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        children: [
          const SizedBox(height: 60),
          const CustomAppBar(title: 'تفاصيل الطلب'),
          const SizedBox(height: 10),

          // 🔹 Order detail cards
          ...List.generate(4, (_) => const OrderDetailCard()),

          const SizedBox(height: 20),

          // 🔹 Delivery, tips
          const DeliveryTips(),

          const SizedBox(height: 20),

          // 🔹 Items in the order (as ListView)
          SizedBox(
            height: 250,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: 2, // number of cart items
              itemBuilder: (context, index) {
                return CustomCartElement();
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
          ),

          const SizedBox(height: 30),

          // 🔹 Elevated Button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 30,
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder:
                          (context) => SuccessDialog(
                            img: ConstText.dialog2img,
                            title: "هل توكد بدء توصيل الطلب",
                            description: "#1231212",
                            onConfirm: () {
                              GoRouter.of(context).push(Routers.mapaddressingscreen);
                            },
                            onCancel: () {
                              Navigator.pop(context);
                            },
                            mainbuttontitle: "بدء الطلب",
                          ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightgreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text("إتمام الطلب", style: ConstFonts.sstnormallight),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
