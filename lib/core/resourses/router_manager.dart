import 'package:flutter/material.dart';
import 'package:movie_app/core/routers.dart';
import 'package:movie_app/feature/home_screen/home.dart';
import 'package:movie_app/feature/on_boarding/on_boarding.dart';
import 'package:movie_app/feature/splash/splash_screen.dart';
import '../../feature/authentication/presentation/forget_password/forget_password.dart';
import '../../feature/authentication/presentation/login/login.dart';
import '../../feature/authentication/presentation/register/register.dart';

class RoutesManager {
  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splashScreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case AppRoutes.onBoarding:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());

      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => Register());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => Login());

      case AppRoutes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());

       case AppRoutes.forgetPassword:
        return MaterialPageRoute(builder: (_) => ForgetPassword());

      default:
        return null;
    }
  }
}