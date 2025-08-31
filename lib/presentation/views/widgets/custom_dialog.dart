import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class SuccessDialog extends StatelessWidget {
  final String title;
  final String mainbuttontitle;
  final String img;
  final String description;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const SuccessDialog({
    Key? key,
    required this.title,
    required this.description,
    required this.onConfirm,
    required this.onCancel, required this.mainbuttontitle,required this.img,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circle Check Icon
            Image.asset(img),
            const SizedBox(height: 16),

            // Title text
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Description text
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),

            const SizedBox(height: 24),

            // Confirm button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColors.lightgreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: onConfirm,
                child: Text(mainbuttontitle, style: ConstFonts.sstnormaldark),
              ),
            ),

            const SizedBox(height: 8),

            // Cancel button
            TextButton(
              onPressed: onCancel,
              child: Text(
                "إلغاء",
                style: ConstFonts.sstnormallight.copyWith(
                  color: ConstColors.midgrey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
