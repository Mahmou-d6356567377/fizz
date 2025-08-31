import 'package:fizz/core/consts/const_fonts.dart';
import 'package:fizz/core/consts/const_text.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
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
                  CustomAppBar(title: ' عن التطبيق', showMenu: false,),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Image.asset(
                      ConstText.applogo2,
                      width: MediaQuery.of(context).size.width * 0.7, 
                      height: 150, 
                      fit: BoxFit.contain,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        'هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق. إذا كنت تحتاج إلى عدد أكبر من الفقرات يتيح لك مولد النص العربى زيادة عدد الفقرات كما تريد، النص لن يبدو مقسما ولا يحوي أخطاء لغوية، مولد النص العربى مفيد لمصممي المواقع على وجه الخصوص، حيث يحتاج العميل فى كثير من الأحيان أن يطلع على صورة حقيقية لتصميم الموقع. ومن هنا وجب على المصمم أن يضع نصوصا مؤقتة على التصميم ليظهر للعميل ',
                        style: ConstFonts.sstnormaldark,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.05),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                      SvgPicture.asset(ConstText.x, width: 50, height: 50,),
                      SvgPicture.asset(ConstText.whatsapp, width: 50, height: 50,),
                      SvgPicture.asset(ConstText.facebook, width: 50, height: 50,),
                      SvgPicture.asset(ConstText.insta, width: 50, height: 50,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
