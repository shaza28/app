import 'package:dio/dio.dart';
import 'package:movie_app/core/resourses/app_constant.dart';
import 'package:movie_app/feature/authentication/data/models/LoginResponse.dart';
import 'package:movie_app/feature/authentication/data/models/RegisterResponse.dart';
import '../../models/LoginRequest.dart';
import '../../models/ResgisterRequest.dart';
import 'auth_remote_data_source.dart';

class AuthApiRemoteDataSource implements AuthRemoteDataSource {
  Dio dio = Dio(BaseOptions(baseUrl:ApiConstant.baseUrl ));

  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    final response = await dio.post(ApiConstant.registerEndPoint, data: request.toJson());
    return RegisterResponse.fromJson(response.data);
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final response = await dio.post(ApiConstant.loginEndPoint, data: request.toJson());
    return LoginResponse.fromJson(response.data);
  }

  @override
  Future<LoginResponse> loginWithGoogle(String idToken) async {
    final response = await dio.post(
        ApiConstant.googleLoginEndPoint,
        data: {'idToken': idToken}
    );
    return LoginResponse.fromJson(response.data);
  }
}