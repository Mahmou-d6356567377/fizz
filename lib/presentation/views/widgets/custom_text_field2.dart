import 'package:flutter/material.dart';

class CustomTextField2 extends StatelessWidget {
  const CustomTextField2({super.key, required this.hint,  this.obscure = false, this.keyboardType, required this.align,  this.maxLength = 1, this.validator, this.controller, });
final String hint;
final bool obscure;
final TextInputType? keyboardType;
final TextAlign align;
final int maxLength;
final String? Function(String?)? validator;
final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
   
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 15),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextFormField(
          obscureText: obscure,
          validator: validator,
          controller: controller,
          keyboardType: keyboardType,
          textAlign: align,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

  }
