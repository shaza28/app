// lib/feature/authentication/presentation/cubit/auth_cubit.dart

import 'package:movie_app/feature/authentication/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../firebase/storage_service.dart';
import '../../../models/user_model.dart';
import '../../data/models/LoginRequest.dart';
import '../../data/models/ResgisterRequest.dart';


class AuthCubit extends Cubit <AuthState>{

  AuthCubit({required this.authRepository}):super(InitialState());

  final AuthRepository authRepository;

  // 🎯 الدالة المطلوبة لفحص الجلسة في شاشة البداية
  Future<void> checkInitialSession() async {
    // نستخدم loadUserData للحصول على بيانات المستخدم كاملة (بما فيها Token)
    UserModel? user = await UserModel.loadUserData();

    if (user != null && user.token != null) {
      // إذا وجد Token وبيانات، نعتبره مسجل دخول
      UserModel.currentUser = user;
      emit(AuthLoggedIn());
    } else {
      // إذا لم يوجد، نعتبره غير مسجل دخول
      emit(AuthLoggedOut());
    }
  }

  void register(RegisterRequest request ) async {
    try{
      emit(RegisterLoading());
      // 1. استقبال UserModel من الريبوزيتوري
      UserModel user = await authRepository.register(request);

      // 2. 🔑 حفظ الـ Token وبيانات المستخدم
      if (user.token != null) {
        await UserModel.saveUserData(user);
      }

      emit(RegisterSuccess());
    }catch(exception){
      emit(RegisterError(message:exception.toString()));
    }
  }

  void login(LoginRequest request ) async {
    try{
      emit(LoginLoading());
      // 1. استقبال UserModel من الريبوزيتوري
      UserModel user = await authRepository.login(request);

      // 2. 🔑 حفظ الـ Token وبيانات المستخدم
      if (user.token != null) {
        await UserModel.saveUserData(user);
      }

      emit(LoginSuccess());
    }catch(exception){
      emit(LoginError(message:exception.toString()));
    }
  }

  void loginWithGoogle(String idToken) async {
    try{
      emit(LoginLoading());
      // 1. استقبال UserModel من الريبوزيتوري
      UserModel user = await authRepository.loginWithGoogle(idToken);

      // 2. 🔑 حفظ الـ Token وبيانات المستخدم
      if (user.token != null) {
        await UserModel.saveUserData(user);
      }

      emit(LoginSuccess());
    }catch(exception){
      emit(LoginError(message:exception.toString()));
    }
  }

  Future<void> logout() async {
    // 🗑️ مسح بيانات المستخدم من الذاكرة المحلية
    await UserModel.clearUserData();
    // إذا كنتِ تستخدمين StorageService لمفتاح Token منفصل، قومي بمسحه أيضاً
    await StorageService.removeToken();

    emit(AuthLoggedOut());
  }
}


abstract class AuthState {}

class InitialState extends AuthState {}

// 🎯 حالات فحص الجلسة (لـ SplashScreen)
class AuthLoggedIn extends AuthState {}
class AuthLoggedOut extends AuthState {}

// 📝 حالات التسجيل
class RegisterLoading extends AuthState {}

class RegisterError extends AuthState {
  final String message;
  RegisterError({
    required this.message
  });
}
class RegisterSuccess extends AuthState {}

// 🔑 حالات تسجيل الدخول
class LoginLoading extends AuthState {}
class LoginError extends AuthState {
  final String message;
  LoginError({required this.message});
}
class LoginSuccess extends AuthState {}
/*
import 'package:movie_app/feature/authentication/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../firebase/storage_service.dart';
import '../../../models/user_model.dart';
import '../../data/models/LoginRequest.dart';
import '../../data/models/ResgisterRequest.dart';

class AuthCubit extends Cubit <AuthState>{

  AuthCubit({required this.authRepository}):super(InitialState());

  final AuthRepository authRepository;

  void register(RegisterRequest request ) async {
    try{emit(RegisterLoading());
    await authRepository.register(request);
    emit(RegisterSuccess());}catch(exception){
      emit(RegisterError(message:exception.toString()));
    }


  }

  void login(LoginRequest request ) async {
    try{emit(LoginLoading());
    await authRepository.login(request);
    emit(LoginSuccess());}catch(exception){
      emit(LoginError(message:exception.toString()));
    }


  }
  void loginWithGoogle(String idToken) async {
    try{
      emit(LoginLoading());
      await authRepository.loginWithGoogle(idToken);
      emit(LoginSuccess());
    }catch(exception){
      emit(LoginError(message:exception.toString()));
    }
  }


  Future<void> logout() async {
    await StorageService.removeToken();
    UserModel.currentUser = null;
    emit(AuthLoggedOut());
  }
}

*/




/*abstract class AuthState{}

class InitialState extends AuthState{}

class RegisterLoading extends AuthState{}

class RegisterError extends AuthState{
  final String message;
  RegisterError({
    required this.message
  });}
class RegisterSuccess extends AuthState{}

class LoginLoading extends AuthState{}
class LoginError extends AuthState{
  String message;
  LoginError({required this.message});
}
class LoginSuccess extends AuthState{}
class Aut extends AuthState{}
class AuthLoggedOut extends AuthState{}*/