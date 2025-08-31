import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/user_info/forms/car_form.dart';
import 'package:fizz/presentation/views/user_info/forms/register_form.dart';
import 'package:fizz/presentation/views/user_info/widgets/info_screen_header.dart';
import 'package:fizz/presentation/views/user_info/forms/personal_form.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  int currentstep = 1;
  final List<String> imgs = [
    ConstText.infoscreen1,
    ConstText.infoscreen2,
    ConstText.infoscreen3,
  ];
  final GlobalKey key = GlobalKey<FormState>();
  //personal controllers
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController nationalitycontroller = TextEditingController();
  final TextEditingController citycontroller = TextEditingController();
  final TextEditingController idcontroller = TextEditingController();
  final TextEditingController birthyearcontroller = TextEditingController();
  final TextEditingController gendercontroller = TextEditingController();

  //car controllers
  final TextEditingController cartypecontroller = TextEditingController();
  final TextEditingController carmodelcontroller = TextEditingController();
  final TextEditingController carnumbercontroller = TextEditingController();

  //register controllers
  final TextEditingController phonenumcontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController confirmcontroller = TextEditingController();

  @override
  void initState() {
    currentstep = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> forms = [
      PersonalForm(
        namecontroller: namecontroller,
        nationalitycontroller: nationalitycontroller,
        citycontroller: citycontroller,
        idcontroller: idcontroller,
        birthyearcontroller: birthyearcontroller,
        gendercontroller: gendercontroller,
      ),
      CarForm(
        cartypecontroller: cartypecontroller,
        carmodelcontroller: carmodelcontroller,
        carnumbercontroller: carnumbercontroller,
      ),
      RegisterForm(
        phonenumcontroller: phonenumcontroller,
        emailcontroller: emailcontroller,
        passwordcontroller: passwordcontroller,
        confirmcontroller: confirmcontroller,
      ),
    ];

    final hight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            InfoScreenheader(
              hight: hight,
              currentStep: currentstep,
              image: imgs[currentstep],
            ),

            Visibility(
              visible: currentstep != 3,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child:  SvgPicture.asset(currentstep == 0 ?ConstText.camerapicker : ConstText.licensepicker),
              ),
            ),

            Form(
              key: key,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: forms[currentstep],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25.0,
                vertical: 10,
              ),
              child: CustomButton(
                onPressed: () {
                  if (currentstep < 2) {
                    setState(() => currentstep++);
                  } else {
                    GoRouter.of(context).push(Routers.navbarscreen);
                  }
                },
                title: currentstep == 2 ? "تسجيل الآن" : "التالي",
              ),
            ),

            TextButton(
              onPressed: () {
                if (currentstep > 0) {
                  setState(() => currentstep--);
                }
              },
              child: Text(
                currentstep == 0 ? "لدى حساب" : "السابق",
                style: ConstFonts.sstnormalblack16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
