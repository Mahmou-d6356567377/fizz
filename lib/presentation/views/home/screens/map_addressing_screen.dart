import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/home/widgets/address_card.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MapAddressingScreen extends StatelessWidget {
  const MapAddressingScreen({super.key, required this.isadmin});
  final bool isadmin ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(children: [
      VectorBackGround(),
      Column(children:  [
        SizedBox(height: 60),
        CustomAppBar(title:isadmin? 'توجه الى العميل' : 'اذهب الى عنوان الطلب'),
        Expanded(child: Container(
          margin: EdgeInsets.all(20),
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
          
        )),
        AddressCard(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0 , vertical: 20),
          child: CustomButton(onPressed: () {
            GoRouter.of(context).push(Routers.orderrecievingscreen);
          }, title: isadmin? 'الوصول الى العميل' : 'الوصول الى عنوان الطلب'),
        ),
      ])
      ]));
  }
}
