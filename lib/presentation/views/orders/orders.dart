import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/presentation/views/orders/widgets/order_item.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const VectorBackGround(),
          SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: 'الطلبات'),

                // Tabs
                TabBar(
                  controller: _tabController,
                  indicatorColor: Colors.red,
                  labelColor: Colors.red,
                  dividerColor: Colors.transparent,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: ConstFonts.sstnormaldark,
                  tabs: const [
                    Tab(text: "الطلبات الحالية"),
                    Tab(text: "الطلبات المنتهية"),
                  ],
                ),

                // Tab Content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Current Orders Tab
                      ListView.builder(
                        itemBuilder:
                            (context, index) => OrderItem(
                              status: "في الطريق",
                              statusColor: Colors.green,
                              orderNumber: "#545454",
                              orderAddress: "مخزن السلام",
                              deliveryAddress: "محمد عباس",
                              date: "15-04-2024 / 20:15",
                            ),
                        itemCount: 15,
                        shrinkWrap: true,
                      ),

                      Center(
                        child: Text(
                          "لا يوجد طلبات منتهية",
                          style: ConstFonts.sstnormaldark,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
