import 'package:fizz/presentation/views/profile/widgets/profile_info_item.dart';
import 'package:flutter/material.dart';

class PersonalInfoCard extends StatelessWidget {
  const PersonalInfoCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60.0),
      child: SingleChildScrollView(
        child: Column(
          children: const [
            ProfileInfoItem(
              hintText: 'الاسم',
              icon: Icons.person,
            ),
            ProfileInfoItem(
              hintText: 'الجنسيه',
              icon: Icons.people,
            ),
            ProfileInfoItem(
              hintText: 'المدينة',
              icon: Icons.location_city,
            ),
            ProfileInfoItem(
              hintText: 'رقم الهوية / الاقامة',
              icon: Icons.person,
            ),
            ProfileInfoItem(
              hintText: 'سنة الميلاد',
              icon: Icons.book,
            ),
            ProfileInfoItem(
              hintText: 'الجنس',
              icon: Icons.person,
            ),
          ],
        ),
      ),
    );
  }
}
