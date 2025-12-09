
import 'package:movie_app/feature/authentication/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movie_app/feature/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/feature/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/feature/authentication/data/models/ResgisterRequest.dart';
import 'package:movie_app/feature/authentication/repository/auth_repository.dart';
import 'package:movie_app/feature/models/user_model.dart';
import '../models/LoginRequest.dart';


class AuthRepositoryImpl implements AuthRepository{
  AuthRemoteDataSource authApiRemoteDataSource;

  AuthRepositoryImpl({
    required this.authApiRemoteDataSource
  });

  @override
  Future<UserModel> register(RegisterRequest request) async {
    RegisterResponse response = await authApiRemoteDataSource.register(request);
    // 🎯 تحويل الاستجابة إلى UserModel
    return UserModel.fromMap(response.toJson());
  }

  @override
  Future<UserModel> login(LoginRequest request) async {
    LoginResponse response = await authApiRemoteDataSource.login(request);
    // 🎯 تحويل الاستجابة إلى UserModel
    return UserModel.fromMap(response.toJson());
  }

  @override
  Future<UserModel> loginWithGoogle(String idToken) async {
    LoginResponse response = await authApiRemoteDataSource.loginWithGoogle(idToken);
    // 🎯 تحويل الاستجابة إلى UserModel
    return UserModel.fromMap(response.toJson());
  }
}





/*
import 'package:movie_app/feature/authentication/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movie_app/feature/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/feature/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/feature/authentication/data/models/ResgisterRequest.dart';
import 'package:movie_app/feature/authentication/repository/auth_repository.dart';

import '../models/LoginRequest.dart';


class AuthRepositoryImpl implements AuthRepository{
  AuthRemoteDataSource authApiRemoteDataSource;

  AuthRepositoryImpl({
    required this.authApiRemoteDataSource
  });

  @override
  Future<RegisterResponse> register(RegisterRequest request) {
    return authApiRemoteDataSource.register(request);
  }

  @override
  Future<LoginResponse> login(LoginRequest request) {
    return authApiRemoteDataSource.login(request);
  }

  @override
  Future<LoginResponse> loginWithGoogle(String idToken) {
    return authApiRemoteDataSource.loginWithGoogle(idToken);
  }
}*/
