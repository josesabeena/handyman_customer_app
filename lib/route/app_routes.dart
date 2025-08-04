import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../modules/auth/view/loginView.dart';
import '../splashScreen/splashScreen.dart';
import 'route_path.dart';

class AppRoute {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePath.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case RoutePath.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      /* case RoutePath.signup:
        return PageTransition(
          child: SignupScreen(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
        );
      case RoutePath.forgotPassword:
        return PageTransition(
          child: ForgotPasswordScreen(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
        );
      case RoutePath.paymentDashboard:
        return PageTransition(
          child: PaymentDashBoard(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
        );
      case RoutePath.rentalPaymentScreen:
        return PageTransition(
          child: RentalPaymentScreen(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
        );
      case RoutePath.electricCityPaymentScreen:
        ElectricityPaymentScreenArgument electricityPaymentScreenArgument =
            settings.arguments as ElectricityPaymentScreenArgument;

        return PageTransition(
          child: ElectricityPaymentScreen(
            electricityPaymentScreenArgument: electricityPaymentScreenArgument,
          ),
          type: PageTransitionType.rightToLeft,
          duration: Duration(milliseconds: 500),
        ); */
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
