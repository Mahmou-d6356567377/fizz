import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/home/screens/home_screen.dart';
import 'package:fizz/presentation/views/orders/orders.dart';
import 'package:fizz/presentation/views/profile/profile_screen.dart';
import 'package:fizz/presentation/views/wallet/screens/wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavBarScreen extends StatefulWidget {
  @override
  _NavBarScreenState createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectedIndex = 0;

  final List<String> _icons = [
    ConstText.home,
    ConstText.wallet,
    ConstText.material,
    ConstText.perosn,
  ];

  final List<Widget> _screens = [
    HomeScreen(),
    Orders(),
    Wallet(),
     ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_icons.length, (index) {
            final bool isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Transform.translate(
                offset: isSelected ? Offset(0, -40) : Offset(0, 0),

                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: EdgeInsets.all(isSelected ? 15 : 0),

                  decoration:
                      isSelected
                          ? BoxDecoration(
                            border: Border.all(
                              color: Colors.white, 
                              width: 4, 
                            ),
                            color: ConstColors.lightgreen,
                            shape: BoxShape.circle,
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 6,
                            //     offset: Offset(0, 3),
                            //   ),
                            // ],
                          )
                          : null,
                  child: SvgPicture.asset(
                    _icons[index],
                    height: 26,
                    width: 26,
                    colorFilter: ColorFilter.mode(
                      isSelected ? ConstColors.darkgrey : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
