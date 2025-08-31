import 'package:flutter/material.dart';

class CustomStepper extends StatelessWidget {
  final int currentStep;

  const CustomStepper({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      "المعلومات الشخصية",
      "معلومات السيارة",
      "معلومات التسجيل"
    ];

    return Row(
      children: List.generate(3, (index) {
        bool isActive = currentStep == index;
        return Expanded(
          child: Column(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: isActive ? Colors.red : Colors.grey[300],
                child: Text("${index + 1}", style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 6),
              Text(
                titles[index],
                style: TextStyle(
                  fontSize: 12,
                  color: isActive ? Colors.red : Colors.grey,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
