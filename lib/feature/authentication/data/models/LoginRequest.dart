class LoginRequest {
  final String _email;
  final String _password;

  const LoginRequest({
    required String email,
    required String password,
  }) : _email = email,
        _password = password;

  String get email => _email;
  String get password => _password;

  LoginRequest copyWith({
    String? email,
    String? password,
  }) =>
      LoginRequest(
        email: email ?? _email,
        password: password ?? _password,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['password'] = _password;
    return map;
  }
}