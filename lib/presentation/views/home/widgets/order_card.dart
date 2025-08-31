
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/home/widgets/double_texted_row.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routers.orderdetailscreen);
      },
      child: Container(
           padding: const EdgeInsets.all(16),
           margin: const EdgeInsets.symmetric(vertical: 10),
           decoration: BoxDecoration(
             color: Colors.white,
             borderRadius: BorderRadius.circular(20)
           ),
           child: Column(
             children:  [
              DoubleTextedRow(title: ': رقم الطلب', subtitle: '#123456'),
              DoubleTextedRow(title: ': تاريخ الطلب', subtitle: '12/12/2023'),
               DoubleTextedRow(title: 'حالة الطلب', subtitle: 'قيد المعالجة'),
             ],
           ),
         ),
    );
  }
}