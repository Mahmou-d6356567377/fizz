import 'package:fizz/presentation/views/home/widgets/finincial_balance_card.dart';
import 'package:fizz/presentation/views/home/widgets/order_card.dart';
import 'package:fizz/presentation/views/home/widgets/single_texted_row.dart';
import 'package:fizz/presentation/views/home/widgets/weakly_daily_widget.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/user_info_listtile.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  CustomAppBar(title: 'الرئيسية',),
                  UserInfoListTile(),
                  SingleTextedRow(title: 'اشعارات الطلبات'),
                  const SizedBox(height: 10),
                  ListView.builder(
                    itemBuilder: (context, index) => const OrderCard(),
                    itemCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                  ),
                  // NoOrdersCard(),
                  const SizedBox(height: 20),
                  SingleTextedRow(title: 'الطلبات'),
                  WeeklyDailyStatsWidget(), 
                  const SizedBox(height: 10),
                  SingleTextedRow(title: 'المحفظه'),
                  FinincialBalanceCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}