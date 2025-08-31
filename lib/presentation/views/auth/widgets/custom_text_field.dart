import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.obscureText = false, required this.controller, this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: ConstColors.lightgrey,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              validator: validator,
              controller: controller,
              obscureText: obscureText,
              textAlign: TextAlign.right, // RTL alignment
              decoration: InputDecoration(
                hintStyle: TextStyle( fontFamily: ConstText.appfont),
                hintText: hintText,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          ),
          Container(
            height: 40,
            width: 1,
            color: Colors.grey.shade300, // Divider
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Icon(
              icon,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }
}
