
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'config/theme/theme_manager.dart';
import 'core/resourses/router_manager.dart';
import 'core/routers.dart';
import 'feature/authentication/data/data_sources/remote/auth_api_remote_data_source.dart';
import 'feature/authentication/data/repository_impl/repository_impl.dart';
import 'feature/authentication/presentation/cubit/auth_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp( MovieApp());
}

class MovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 841),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) {
        String initialRoute = AppRoutes.splashScreen;

        return BlocProvider(
          create: (context) => AuthCubit(
              authRepository: AuthRepositoryImpl(
                  authApiRemoteDataSource: AuthApiRemoteDataSource()
              )
          ),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RoutesManager.router,
            initialRoute: initialRoute,
            theme: ThemeManager.light,
            darkTheme: ThemeManager.dark,
            locale: const Locale("en"),
            supportedLocales: const [Locale("en"), Locale("ar")],
          ),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resourses/router_manager.dart';
import 'package:movie_app/core/routers.dart';
import 'package:movie_app/feature/authentication/data/data_sources/remote/auth_api_remote_data_source.dart';
import 'package:movie_app/feature/authentication/data/repository_impl/repository_impl.dart';
import 'package:movie_app/feature/authentication/presentation/cubit/auth_cubit.dart';
import 'package:movie_app/feature/models/user_model.dart';
import 'config/theme/theme_manager.dart';
import 'firebase/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ❌ حذف await Firebase.initializeApp();

  // 💡 استبدال منطق Firebase بفحص المستخدم المخزن محلياً (Auto-Login)
  try {
    // محاولة تحميل بيانات المستخدم من الذاكرة المحلية
    UserModel.currentUser = await StorageService.loadUserData();

    if (UserModel.currentUser != null) {
      print("User data loaded successfully: ${UserModel.currentUser!.toJson()}");
    } else {
      print("No user data found in local storage (Not logged in).");
    }
  } catch (e, stackTrace) {
    print("Error loading user data from storage: $e");
    print(stackTrace);
  }

  runApp(BlocProvider(
      create:(context)=>AuthCubit(authRepository:AuthRepositoryImpl(authApiRemoteDataSource:AuthApiRemoteDataSource()) ) ,
      child: MovieApp()));
}

class MovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 841),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) {
        String initialRoute;

        // 💡 التحقق من المسار الأولي يعتمد الآن على ما تم تحميله في دالة main()
        if (UserModel.currentUser != null) {
          initialRoute = AppRoutes.homeScreen;
        } else {
          initialRoute = AppRoutes.register;
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateRoute: RoutesManager.router,
          initialRoute: initialRoute,
          theme: ThemeManager.light,
          darkTheme: ThemeManager.dark,
          locale: const Locale("en"),
          supportedLocales: const [Locale("en"), Locale("ar")],
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}*/
