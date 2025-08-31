
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class CarForm extends StatelessWidget {
  const CarForm({
    super.key,
    required this.cartypecontroller,
    required this.carmodelcontroller,
    required this.carnumbercontroller,

  });

  final TextEditingController cartypecontroller;
  final TextEditingController carmodelcontroller;
  final TextEditingController carnumbercontroller;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          hintText: 'الاسم',
          icon: Icons.car_rental_rounded,
          controller: cartypecontroller,
        ),
        CustomTextField(
          hintText: 'الجنسيه',
          icon: Icons.car_rental,
          controller: carmodelcontroller,
        ),
        CustomTextField(
          hintText: 'المدينة',
          icon: Icons.book,
          controller: carnumbercontroller,
        ),
        
      ],
    );
  }
}
