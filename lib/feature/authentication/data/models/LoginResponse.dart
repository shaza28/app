class LoginResponse {
  final String message;
  final LoginData data;

  const LoginResponse({
    required this.message,
    required this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'] as String,
      data: LoginData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return data.toJson();
  }

  LoginResponse copyWith({
    String? message,
    LoginData? data,
  }) =>
      LoginResponse(
        message: message ?? this.message,
        data: data ?? this.data,
      );

  String get getMessage => message;
  LoginData get getData => data;
}
class LoginData {
  final String? token;
  final String? id;
  final String? name;
  final String? email;

  const LoginData({
    this.token,
    this.id,
    this.name,
    this.email,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'] as String?,
      id: json['id'] as String?, // أو json['_id']
      name: json['name'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'id': id,
      'name': name,
      'email': email,
    };
  }
}



/*
class LoginResponse {
  final String _message;
  final String _data;

  const LoginResponse({
    required String message,
    required String data,
  }) : _message = message,
        _data = data;

  factory LoginResponse.fromJson(dynamic json) {
    return LoginResponse(
      message: json['message'] as String,
      data: json['data'] as String,
    );
  }
  LoginResponse copyWith({
    String? message,
    String? data,
  }) =>
      LoginResponse(
        message: message ?? _message,
        data: data ?? _data,
      );

  String get message => _message;
  String get data => _data;
}*/
