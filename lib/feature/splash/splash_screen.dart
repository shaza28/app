// lib/feature/splash/presentation/screens/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/routers.dart';
import 'package:movie_app/feature/authentication/presentation/cubit/auth_cubit.dart';
import '../../../core/resourses/app_colors.dart';
import '../../../core/resourses/app_images.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "/splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 🚀 نبدأ التحقق من الجلسة فوراً (يجب الانتظار قليلاً لإظهار الشعار)
    _navigateNext();
  }

  void _navigateNext() async {
    // 1. انتظار بسيط لإظهار الشعار
    await Future.delayed(const Duration(seconds: 2));

    // 2. 🎯 بدء عملية فحص الجلسة عبر الـ Cubit
    BlocProvider.of<AuthCubit>(context).checkInitialSession();
  }

  void _listener(BuildContext context, AuthState state) {
    // 🚦 التوجيه بناءً على حالة الـ Cubit
    if (state is AuthLoggedIn) {
      Navigator.pushReplacementNamed(context, AppRoutes.homeScreen);
    } else if (state is AuthLoggedOut) {
      // 💡 هنا يجب أن يكون لديك منطق التحقق من Onboarding
      // إذا لم يكن هناك Onboarding، نذهب للـ Login
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: _listener,
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: Column(
              children: [
                Spacer(),
                Image.asset(AppImages.logo, width: 150.w, height: 150.h),
                Spacer(),
                Center(
                  child: Image.asset(
                    AppImages.branding,
                    width: 200.w,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../core/resourses/app_colors.dart';
// import '../../../core/resourses/app_images.dart';
// import '../../../core/routers.dart';
// import '../../firebase/storage_service.dart';
//
// class SplashScreen extends StatefulWidget {
//   static const routeName = "/splash";
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateNext();
//   }
//
//   void _navigateNext() async {
//     await Future.delayed(const Duration(seconds: 2));
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
//
//     if (seenOnboarding) {
//       String? token = await StorageService.getToken();
//
//       Navigator.pushReplacementNamed(
//         context,
//         token == null
//             ? AppRoutes.login
//             : AppRoutes.homeScreen,
//       );
//     } else {
//       Navigator.pushReplacementNamed(context, AppRoutes.onBoarding);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.black,
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
//           child: Column(
//             children: [
//               Spacer(),
//               Image.asset(AppImages.logo, width: 150.w, height: 150.h),
//               Spacer(),
//               Center(
//                 child: Image.asset(
//                   AppImages.branding,
//                   width: 200.w,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }