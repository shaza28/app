// lib/feature/authentication/repository/auth_repository.dart

import 'package:movie_app/feature/authentication/data/models/ResgisterRequest.dart';
import 'package:movie_app/feature/models/user_model.dart';
import '../data/models/LoginRequest.dart';

abstract class AuthRepository{

  // 🎯 الكل يعود بـ UserModel
  Future<UserModel> register(RegisterRequest request);
  Future<UserModel> login(LoginRequest request);
  Future<UserModel> loginWithGoogle(String idToken);
}


/*
import 'package:movie_app/feature/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/feature/authentication/data/models/ResgisterRequest.dart';
import '../data/models/LoginRequest.dart';
import '../data/models/LoginResponse.dart';

abstract class AuthRepository{
  Future<RegisterResponse> register(RegisterRequest request);
  Future<LoginResponse> login(LoginRequest request);

  Future<LoginResponse> loginWithGoogle(String idToken);
}*/
