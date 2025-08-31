import 'package:fizz/presentation/views/auth/forget_password/forget_password.dart';
import 'package:fizz/presentation/views/auth/login/login.dart';
import 'package:fizz/presentation/views/auth/newpassword_screen/new_password_screen.dart';
import 'package:fizz/presentation/views/auth/otp_screen/otp_screen.dart';
import 'package:fizz/presentation/views/home/screens/map_addressing_screen.dart';
import 'package:fizz/presentation/views/home/screens/notification_screen.dart';
import 'package:fizz/presentation/views/home/screens/order_detail_screen.dart';
import 'package:fizz/presentation/views/home/screens/order_recieving_screen.dart';
import 'package:fizz/presentation/views/navBar/nav_bar.dart';
import 'package:fizz/presentation/views/settings/screens/about_app_screen.dart';
import 'package:fizz/presentation/views/settings/screens/connect_with_us_screen.dart';
import 'package:fizz/presentation/views/settings/screens/privacy_policy_screen.dart';
import 'package:fizz/presentation/views/settings/screens/rules_screen.dart';
import 'package:fizz/presentation/views/settings/screens/setting_screen.dart';
import 'package:fizz/presentation/views/user_info/info_screen.dart';
import 'package:fizz/presentation/views/wallet/screens/money_withrowal.dart';
import 'package:go_router/go_router.dart';

class Routers {
  static const  String login = '/login';
  static const  String forgetpasswordscreen = '/forgetpasswordscreen';
  static const  String otpscreen = '/otpscreen';
  static const  String newpasswordscreen = '/newpasswordscreen';
  static const  String infoscreen = '/infoscreen';
    static const  String notificationscreen = '/notificationscreen';
  static const  String navbarscreen = '/navbarscreen';
  static const  String orderdetailscreen = '/orderdetailscreen';
  static const  String mapaddressingscreen = '/mapaddressingscreen';
  static const  String orderrecievingscreen = '/orderrecievingscreen';
  static const  String moneywithdrowal = '/moneywithdrowal';
  static const  String settingscreen = '/settingscreen';
  static const  String privacypolicyscreen = '/privacypolicyscreen';
  static const  String rulesscreen = '/rulesscreen';
  static const  String aboutappscreen = '/aboutappscreen';
  static const  String connectwithusscreen = '/connectwithusscreen';

  static final GoRouter routes = GoRouter(
   initialLocation: mapaddressingscreen,
    routes: [
      GoRoute(
        path: login,
        builder: (context, state) =>  Login(),
      ),
      GoRoute(
        path: forgetpasswordscreen,
        builder: (context, state) =>  ForgetPasswordScreen(),
      ),
      GoRoute(
        path: otpscreen,
        builder: (context, state) =>  OtpScreen(),
      ),
      GoRoute(
        path: newpasswordscreen,
        builder: (context, state) =>  NewPasswordScreen(),
      ),
      GoRoute(
        path: infoscreen,
        builder: (context, state) =>  InfoScreen(),
      ),
      GoRoute(
        path: notificationscreen,
        builder: (context, state) =>  NotificationScreen(),
      ),
      GoRoute(
        path: navbarscreen,
        builder: (context, state) =>  NavBarScreen(),
      ),
       GoRoute(
        path: orderdetailscreen,
        builder: (context, state) =>  OrderDetailScreen(),
      ),
       GoRoute(
        path: mapaddressingscreen,
        builder: (context, state) =>  MapAddressingScreen(isadmin: false),
      ),

      GoRoute(
        path: orderrecievingscreen,
        builder: (context, state) =>  OrderRecievingScreen(isadmin: false),
      ),
      GoRoute(
        path: moneywithdrowal,
        builder: (context, state) =>  MoneyWithrowal(),
      ),
      GoRoute(path: settingscreen, builder: (context, state) =>  SettingScreen()),
      GoRoute(path: privacypolicyscreen, builder: (context, state) =>  PrivacyPolicyScreen()),
      GoRoute(path: rulesscreen, builder: (context, state) =>  RulesScreen()),
      GoRoute(path: aboutappscreen, builder: (context, state) =>  AboutAppScreen()),
      GoRoute(path: connectwithusscreen, builder: (context, state) =>  ConnectWithUsScreen()),
    ],  
  );
  
}