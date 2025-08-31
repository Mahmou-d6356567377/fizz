import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key,required this.onPressed, required this.title});

  final VoidCallback onPressed;
  final String title;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        textStyle: const TextStyle(
          fontSize: 20,
          fontFamily: ConstText.appfont,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Color(0xff33e8ca), // Background color
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: onPressed,
      child:  Text(title),
    );
  }
}
