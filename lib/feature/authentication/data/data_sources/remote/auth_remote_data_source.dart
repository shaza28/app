import 'package:movie_app/feature/authentication/data/models/RegisterResponse.dart';
import 'package:movie_app/feature/authentication/data/models/ResgisterRequest.dart';
import '../../models/LoginRequest.dart';
import '../../models/LoginResponse.dart';

abstract class AuthRemoteDataSource{
  Future<RegisterResponse> register(RegisterRequest request);
  Future<LoginResponse> login(LoginRequest request);

  Future<LoginResponse> loginWithGoogle(String idToken);
}