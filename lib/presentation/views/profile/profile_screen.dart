import 'package:fizz/presentation/views/profile/widgets/car_info_card.dart';
import 'package:fizz/presentation/views/profile/widgets/personal_info_card.dart';
import 'package:fizz/presentation/views/profile/widgets/register_info_card.dart';
import 'package:fizz/presentation/views/user_info/widgets/custom_stepper.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/user_info_listtile.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
    final PageController pageController = PageController(initialPage: 0);
    int currentStep = 0;
  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      setState(() {
        currentStep = pageController.page?.round() ?? 0;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                 SizedBox(height: screenHeight * 0.03),
                CustomAppBar(title: 'الرئيسية',),
                UserInfoListTile(),
                SizedBox(height: screenHeight * 0.04),
                CustomStepper(currentStep:currentStep),

                Expanded(child: PageView.builder(
                  itemCount: 3,
                  // physics: const NeverScrollableScrollPhysics(),
                  controller: pageController,
                  itemBuilder: (context, index) => index == 0 ? const PersonalInfoCard() : index == 1 ? const RegisterInfoCard() : const CarInfoCard(),),),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20),
                  child: CustomButton(onPressed: () {
                    pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeIn);
                  }, title: ' التالى'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}