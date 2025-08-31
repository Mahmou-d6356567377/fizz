import 'package:fizz/presentation/views/profile/widgets/profile_info_item.dart';
import 'package:flutter/material.dart';

class CarInfoCard extends StatelessWidget {
  const CarInfoCard({
    super.key,
  });



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60.0),
      child: Column(
        children: [
          ProfileInfoItem(
            hintText: 'الاسم',
            icon: Icons.car_rental_rounded,
          ),
          ProfileInfoItem(
            hintText: 'الجنسيه',
            icon: Icons.car_rental,
          ),
          ProfileInfoItem(
            hintText: 'المدينة',
            icon: Icons.book,
          ),
          
        ],
      ),
    );
  }
}
