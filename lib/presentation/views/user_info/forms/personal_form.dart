
import 'package:fizz/presentation/views/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class PersonalForm extends StatelessWidget {
  const PersonalForm({
    super.key,
    required this.namecontroller,
    required this.nationalitycontroller,
    required this.citycontroller,
    required this.idcontroller,
    required this.birthyearcontroller,
    required this.gendercontroller,
  });

  final TextEditingController namecontroller;
  final TextEditingController nationalitycontroller;
  final TextEditingController citycontroller;
  final TextEditingController idcontroller;
  final TextEditingController birthyearcontroller;
  final TextEditingController gendercontroller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          hintText: 'الاسم',
          icon: Icons.person,
          controller: namecontroller,
        ),
        CustomTextField(
          hintText: 'الجنسيه',
          icon: Icons.people,
          controller: nationalitycontroller,
        ),
        CustomTextField(
          hintText: 'المدينة',
          icon: Icons.location_city,
          controller: citycontroller,
        ),
        CustomTextField(
          hintText: 'رقم الهوية / الاقامة',
          icon: Icons.person,
          controller: idcontroller,
        ),
        CustomTextField(
          hintText: 'سنة الميلاد',
          icon: Icons.book,
          controller: birthyearcontroller,
        ),
        CustomTextField(
          hintText: 'الجنس',
          icon: Icons.person,
          controller: gendercontroller,
        ),
      ],
    );
  }
}
