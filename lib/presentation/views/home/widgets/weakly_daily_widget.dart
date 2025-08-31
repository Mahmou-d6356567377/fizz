import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

class WeeklyDailyStatsWidget extends StatelessWidget {
  const WeeklyDailyStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality( // RTL for Arabic layout
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatBox('هذا اليوم', '5'),
            _buildStatBox('هذا الاسبوع', '20'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: ConstColors.rose,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: ConstFonts.sstnormallight.copyWith(fontWeight: FontWeight.bold , fontSize: 18),
            ),
            Text(
              value,
              style: ConstFonts.sstnormallight.copyWith(fontWeight: FontWeight.bold , fontSize: 50),
            ),
          ],
        ),
      ),
    );
  }
}