import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';

/// Reusable Order Card Widget
class OrderItem extends StatelessWidget {
  final String status;
  final Color statusColor;
  final String orderNumber;
  final String orderAddress;
  final String deliveryAddress;
  final String date;

  const OrderItem({
    Key? key,
    required this.status,
    required this.statusColor,
    required this.orderNumber,
    required this.orderAddress,
    required this.deliveryAddress,
    required this.date,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                status,
                style: ConstFonts.sstnormaldark.copyWith(color: statusColor,
              ),),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    orderNumber,
                    style: ConstFonts.sstnormaldark,
                  ),
                   Text("رقم الطلب", style: ConstFonts.sstnormaldark),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    orderAddress,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: ConstFonts.sstnormaldark,
                  ),
                  Spacer(),
                   Text("عنوان الطلب", style: ConstFonts.sstnormaldark),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    deliveryAddress,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: ConstFonts.sstnormaldark,
                  ),
                  Spacer(),
                   Text("عنوان التوصيل", style: ConstFonts.sstnormaldark,),
                ],
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(date, style: ConstFonts.sstnormaldark),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
